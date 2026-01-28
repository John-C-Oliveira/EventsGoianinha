import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:add_2_calendar/add_2_calendar.dart';
import '../models/event.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../utils/date_formatter.dart';

class EventDetailScreen extends StatefulWidget {
  final Event event;
  final Function(bool) onFavoriteChanged;

  const EventDetailScreen({
    Key? key,
    required this.event,
    required this.onFavoriteChanged,
  }) : super(key: key);

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late bool isFavorite;
  bool isUpdating = false;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.event.isFavorite;
  }

  void toggleFavorite() async {
    setState(() => isUpdating = true);

    final result = isFavorite
        ? await ApiService.removeFavorite(widget.event.id)
        : await ApiService.addFavorite(widget.event.id);

    if (mounted) {
      if (result['success']) {
        setState(() {
          isFavorite = !isFavorite;
        });
        widget.onFavoriteChanged(isFavorite);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isFavorite ? 'Adicionado aos favoritos' : 'Removido dos favoritos',
            ),
            duration: Duration(seconds: 2),
          ),
        );
      }
      setState(() => isUpdating = false);
    }
  }

  void addToCalendar() {
    final event = Event2Calendar(
      title: widget.event.titulo,
      description: widget.event.descricao,
      location: widget.event.local,
      startDate: widget.event.dataHora,
      endDate: widget.event.dataHora.add(Duration(hours: 2)),
      iosParams: IOSParams(
        reminder: Duration(hours: 1),
      ),
      androidParams: AndroidParams(
        emailInvites: [],
      ),
    );
    Add2Calendar.addEvent2Cal(event);
  }

  void shareEvent() {
    final text = '''
${widget.event.titulo}

Categoria: ${widget.event.categoria}
Data: ${DateFormatter.formatDate(widget.event.dataHora)}
Hora: ${DateFormatter.formatTime(widget.event.dataHora)}
Local: ${widget.event.local}

${widget.event.descricao}

Confira mais eventos em Agenda Cultural!
''';
    Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getCategoryColor(widget.event.categoria);
    final icon = AppTheme.getCategoryIcon(widget.event.categoria);

    return Scaffold(
      appBar: AppBar(
        title: Text('Evento'),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
            onPressed: isUpdating ? null : toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: color,
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 48, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    widget.event.titulo,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      widget.event.categoria,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Data e Hora',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.grey),
                      SizedBox(width: 12),
                      Text(DateFormatter.formatDatetime(widget.event.dataHora)),
                    ],
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Local',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.grey),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(widget.event.local),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Organizado por',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.business, color: Colors.grey),
                      SizedBox(width: 12),
                      Text(widget.event.estabelecimento),
                    ],
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Descrição',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.event.descricao.isEmpty
                        ? 'Sem descrição'
                        : widget.event.descricao,
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(height: 32),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: addToCalendar,
                          icon: Icon(Icons.calendar_month),
                          label: Text('Calendário'),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: shareEvent,
                          icon: Icon(Icons.share),
                          label: Text('Compartilhar'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

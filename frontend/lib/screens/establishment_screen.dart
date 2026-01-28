import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../widgets/state_widgets.dart';
import 'create_event_screen.dart';
import 'edit_event_screen.dart';

class EstablishmentScreen extends StatefulWidget {
  const EstablishmentScreen({Key? key}) : super(key: key);

  @override
  State<EstablishmentScreen> createState() => _EstablishmentScreenState();
}

class _EstablishmentScreenState extends State<EstablishmentScreen> {
  List<Event> myEvents = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadMyEvents();
  }

  Future<void> loadMyEvents() async {
    setState(() => isLoading = true);

    final result = await ApiService.getMyEvents();

    if (mounted) {
      setState(() {
        if (result['success']) {
          myEvents = result['events'] ?? [];
        }
        isLoading = false;
      });
    }
  }

  void deleteEvent(int index) async {
    final event = myEvents[index];
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirmar exclusão'),
        content: Text('Deseja deletar "${event.titulo}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Deletar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final result = await ApiService.deleteEvent(event.id);

      if (mounted) {
        if (result['success']) {
          setState(() {
            myEvents.removeAt(index);
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Evento deletado com sucesso')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(result['error'])),
          );
        }
      }
    }
  }

  void logout() async {
    await StorageService.clearAuth();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meus Eventos'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: logout,
          ),
        ],
      ),
      body: isLoading
          ? LoadingWidget(message: 'Carregando eventos...')
          : myEvents.isEmpty
              ? EmptyWidget(
                  message: 'Você ainda não criou nenhum evento',
                  icon: Icons.event_note,
                )
              : RefreshIndicator(
                  onRefresh: loadMyEvents,
                  child: ListView.builder(
                    itemCount: myEvents.length,
                    itemBuilder: (context, index) {
                      final event = myEvents[index];
                      return Card(
                        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ListTile(
                          title: Text(event.titulo),
                          subtitle: Text(event.local),
                          trailing: PopupMenuButton(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                child: Row(
                                  children: [
                                    Icon(Icons.edit),
                                    SizedBox(width: 8),
                                    Text('Editar'),
                                  ],
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => EditEventScreen(
                                        event: event,
                                        onEventUpdated: loadMyEvents,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              PopupMenuItem(
                                child: Row(
                                  children: [
                                    Icon(Icons.delete, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text('Deletar', style: TextStyle(color: Colors.red)),
                                  ],
                                ),
                                onTap: () => deleteEvent(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CreateEventScreen(
                onEventCreated: loadMyEvents,
              ),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/api_service.dart';

class EditEventScreen extends StatefulWidget {
  final Event event;
  final VoidCallback onEventUpdated;

  const EditEventScreen({
    Key? key,
    required this.event,
    required this.onEventUpdated,
  }) : super(key: key);

  @override
  State<EditEventScreen> createState() => _EditEventScreenState();
}

class _EditEventScreenState extends State<EditEventScreen> {
  late TextEditingController tituloController;
  late TextEditingController descricaoController;
  late TextEditingController localController;
  
  late DateTime selectedDate;
  late TimeOfDay selectedTime;
  late String selectedCategory;
  late bool isDestaque;
  bool isLoading = false;
  String? errorMessage;

  static const categories = ['SHOW', 'ESPORTE', 'RELIGIAO', 'FEIRA', 'REUNIAO', 'OUTROS'];

  @override
  void initState() {
    super.initState();
    tituloController = TextEditingController(text: widget.event.titulo);
    descricaoController = TextEditingController(text: widget.event.descricao);
    localController = TextEditingController(text: widget.event.local);
    selectedDate = widget.event.dataHora;
    selectedTime = TimeOfDay.fromDateTime(widget.event.dataHora);
    selectedCategory = widget.event.categoria;
    isDestaque = widget.event.destaque;
  }

  @override
  void dispose() {
    tituloController.dispose();
    descricaoController.dispose();
    localController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  void handleUpdateEvent() async {
    if (tituloController.text.isEmpty ||
        localController.text.isEmpty) {
      setState(() {
        errorMessage = 'Preencha todos os campos obrigatórios';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final dataHora = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    final event = Event(
      id: widget.event.id,
      titulo: tituloController.text,
      descricao: descricaoController.text,
      dataHora: dataHora,
      local: localController.text,
      categoria: selectedCategory,
      destaque: isDestaque,
      criadoPor: widget.event.criadoPor,
      estabelecimento: widget.event.estabelecimento,
    );

    final result = await ApiService.updateEvent(widget.event.id, event);

    if (mounted) {
      if (result['success']) {
        widget.onEventUpdated();
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Evento atualizado com sucesso')),
        );
      } else {
        setState(() {
          errorMessage = result['error'];
        });
      }
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Editar Evento')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (errorMessage != null)
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    errorMessage!,
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              SizedBox(height: 24),
              TextField(
                controller: tituloController,
                decoration: InputDecoration(
                  labelText: 'Título *',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                enabled: !isLoading,
              ),
              SizedBox(height: 16),
              TextField(
                controller: descricaoController,
                decoration: InputDecoration(
                  labelText: 'Descrição',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                maxLines: 4,
                enabled: !isLoading,
              ),
              SizedBox(height: 16),
              TextField(
                controller: localController,
                decoration: InputDecoration(
                  labelText: 'Local *',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                enabled: !isLoading,
              ),
              SizedBox(height: 16),
              Text('Categoria *', style: Theme.of(context).textTheme.titleSmall),
              SizedBox(height: 8),
              DropdownButton<String>(
                isExpanded: true,
                value: selectedCategory,
                items: categories.map((cat) {
                  return DropdownMenuItem(
                    value: cat,
                    child: Text(cat),
                  );
                }).toList(),
                onChanged: !isLoading ? (value) {
                  setState(() => selectedCategory = value ?? 'SHOW');
                } : null,
              ),
              SizedBox(height: 16),
              Text('Data *', style: Theme.of(context).textTheme.titleSmall),
              SizedBox(height: 8),
              OutlinedButton(
                onPressed: !isLoading ? selectDate : null,
                child: Text('${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
              ),
              SizedBox(height: 16),
              Text('Hora *', style: Theme.of(context).textTheme.titleSmall),
              SizedBox(height: 8),
              OutlinedButton(
                onPressed: !isLoading ? selectTime : null,
                child: Text(
                  '${selectedTime.hour.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}',
                ),
              ),
              SizedBox(height: 16),
              CheckboxListTile(
                title: Text('Destaque'),
                value: isDestaque,
                onChanged: !isLoading ? (value) {
                  setState(() => isDestaque = value ?? false);
                } : null,
              ),
              SizedBox(height: 32),
              FilledButton(
                onPressed: isLoading ? null : handleUpdateEvent,
                child: isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text('Atualizar Evento'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

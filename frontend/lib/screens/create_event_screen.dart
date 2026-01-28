import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/api_service.dart';

class CreateEventScreen extends StatefulWidget {
  final VoidCallback onEventCreated;

  const CreateEventScreen({Key? key, required this.onEventCreated})
      : super(key: key);

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final tituloController = TextEditingController();
  final descricaoController = TextEditingController();
  final localController = TextEditingController();
  
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String selectedCategory = 'SHOW';
  bool isDestaque = false;
  bool isLoading = false;
  String? errorMessage;

  static const categories = ['SHOW', 'ESPORTE', 'RELIGIAO', 'FEIRA', 'REUNIAO', 'OUTROS'];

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
      initialDate: DateTime.now(),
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
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  void handleCreateEvent() async {
    if (tituloController.text.isEmpty ||
        localController.text.isEmpty ||
        selectedDate == null ||
        selectedTime == null) {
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
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    final event = Event(
      id: 0,
      titulo: tituloController.text,
      descricao: descricaoController.text,
      dataHora: dataHora,
      local: localController.text,
      categoria: selectedCategory,
      destaque: isDestaque,
      criadoPor: 0,
      estabelecimento: '',
    );

    final result = await ApiService.createEvent(event);

    if (mounted) {
      if (result['success']) {
        widget.onEventCreated();
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Evento criado com sucesso')),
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
      appBar: AppBar(title: Text('Criar Evento')),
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
                child: Text(selectedDate == null
                    ? 'Selecionar data'
                    : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'),
              ),
              SizedBox(height: 16),
              Text('Hora *', style: Theme.of(context).textTheme.titleSmall),
              SizedBox(height: 8),
              OutlinedButton(
                onPressed: !isLoading ? selectTime : null,
                child: Text(selectedTime == null
                    ? 'Selecionar hora'
                    : '${selectedTime!.hour.toString().padLeft(2, '0')}:${selectedTime!.minute.toString().padLeft(2, '0')}'),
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
                onPressed: isLoading ? null : handleCreateEvent,
                child: isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text('Criar Evento'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

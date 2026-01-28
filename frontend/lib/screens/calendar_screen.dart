import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/event.dart';
import '../services/api_service.dart';
import '../utils/date_formatter.dart';
import '../widgets/event_card.dart';
import '../widgets/state_widgets.dart';
import 'event_detail_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;
  Map<DateTime, List<Event>> events = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _focusedDay = DateTime.now();
    loadEvents();
  }

  Future<void> loadEvents() async {
    setState(() => isLoading = true);

    final result = await ApiService.getEvents();

    if (mounted) {
      if (result['success']) {
        final eventList = result['events'] as List<Event>;
        Map<DateTime, List<Event>> eventMap = {};

        for (var event in eventList) {
          final date = DateTime(
            event.dataHora.year,
            event.dataHora.month,
            event.dataHora.day,
          );
          if (!eventMap.containsKey(date)) {
            eventMap[date] = [];
          }
          eventMap[date]!.add(event);
        }

        setState(() {
          events = eventMap;
        });
      }
      setState(() => isLoading = false);
    }
  }

  List<Event> getEventsForDay(DateTime day) {
    return events[day] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calendário'),
      ),
      body: isLoading
          ? LoadingWidget(message: 'Carregando eventos...')
          : Column(
              children: [
                TableCalendar(
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                  eventLoader: getEventsForDay,
                ),
                SizedBox(height: 8),
                Expanded(
                  child: getEventsForDay(_selectedDay).isEmpty
                      ? EmptyWidget(
                          message: 'Nenhum evento neste dia',
                          icon: Icons.calendar_today,
                        )
                      : ListView.builder(
                          itemCount: getEventsForDay(_selectedDay).length,
                          itemBuilder: (context, index) {
                            final event = getEventsForDay(_selectedDay)[index];
                            return EventCard(
                              event: event,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EventDetailScreen(
                                      event: event,
                                      onFavoriteChanged: (_) {
                                        loadEvents();
                                      },
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}

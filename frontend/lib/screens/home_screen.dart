import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/api_service.dart';
import '../widgets/event_card.dart';
import '../widgets/state_widgets.dart';
import 'event_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Event> events = [];
  List<Event> filteredEvents = [];
  bool isLoading = true;
  String? selectedCategory;
  bool somenteFavoritos = false;
  final searchController = TextEditingController();

  static const categories = ['SHOW', 'ESPORTE', 'RELIGIAO', 'FEIRA', 'REUNIAO', 'OUTROS'];

  @override
  void initState() {
    super.initState();
    loadEvents();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> loadEvents() async {
    setState(() => isLoading = true);

    final result = await ApiService.getEvents(
      categoria: selectedCategory,
      busca: searchController.text.isEmpty ? null : searchController.text,
      somenteFavoritos: somenteFavoritos,
    );

    if (mounted) {
      setState(() {
        if (result['success']) {
          events = result['events'] ?? [];
          filteredEvents = events;
        }
        isLoading = false;
      });
    }
  }

  void toggleFavorite(int index) async {
    final event = filteredEvents[index];
    final endpoint = event.isFavorite
        ? await ApiService.removeFavorite(event.id)
        : await ApiService.addFavorite(event.id);

    if (endpoint['success']) {
      setState(() {
        filteredEvents[index].isFavorite = !filteredEvents[index].isFavorite;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agenda Cultural'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Buscar eventos...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear),
                            onPressed: () {
                              searchController.clear();
                              loadEvents();
                            },
                          )
                        : null,
                  ),
                  onChanged: (value) {
                    setState(() {});
                    loadEvents();
                  },
                  onSubmitted: (_) {
                    loadEvents();
                  },
                ),
                SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text('Todos'),
                          selected: selectedCategory == null,
                          onSelected: (selected) {
                            setState(() {
                              selectedCategory = null;
                            });
                            loadEvents();
                          },
                        ),
                      ),
                      ...categories.map((cat) => Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(cat),
                          selected: selectedCategory == cat,
                          onSelected: (selected) {
                            setState(() {
                              selectedCategory = selected ? cat : null;
                            });
                            loadEvents();
                          },
                        ),
                      )),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('Somente Favoritos'),
                  value: somenteFavoritos,
                  onChanged: (value) {
                    setState(() {
                      somenteFavoritos = value ?? false;
                    });
                    loadEvents();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: isLoading
                ? LoadingWidget(message: 'Carregando eventos...')
                : filteredEvents.isEmpty
                    ? EmptyWidget(
                        message: 'Nenhum evento encontrado',
                        icon: Icons.event_busy,
                      )
                    : RefreshIndicator(
                        onRefresh: loadEvents,
                        child: ListView.builder(
                          itemCount: filteredEvents.length,
                          itemBuilder: (context, index) {
                            final event = filteredEvents[index];
                            return Stack(
                              children: [
                                EventCard(
                                  event: event,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EventDetailScreen(
                                          event: event,
                                          onFavoriteChanged: (isFavorite) {
                                            setState(() {
                                              filteredEvents[index].isFavorite =
                                                  isFavorite;
                                            });
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}

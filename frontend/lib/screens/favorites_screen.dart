import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/api_service.dart';
import '../widgets/event_card.dart';
import '../widgets/state_widgets.dart';
import 'event_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Event> favorites = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setState(() => isLoading = true);

    final result = await ApiService.getFavorites();

    if (mounted) {
      setState(() {
        if (result['success']) {
          favorites = result['events'] ?? [];
        }
        isLoading = false;
      });
    }
  }

  void removeFavorite(int index) async {
    final event = favorites[index];
    final result = await ApiService.removeFavorite(event.id);

    if (mounted) {
      if (result['success']) {
        setState(() {
          favorites.removeAt(index);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Removido dos favoritos')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favoritos'),
      ),
      body: isLoading
          ? LoadingWidget(message: 'Carregando favoritos...')
          : favorites.isEmpty
              ? EmptyWidget(
                  message: 'Você ainda não tem favoritos',
                  icon: Icons.favorite_border,
                )
              : RefreshIndicator(
                  onRefresh: loadFavorites,
                  child: ListView.builder(
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      final event = favorites[index];
                      return Dismissible(
                        key: ValueKey(event.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.only(right: 16),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) => removeFavorite(index),
                        child: EventCard(
                          event: event,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EventDetailScreen(
                                  event: event,
                                  onFavoriteChanged: (isFavorite) {
                                    if (!isFavorite) {
                                      setState(() {
                                        favorites.removeAt(index);
                                      });
                                    }
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}

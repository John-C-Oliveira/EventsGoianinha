import 'package:flutter/material.dart';
import 'dart:convert';
import '../models/user.dart';
import '../services/storage_service.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';
import 'favorites_screen.dart';
import 'establishment_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  User? user;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    final userJson = await StorageService.getUser();
    if (userJson != null && mounted) {
      setState(() {
        user = User.fromJson(jsonDecode(userJson));
      });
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
    final isEstabelecimento = user?.tipo == 'ESTABELECIMENTO';

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: [
          HomeScreen(),
          CalendarScreen(),
          FavoritesScreen(),
          if (isEstabelecimento) EstablishmentScreen() else SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Eventos',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Calendário',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
          if (isEstabelecimento)
            NavigationDestination(
              icon: Icon(Icons.business),
              label: 'Meus Eventos',
            ),
        ],
      ),
    );
  }
}

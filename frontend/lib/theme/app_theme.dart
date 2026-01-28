import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.light,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.deepPurple,
      foregroundColor: Colors.white,
    ),
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.dark,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.grey[900],
      foregroundColor: Colors.white,
    ),
  );

  static Map<String, Color> categoryColors = {
    'SHOW': Colors.pink,
    'ESPORTE': Colors.orange,
    'RELIGIAO': Colors.amber,
    'FEIRA': Colors.green,
    'REUNIAO': Colors.blue,
    'OUTROS': Colors.grey,
  };

  static Color getCategoryColor(String categoria) {
    return categoryColors[categoria] ?? Colors.grey;
  }

  static IconData getCategoryIcon(String categoria) {
    switch (categoria) {
      case 'SHOW':
        return Icons.music_note;
      case 'ESPORTE':
        return Icons.sports_soccer;
      case 'RELIGIAO':
        return Icons.church;
      case 'FEIRA':
        return Icons.store;
      case 'REUNIAO':
        return Icons.people;
      default:
        return Icons.event;
    }
  }
}

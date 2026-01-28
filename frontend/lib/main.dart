import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'theme/app_theme.dart';
import 'services/storage_service.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR', null);
  runApp(const EventsGoianinha());
}

class EventsGoianinha extends StatefulWidget {
  const EventsGoianinha({Key? key}) : super(key: key);

  @override
  State<EventsGoianinha> createState() => _EventsGoianinaState();
}

class _EventsGoianinaState extends State<EventsGoianinha> {
  bool isLoggedIn = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    final loggedIn = await StorageService.isLoggedIn();
    if (mounted) {
      setState(() {
        isLoggedIn = loggedIn;
        isLoading = false;
      });
    }
  }

  void handleLoginSuccess() {
    setState(() => isLoggedIn = true);
  }

  void handleRegisterSuccess() {
    setState(() => isLoggedIn = true);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return MaterialApp(
      title: 'Agenda Cultural',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: isLoggedIn ? MainScreen() : LoginScreen(onLoginSuccess: handleLoginSuccess),
      routes: {
        '/login': (context) => LoginScreen(onLoginSuccess: handleLoginSuccess),
        '/register': (context) => RegisterScreen(onRegisterSuccess: handleRegisterSuccess),
        '/home': (context) => MainScreen(),
      },
    );
  }
}

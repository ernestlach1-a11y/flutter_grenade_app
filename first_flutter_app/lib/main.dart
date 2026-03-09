import 'package:flutter/material.dart';
import 'ui/screens/home/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F172A), // np. ciemny granat
          foregroundColor: Colors.white, // kolor tekstu i ikon
          elevation: 0,
          centerTitle: false,
        ),
        // scaffoldBackgroundColor: Color(0xFFF8FAFC),
      ),
      home: const HomeScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KANISA HALISI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: TextTheme(
          headlineMedium: TextStyle(fontSize: 24),
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14),
        ),
        cardTheme: CardThemeData(
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        useMaterial3: true, // Keep Material 3 for modern design
      ),
      home: Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const ExploreMundoApp());

/// Widget raiz do aplicativo.
///
/// Configura o [MaterialApp], define o tema (Material 3) e aponta a
/// [HomeScreen] como tela inicial.
class ExploreMundoApp extends StatelessWidget {
  const ExploreMundoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Mundo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1565C0),
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const CatGame());
}

class CatGame extends StatelessWidget {
  const CatGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cat Game',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[300],
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB0204D),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const Home(),
    );
  }
}

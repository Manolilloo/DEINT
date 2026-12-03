import 'package:flutter/material.dart';

import 'pantallas/inicio_sesion.dart';

void main() {
  runApp(const Main());
}

class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sharing opportunities',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Mantengo el estilo clasico de Material que estamos usando en clase
        useMaterial3: false,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const InicioSesion(),
    );
  }
}

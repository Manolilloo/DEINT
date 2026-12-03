import 'package:flutter/material.dart';

import 'pantallas/inicio_sesion.dart';

void main() {
  runApp(const Aplicacion());
}

class Aplicacion extends StatelessWidget {
  const Aplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sharing opportunities',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false),
      home: const InicioSesion(),
    );
  }
}

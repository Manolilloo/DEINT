  import 'package:flutter/material.dart';

import '../datos/oferta.dart';

class DetallesOferta extends StatelessWidget {
  final Oferta oferta;

  const DetallesOferta({
    super.key,
    required this.oferta,
  });

  String _textoExperiencia() {
    if (oferta.tecnologias.isEmpty) {
      return 'No coding experience required';
    }

    if (oferta.tecnologias.length == 1) {
      return 'Experience in ${oferta.tecnologias.first}';
    }

    // Junto las tecnologias para que quede con comas y una "and" al final
    final anteriores =
        oferta.tecnologias.sublist(0, oferta.tecnologias.length - 1).join(', ');

    return 'Experience in $anteriores and ${oferta.tecnologias.last}';
  }

  @override
  Widget build(BuildContext context) {
    const estiloTexto = TextStyle(
      fontSize: 16,
      color: Color(0xFF333333),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sharing opportunities'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(oferta.tituloPuesto, style: estiloTexto),
            const SizedBox(height: 12),
            Text(
              oferta.esRemoto ? '100% Remote' : 'On-site',
              style: estiloTexto,
            ),
            const SizedBox(height: 12),
            Text(_textoExperiencia(), style: estiloTexto),
            const SizedBox(height: 12),
            Text(
              'Salary from ${oferta.salarioDesde}k to ${oferta.salarioHasta}k',
              style: estiloTexto,
            ),
          ],
        ),
      ),
    );
  }
}

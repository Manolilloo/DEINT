import 'dart:math';
import 'package:flutter/material.dart';
import 'data/avatar.dart';
import 'winner.dart';

/*
[X] TODO: Añadir cabecera y estilos.
[X] TODO: Mostrar las 8 filas con dos cristales.
[X] TODO: Elegir al azar un cristal seguro por fila.
[X] TODO: Resaltar la fila actual.
[X] TODO: Calcular los intentos al azar.
[X] TODO: Restar una vida cuando se rompe un cristal.
[X] TODO: Mostrar Looser cuando no quedan vidas.
[X] TODO: Navegar a winner.dart al completar las filas.
[X] TODO: Código legible y comentado.
*/

class GlassTileGame extends StatefulWidget {
  final Avatar avatar;
  final int numeroRivales;

  const GlassTileGame({
    required this.avatar,
    required this.numeroRivales,
    super.key,
  });

  @override
  State<GlassTileGame> createState() => _GlassTileGameState();
}

class _GlassTileGameState extends State<GlassTileGame> {
  final Random _aleatorio = Random();

  late final List<int> _cristalSeguro;
  late final List<List<bool>> _cristalesRotos;
  late int _vidas;

  int _filaActual = 0;
  bool _perdio = false;

  @override
  void initState() {
    super.initState();

    // Cada fila tiene una posición segura: 0 o 1.
    _cristalSeguro = List.generate(
      8,
      (index) => _aleatorio.nextInt(2),
    );

    // Al principio no hay cristales rotos.
    _cristalesRotos = List.generate(
      8,
      (index) => [false, false],
    );

    // Las vidas son un número aleatorio entre 1 y el número de rivales.
    _vidas = _aleatorio.nextInt(widget.numeroRivales) + 1;
  }

  void _saltar(int fila, int columna) {
    if (_perdio || fila != _filaActual) {
      return;
    }

    if (_cristalSeguro[fila] == columna) {
      setState(() {
        _filaActual++;
      });

      // Si ha superado las ocho filas, gana.
      if (_filaActual == 8) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Winner(avatar: widget.avatar),
          ),
        );
      }
    } else {
      // El cristal se rompe, pierde una vida y vuelve al principio.
      setState(() {
        _cristalesRotos[fila][columna] = true;
        _vidas--;
        _filaActual = 0;

        if (_vidas == 0) {
          _perdio = true;
        }
      });
    }
  }

  Widget _cristal(int fila, int columna) {
    final roto = _cristalesRotos[fila][columna];
    final filaActiva = fila == _filaActual;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: TextButton(
          onPressed: (!roto && filaActiva && !_perdio)
              ? () => _saltar(fila, columna)
              : null,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            foregroundColor: Colors.black,
            backgroundColor: roto ? Colors.white : Colors.grey[500],
            disabledBackgroundColor: roto ? Colors.white : Colors.grey[500],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
              side: BorderSide(
                color: filaActiva ? Colors.red : Colors.black,
                width: filaActiva ? 3 : 1,
              ),
            ),
          ),
          child: const Text(''),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Glass Tile games'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 8,
                ),
                child: Column(
                  children: List.generate(8, (fila) {
                    return Expanded(
                      child: Row(
                        children: [
                          _cristal(fila, 0),
                          _cristal(fila, 1),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    widget.avatar.imagePath,
                    width: 40,
                    height: 40,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _perdio ? 'Looser' : '$_vidas',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: _perdio ? Colors.red : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 4,
              color: const Color(0xFFEF3867),
            ),
          ],
        ),
      ),
    );
  }
}

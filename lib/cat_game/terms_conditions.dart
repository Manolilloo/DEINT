import 'package:flutter/material.dart';
import 'package:flutter_lorem/flutter_lorem.dart';
import 'data/data_avatar.dart';
import 'select_avatar.dart';

/*
[X] TODO: Añadir cabecera y estilos.
[X] TODO: Generar 10 párrafos y 1000 palabras con flutter_lorem.
[X] TODO: Mostrar el botón cuando se llegue al final del texto.
[X] TODO: Añadir el slider para elegir el número de rivales.
[X] TODO: Código legible y comentado.
*/

class TermsConditions extends StatefulWidget {
  const TermsConditions({super.key});

  @override
  State<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends State<TermsConditions> {
  final ScrollController _scrollController = ScrollController();
  late final String _texto;

  bool _haLeidoTodo = false;
  double _numeroRivales = 6;

  int get _maximoRivales => DataAvatar.avatars.length - 1;

  @override
  void initState() {
    super.initState();
    _texto = lorem(paragraphs: 10, words: 1000);
    _scrollController.addListener(_comprobarFinal);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_comprobarFinal);
    _scrollController.dispose();
    super.dispose();
  }

  // El botón aparece cuando el usuario llega al final del texto.
  void _comprobarFinal() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent &&
        !_haLeidoTodo) {
      setState(() {
        _haLeidoTodo = true;
      });
    }
  }

  void _aceptar() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SelectAvatar(
          numeroRivales: _numeroRivales.round(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Términos y condiciones'),
        actions: [
          if (_haLeidoTodo)
            IconButton(
              onPressed: _aceptar,
              icon: const Icon(Icons.check),
              tooltip: 'Aceptar',
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                _comprobarFinal();
                return false;
              },
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.all(20),
                child: Text(
                  _texto,
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              children: [
                // Numero de rivales que has elegido.
                Text(
                  '${_numeroRivales.round()}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.people, size: 35),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Slider(
                        min: 1,
                        max: _maximoRivales.toDouble(),
                        divisions: _maximoRivales - 1,
                        value: _numeroRivales,
                        activeColor: const Color(0xFF0E5362),
                        inactiveColor: const Color(0xFFB0204D),
                        onChanged: (valor) {
                          setState(() {
                            _numeroRivales = valor.roundToDouble();
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

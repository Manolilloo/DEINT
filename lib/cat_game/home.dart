import 'package:flutter/material.dart';
import 'terms_conditions.dart';

/*
[X] TODO: Añadir los elementos para desarrollar la interfaz.
[X] TODO: Añadir estilos para que se parezca a la documentación.
[X] TODO: Cambiar el estilo de los campos cuando tienen el foco.
[X] TODO: Validar nombre, apellido y edad.
[X] TODO: Añadir funcionalidad al botón.
[X] TODO: Código legible y comentado.
*/

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _apellidoController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();

  String? _errorNombre;
  String? _errorApellido;
  String? _errorEdad;

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _edadController.dispose();
    super.dispose();
  }

  // Comprueba los campos antes de continuar.
  void _continuar() {
    final nombre = _nombreController.text.trim();
    final apellido = _apellidoController.text.trim();
    final edad = int.tryParse(_edadController.text.trim());

    setState(() {
      _errorNombre = nombre.length >= 3 && nombre.length <= 10
          ? null
          : 'Escribe entre 3 y 10 caracteres';

      _errorApellido = apellido.length >= 3 && apellido.length <= 10
          ? null
          : 'Escribe entre 3 y 10 caracteres';

      _errorEdad = edad != null && edad >= 18 && edad <= 100
          ? null
          : 'La edad debe estar entre 18 y 100';
    });

    if (_errorNombre == null &&
        _errorApellido == null &&
        _errorEdad == null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const TermsConditions(),
        ),
      );
    }
  }

  // Campo de texto reutilizado para los tres datos.
  Widget _campoTexto({
    required TextEditingController controller,
    required String texto,
    required String? error,
    TextInputType tipoTeclado = TextInputType.text,
    TextCapitalization capitalizacion = TextCapitalization.none,
  }) {
    return TextField(
      controller: controller,
      keyboardType: tipoTeclado,
      textCapitalization: capitalizacion,
      decoration: InputDecoration(
        hintText: texto,
        errorText: error,
        filled: true,
        fillColor: Colors.grey[300],
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.black, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(
            color: Color(0xFFEF3867),
            width: 2.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 50,
                vertical: 50,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/cat_game/images/logo.png',
                    width: 250,
                  ),
                  const SizedBox(height: 25),
                  _campoTexto(
                    controller: _nombreController,
                    texto: 'First Name',
                    error: _errorNombre,
                    capitalizacion: TextCapitalization.words,
                  ),
                  const SizedBox(height: 10),
                  _campoTexto(
                    controller: _apellidoController,
                    texto: 'Last Name',
                    error: _errorApellido,
                    capitalizacion: TextCapitalization.words,
                  ),
                  const SizedBox(height: 10),
                  _campoTexto(
                    controller: _edadController,
                    texto: 'Age',
                    error: _errorEdad,
                    tipoTeclado: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _continuar,
                    icon: const Icon(
                      Icons.gamepad,
                      color: Color(0xFF0E5362),
                    ),
                    label: const Text('Go!!'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEF3867),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

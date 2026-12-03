import 'package:flutter/material.dart';

import '../datos/oferta.dart';
import 'detalles_oferta.dart';

class FormularioOferta extends StatefulWidget {
  const FormularioOferta({super.key});

  @override
  State<FormularioOferta> createState() => _FormularioOfertaState();
}

class _FormularioOfertaState extends State<FormularioOferta> {
  final _formKey = GlobalKey<FormState>();
  final _tituloControlador = TextEditingController();

  bool _esRemoto = false;
  bool _flutter = false;
  bool _android = false;
  bool _ios = false;

  // El rango empieza entre 20 y 30, como pide la actividad
  RangeValues _salario = const RangeValues(20, 30);

  @override
  void dispose() {
    _tituloControlador.dispose();
    super.dispose();
  }

  void _verDetalles() {
    if (_formKey.currentState!.validate()) {
      // Voy guardando las tecnologias que se hayan marcado
      final List<String> tecnologias = [];

      if (_flutter) {
        tecnologias.add('Flutter');
      }

      if (_android) {
        tecnologias.add('Android');
      }

      if (_ios) {
        tecnologias.add('iOS');
      }

      // Meto todos los datos en un solo objeto
      final oferta = Oferta(
        tituloPuesto: _tituloControlador.text,
        esRemoto: _esRemoto,
        tecnologias: tecnologias,
        salarioDesde: _salario.start.round(),
        salarioHasta: _salario.end.round(),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetallesOferta(oferta: oferta),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sharing opportunities'),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _tituloControlador,
                  decoration: const InputDecoration(
                    labelText: 'Job Title',
                    border: UnderlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Introduce el puesto de trabajo';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Remote'),
                    Switch(
                      value: _esRemoto,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        setState(() {
                          _esRemoto = value;
                        });
                      },
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 12),
                const Center(
                  child: Text('Coding experience in'),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Flutter'),
                    Checkbox(
                      value: _flutter,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        setState(() {
                          _flutter = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Android'),
                    Checkbox(
                      value: _android,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        setState(() {
                          _android = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('iOS'),
                    Checkbox(
                      value: _ios,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        setState(() {
                          _ios = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text('Salary'),
                ),
                RangeSlider(
                  min: 0,
                  max: 100,
                  divisions: 10,
                  activeColor: Colors.blue,
                  values: _salario,
                  labels: RangeLabels(
                    _salario.start.round().toString(),
                    _salario.end.round().toString(),
                  ),
                  onChanged: (values) {
                    setState(() {
                      _salario = values;
                    });
                  },
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: _verDetalles,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text('Ver Detalles'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

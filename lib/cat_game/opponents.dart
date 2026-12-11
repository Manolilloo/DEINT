import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'data/avatar.dart';
import 'data/data_avatar.dart';
import 'glass_tile_game.dart';

/*
[X] TODO: Añadir cabecera y contador.
[X] TODO: Mostrar las tarjetas de los personajes.
[X] TODO: Seleccionar con un toque y quitar con doble toque.
[X] TODO: Actualizar el contador.
[X] TODO: Avisar cuando se supera el máximo.
[X] TODO: Mostrar el botón cuando estén todos seleccionados.
[X] TODO: Mantener las selecciones al desplazar la lista.
[X] TODO: Código legible y comentado.
*/

class Opponents extends StatefulWidget {
  final Avatar avatar;
  final int numeroRivales;

  const Opponents({
    required this.avatar,
    required this.numeroRivales,
    super.key,
  });

  @override
  State<Opponents> createState() => _OpponentsState();
}

class _OpponentsState extends State<Opponents> {
  final List<int> _seleccionados = [];
  final ScrollController _scrollController = ScrollController();

  List<Avatar> get _rivalesDisponibles {
    return DataAvatar.avatars
        .where((avatar) => avatar.id != widget.avatar.id)
        .toList();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _seleccionar(Avatar avatar) {
    if (_seleccionados.contains(avatar.id)) {
      return;
    }

    if (_seleccionados.length >= widget.numeroRivales) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Máximo de oponentes seleccionados'),
        ),
      );
      return;
    }

    setState(() {
      _seleccionados.add(avatar.id);
    });
  }

  void _quitarSeleccion(Avatar avatar) {
    setState(() {
      _seleccionados.remove(avatar.id);
    });
  }

  void _empezarJuego() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GlassTileGame(
          avatar: widget.avatar,
          numeroRivales: widget.numeroRivales,
        ),
      ),
    );
  }

  Widget _tarjeta(Avatar avatar) {
    final seleccionado = _seleccionados.contains(avatar.id);

    return GestureDetector(
      onTap: () => _seleccionar(avatar),
      onDoubleTap: () => _quitarSeleccion(avatar),
      child: Container(
        width: 300,
        height: 300,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: seleccionado
              ? const Color(0xFFB0204D)
              : const Color(0xFF0E5362),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "I'm ${avatar.firstName}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey[300],
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              avatar.lastName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.teal,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Image.asset(
                    avatar.imagePath,
                    width: 160,
                    height: 160,
                    fit: BoxFit.contain,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          avatar.jobTitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${avatar.age}',
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rivales = _rivalesDisponibles;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose yours opponents'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Center(
              child: Text(
                '${_seleccionados.length}/${widget.numeroRivales}',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SizedBox(
                height: 300,
                child: Scrollbar(
                  controller: _scrollController,
                  thumbVisibility: true,
                  child: ScrollConfiguration(
                    behavior: const MaterialScrollBehavior().copyWith(
                      dragDevices: {
                        PointerDeviceKind.touch,
                        PointerDeviceKind.mouse,
                      },
                    ),
                    child: ListView.builder(
                      controller: _scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: rivales.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: _tarjeta(rivales[index]),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (_seleccionados.length == widget.numeroRivales)
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: TextButton(
                onPressed: _empezarJuego,
                child: const Text('Here we go!!!'),
              ),
            ),
        ],
      ),
    );
  }
}

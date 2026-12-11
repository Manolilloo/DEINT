import 'package:flutter/material.dart';
import 'data/avatar.dart';
import 'data/data_avatar.dart';
import 'opponents.dart';

/*
[X] TODO: Añadir cabecera y estilos.
[X] TODO: Mostrar todos los avatares de data_avatar.dart.
[X] TODO: Seleccionar con pulsación larga y quitar con doble toque.
[X] TODO: No permitir más de un avatar seleccionado.
[X] TODO: Añadir el botón sports_mma.
[X] TODO: Código legible y comentado.
*/

class SelectAvatar extends StatefulWidget {
  final int numeroRivales;

  const SelectAvatar({
    required this.numeroRivales,
    super.key,
  });

  @override
  State<SelectAvatar> createState() => _SelectAvatarState();
}

class _SelectAvatarState extends State<SelectAvatar> {
  int? _avatarSeleccionadoId;

  void _seleccionar(Avatar avatar) {
    setState(() {
      _avatarSeleccionadoId = avatar.id;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Acabas de suplantar a ${avatar.firstName} ${avatar.lastName}',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _quitarSeleccion(Avatar avatar) {
    if (_avatarSeleccionadoId == avatar.id) {
      setState(() {
        _avatarSeleccionadoId = null;
      });
    }
  }

  void _continuar() {
    if (_avatarSeleccionadoId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona tu avatar primero')),
      );
      return;
    }

    final avatar = DataAvatar.avatars.firstWhere(
      (elemento) => elemento.id == _avatarSeleccionadoId,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Opponents(
          avatar: avatar,
          numeroRivales: widget.numeroRivales,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatares = DataAvatar.avatars;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose your avatar'),
        actions: [
          IconButton(
            onPressed: _continuar,
            icon: const Icon(Icons.sports_mma, size: 35),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: avatares.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 128,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final avatar = avatares[index];
          final seleccionado = _avatarSeleccionadoId == avatar.id;

          return GestureDetector(
            onLongPress: () => _seleccionar(avatar),
            onDoubleTap: () => _quitarSeleccion(avatar),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: seleccionado
                    ? const Color(0xFFB0204D)
                    : const Color(0xFF0E5362),
              ),
              alignment: Alignment.center,
              child: Image.asset(
                avatar.imagePath,
                width: 64,
                height: 64,
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }
}

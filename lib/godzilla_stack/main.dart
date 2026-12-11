import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Scaffold(
    backgroundColor: Color(0xFF111111),
    body: Center(child: Poster()),
  ),
));

class Poster extends StatelessWidget {
  const Poster({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1024,
      height: 655,
      child: Stack(
        children: [
          // Fondo
          Positioned.fill(
            child: Image.asset('assets/images/Godzilla.jpg', fit: BoxFit.cover),
          ),
          // Título
          const Positioned(
            left: 56,
            top: 218,
            child: Text(
              'GODZILLA II',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 58,
                letterSpacing: 3,
                color: Color(0xFF12E3F5),
              ),
            ),
          ),
          // Subtítulo
          const Positioned(
            left: 58,
            top: 288,
            child: Text(
              'THE KING OF MONSTERS',
              style: TextStyle(fontSize: 34, color: Colors.white),
            ),
          ),
          // Descripción
          const Positioned(
            left: 62,
            top: 348,
            width: 400,
            child: Text(
              'The Legendary Titan Godzilla Returns To Face His Greatest\n'
                  'Challenge Yet - Three Ancient Super-Species Known As The Titans,\n'
                  'Awakened and Vying For Dominance . Only Godzilla can stand\n'
                  'Against Them, But To Restore Order And Save Humanity.He May\n'
                  'Need The Help Of Other Legendary Creatures,Like Mythical\n'
                  'Mothra And The Fiery Rodan. Prepare For A Spectacular Clash Of\n'
                  'Titans As The Fate Of The World Hangs In The Balance.',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.45,
                letterSpacing: 1,
                color: Colors.white,
              ),
            ),
          ),
          // Logos
          Positioned(
              left: 63,
              top: 612,
              child: Image.asset('assets/images/HBO.png', height: 20)),
          Positioned(
              left: 191,
              top: 608,
              child: Image.asset('assets/images/IMAX.png', height: 26)),
          Positioned(
              left: 378,
              top: 612,
              child: Image.asset('assets/images/legendary.png', height: 30)),
          // Botón
          Positioned(
            left: 753,
            top: 542,
            width: 271,
            height: 113,
            child: Container(
              color: const Color(0xFF0F6EBD),
              alignment: Alignment.center,
              child: const Text(
                'BUY TICKETS',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

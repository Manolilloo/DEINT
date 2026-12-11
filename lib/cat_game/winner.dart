import 'package:flutter/material.dart';
import 'data/avatar.dart';

class Winner extends StatelessWidget {
  final Avatar avatar;

  const Winner({
    required this.avatar,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Winner')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              avatar.imagePath,
              width: 180,
              height: 180,
            ),
            const SizedBox(height: 20),
            const Text(
              'Winner',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

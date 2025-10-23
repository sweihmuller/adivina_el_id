import 'package:flutter/material.dart';

class ExitoScreen extends StatelessWidget {
  const ExitoScreen({super.key, required this.intentos});

  final int intentos;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Acertaste!'),
            Image(
              image: NetworkImage(
                'https://www.vhv.rs/dpng/d/388-3887616_imagen-pulgar-arriba-png-png-download-thumbs-up.png',
              ),
            ),
            Text(
              'Has acertado luego de $intentos intentos.',
            ),
            IconButton.filled(
              onPressed: () {
                Navigator.of(
                  context,
                ).popUntil((route) => route.isFirst);
              },
              icon: Icon(Icons.home_filled),
            ),
          ],
        ),
      ),
    );
  }
}

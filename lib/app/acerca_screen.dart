import 'package:flutter/material.dart';

class AcercaScreen extends StatelessWidget {
  const AcercaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                'assets/icon/app_icon.png',
                width: 88,
                height: 88,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Señal Vial v1.0.0',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Señal Vial ayuda a técnicos autenticados a consultar señaléticas, '
              'identificarlas mediante QR y registrar inspecciones con evidencia fotográfica.',
            ),
          ],
        ),
      ),
    );
  }
}

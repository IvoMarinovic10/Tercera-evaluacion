import 'package:flutter/material.dart';

class AcercaScreen extends StatelessWidget {
  const AcercaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Señal Vial ayuda a técnicos autenticados a consultar señaléticas, '
          'identificarlas mediante QR y registrar inspecciones con evidencia fotográfica.',
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/senal_provider.dart';
import 'senaleticas_list_screen.dart';
import 'qr_scanner_screen.dart';
import 'crear_senaletica_screen.dart';
import 'acerca_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SenalProvider>();
    final correo = provider.usuarioActual?.email ?? 'Técnico';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Señal Vial - Menú'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () => provider.cerrarSesion(),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hola, $correo',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _botonMenu(
                    context: context,
                    icono: Icons.list_alt,
                    titulo: 'Señaléticas',
                    color: const Color.fromARGB(255, 228, 0, 65),
                    pantalla: const SenaleticasListScreen(),
                  ),
                  _botonMenu(
                    context: context,
                    icono: Icons.qr_code_scanner,
                    titulo: 'Escanear QR',
                    color: const Color.fromARGB(255, 0, 231, 134),
                    pantalla: const QrScannerScreen(),
                  ),
                  _botonMenu(
                    context: context,
                    icono: Icons.add_location_alt,
                    titulo: 'Nueva Señalética',
                    color: Colors.green,
                    pantalla: const CrearSenaleticaScreen(),
                  ),
                  _botonMenu(
                    context: context,
                    icono: Icons.settings,
                    titulo: 'Acerca de',
                    color: Colors.grey,
                    pantalla: const AcercaScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _botonMenu({
    required BuildContext context,
    required IconData icono,
    required String titulo,
    required Color color,
    required Widget pantalla,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => pantalla));
      },
      child: Card(
        elevation: 3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 48, color: color),
            const SizedBox(height: 10),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

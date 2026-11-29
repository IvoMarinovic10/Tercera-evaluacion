import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/qr_scanner/qr_scanner_screen.dart';
import '../features/senaleticas/crear_senaletica_screen.dart';
import '../features/senaleticas/senaleticas_list_screen.dart';
import '../shared/providers/senal_provider.dart';
import 'acerca_screen.dart';
import 'theme.dart';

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
                    color: SenalVialTheme.asphaltNavy,
                    pantalla: const SenaleticasListScreen(),
                  ),
                  _botonMenu(
                    context: context,
                    icono: Icons.qr_code_scanner,
                    titulo: 'Escanear QR',
                    color: SenalVialTheme.vialAmber,
                    pantalla: const QrScannerScreen(),
                  ),
                  _botonMenu(
                    context: context,
                    icono: Icons.add_location_alt,
                    titulo: 'Nueva Señalética',
                    color: SenalVialTheme.estadoBueno,
                    pantalla: const CrearSenaleticaScreen(),
                  ),
                  _botonMenu(
                    context: context,
                    icono: Icons.info_outline,
                    titulo: 'Acerca de',
                    color: Colors.blueGrey,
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
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => pantalla));
      },
      child: Card(
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icono, size: 48, color: color),
              const SizedBox(height: 10),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

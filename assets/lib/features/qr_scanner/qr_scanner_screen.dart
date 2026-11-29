import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../shared/providers/senal_provider.dart';
import '../senaleticas/detalle_senaletica_screen.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  // Bandera para evitar leer el mismo QR muchas veces por segundo
  bool _procesando = false;

  Future<void> _cuandoDetectaQR(BarcodeCapture captura) async {
    if (_procesando) return;

    final List<Barcode> codigos = captura.barcodes;
    if (codigos.isEmpty) return;

    final String? valorQR = codigos.first.rawValue;
    if (valorQR == null || valorQR.isEmpty) return;

    setState(() => _procesando = true);

    final provider = context.read<SenalProvider>();
    final senaletica = await provider.buscarPorQR(valorQR);

    if (!mounted) return;

    if (provider.errorMensaje != null) {
      await _mostrarDialogo(
        titulo: 'Error de conexión',
        mensaje: provider.errorMensaje!,
      );
      setState(() => _procesando = false);
      return;
    }

    if (senaletica == null) {
      await _mostrarDialogo(
        titulo: 'QR no encontrado',
        mensaje: 'No existe ninguna señalética con el código "$valorQR".',
      );
      setState(() => _procesando = false);
      return;
    }

    if (!senaletica.activa) {
      await _mostrarDialogo(
        titulo: 'Señalética inactiva',
        mensaje: 'La señalética "${senaletica.id}" no se encuentra activa.',
      );
      setState(() => _procesando = false);
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DetalleSenaleticaScreen(senaletica: senaletica),
      ),
    );
  }

  Future<void> _mostrarDialogo({
    required String titulo,
    required String mensaje,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Reintentar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escanear Código QR')),
      body: Stack(
        children: [
          MobileScanner(
            onDetect: _cuandoDetectaQR,
            errorBuilder: (context, error, child) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.no_photography,
                        size: 60,
                        color: SenalVialTheme.estadoMalo,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'No se pudo abrir la cámara. Verifica que aceptaste el permiso de cámara.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Volver'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          // Cuadro guía en el centro usando Stack
          Center(
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                border: Border.all(
                  color: SenalVialTheme.vialAmber,
                  width: 3,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          if (_procesando) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}

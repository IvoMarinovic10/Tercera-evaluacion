import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../providers/senal_provider.dart';
import 'detalle_senaletica_screen.dart';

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

    if (senaletica != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => DetalleSenaleticaScreen(senaletica: senaletica),
        ),
      );
    } else {
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('QR no encontrado'),
          content: Text(
            'No existe ninguna señalética con el código "$valorQR".',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
      setState(() => _procesando = false);
    }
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
                        color: Colors.red,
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
                border: Border.all(color: Colors.amber, width: 3),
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

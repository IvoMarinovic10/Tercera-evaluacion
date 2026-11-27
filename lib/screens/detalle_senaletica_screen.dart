import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../providers/senal_provider.dart';
import 'crear_inspeccion_screen.dart';

class DetalleSenaleticaScreen extends StatefulWidget {
  final Map<String, dynamic> senaletica;

  const DetalleSenaleticaScreen({super.key, required this.senaletica});

  @override
  State<DetalleSenaleticaScreen> createState() =>
      _DetalleSenaleticaScreenState();
}

class _DetalleSenaleticaScreenState extends State<DetalleSenaleticaScreen> {
  late String _estadoActual;

  @override
  void initState() {
    super.initState();
    _estadoActual = widget.senaletica['estadoActual'] ?? 'Sin estado';
    Future.microtask(() {
      if (!mounted) return;
      context.read<SenalProvider>().cargarInspecciones(widget.senaletica['id']);
    });
  }

  String _formatearFecha(dynamic timestamp) {
    if (timestamp is! Timestamp) return 'Sin fecha';
    final d = timestamp.toDate();
    final min = d.minute.toString().padLeft(2, '0');
    return '${d.day}/${d.month}/${d.year} ${d.hour}:$min';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SenalProvider>();

    return Scaffold(
      appBar: AppBar(title: Text('Ficha ${widget.senaletica['id']}')),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.assignment_add),
        label: const Text('Nueva Inspección'),
        onPressed: () async {
          final nuevoEstado = await Navigator.push<String>(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  CrearInspeccionScreen(senaleticaId: widget.senaletica['id']),
            ),
          );
          if (nuevoEstado != null) {
            setState(() => _estadoActual = nuevoEstado);
          }
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.senaletica['nombre'] ?? '',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('Código: ${widget.senaletica['id']}'),
                    Text('Ubicación: ${widget.senaletica['ubicacionTexto']}'),
                    Text('Descripción: ${widget.senaletica['descripcion']}'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Text(
                          'Estado actual: ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Chip(label: Text(_estadoActual)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Historial de Inspecciones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: provider.cargando
                  ? const Center(child: CircularProgressIndicator())
                  : provider.inspecciones.isEmpty
                  ? const Center(
                      child: Text('Aún no hay inspecciones para esta señal.'),
                    )
                  : ListView.builder(
                      itemCount: provider.inspecciones.length,
                      itemBuilder: (context, index) {
                        final insp = provider.inspecciones[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Estado: ${insp['estadoConservacion']}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(_formatearFecha(insp['fechaHora'])),
                                  ],
                                ),
                                Text('Técnico: ${insp['tecnicoEmail']}'),
                                const SizedBox(height: 4),
                                Text('Observación: ${insp['observacion']}'),
                                Text('Recomendación: ${insp['recomendacion']}'),
                                if (insp['fotoUrl'] != null) ...[
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      insp['fotoUrl'],
                                      height: 160,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/senal_provider.dart';
import 'detalle_senaletica_screen.dart';
import 'crear_senaletica_screen.dart';

class SenaleticasListScreen extends StatefulWidget {
  const SenaleticasListScreen({super.key});

  @override
  State<SenaleticasListScreen> createState() => _SenaleticasListScreenState();
}

class _SenaleticasListScreenState extends State<SenaleticasListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      context.read<SenalProvider>().cargarSenaleticas();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SenalProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Señaléticas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => provider.cargarSenaleticas(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CrearSenaleticaScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: _construirCuerpo(provider),
    );
  }

  Widget _construirCuerpo(SenalProvider provider) {
    if (provider.cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMensaje != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(provider.errorMensaje!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => provider.cargarSenaleticas(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (provider.senaleticas.isEmpty) {
      return const Center(
        child: Text('No hay señaléticas registradas todavía.'),
      );
    }

    return ListView.builder(
      itemCount: provider.senaleticas.length,
      itemBuilder: (context, index) {
        final item = provider.senaleticas[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: const Icon(Icons.signpost, color: Colors.amber),
            title: Text('${item['id']} - ${item['nombre']}'),
            subtitle: Text(
              'Ubicación: ${item['ubicacionTexto']}\nEstado: ${item['estadoActual']}',
            ),
            isThreeLine: true,
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetalleSenaleticaScreen(senaletica: item),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

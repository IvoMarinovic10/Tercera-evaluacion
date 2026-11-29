import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../shared/providers/senal_provider.dart';
import '../../shared/widgets/estado_chip.dart';
import 'crear_senaletica_screen.dart';
import 'detalle_senaletica_screen.dart';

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
            tooltip: 'Actualizar listado',
            icon: const Icon(Icons.refresh),
            onPressed: () => provider.cargarSenaleticas(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Nueva señalética',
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
        child: Padding(
          padding: const EdgeInsets.all(24),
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
            leading: const Icon(
              Icons.signpost,
              color: SenalVialTheme.vialAmber,
            ),
            title: Text('${item.id} - ${item.nombre}'),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ubicación: ${item.ubicacionTexto}'),
                  const SizedBox(height: 4),
                  EstadoChip(estado: item.estadoActual),
                ],
              ),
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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/senaletica.dart';
import '../../shared/providers/senal_provider.dart';

class CrearSenaleticaScreen extends StatefulWidget {
  const CrearSenaleticaScreen({super.key});

  @override
  State<CrearSenaleticaScreen> createState() => _CrearSenaleticaScreenState();
}

class _CrearSenaleticaScreenState extends State<CrearSenaleticaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _ubicacionController = TextEditingController();

  String _estadoSeleccionado = 'Bueno';

  // Expresión regular: exige formato como SIG-0001
  final RegExp _regexId = RegExp(r'^SIG-\d{4}$');

  @override
  void dispose() {
    _idController.dispose();
    _nombreController.dispose();
    _descripcionController.dispose();
    _ubicacionController.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<SenalProvider>();
    final exito = await provider.crearSenaletica(
      id: _idController.text.trim().toUpperCase(),
      nombre: _nombreController.text.trim(),
      descripcion: _descripcionController.text.trim(),
      ubicacionTexto: _ubicacionController.text.trim(),
      estadoActual: _estadoSeleccionado,
    );

    if (!mounted) return;

    if (exito) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Señalética guardada correctamente')),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.errorMensaje ?? 'Error al guardar')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cargando = context.watch<SenalProvider>().cargando;

    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Señalética')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: _idController,
                decoration: const InputDecoration(
                  labelText: 'Código único (ej: SIG-0001)',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa el código';
                  }
                  if (!_regexId.hasMatch(valor.trim().toUpperCase())) {
                    return 'Usa el formato SIG-0001 (4 números)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre o tipo (ej: Disco Pare)',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) => (valor == null || valor.trim().isEmpty)
                    ? 'Campo obligatorio'
                    : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
                validator: (valor) => (valor == null || valor.trim().isEmpty)
                    ? 'Campo obligatorio'
                    : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _ubicacionController,
                decoration: const InputDecoration(
                  labelText: 'Ubicación (ej: Av. Brasil esquina Prat)',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) => (valor == null || valor.trim().isEmpty)
                    ? 'Campo obligatorio'
                    : null,
              ),
              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                initialValue: _estadoSeleccionado,
                decoration: const InputDecoration(
                  labelText: 'Estado actual',
                  border: OutlineInputBorder(),
                ),
                items: estadosConservacionPermitidos
                    .map(
                      (estado) => DropdownMenuItem(
                        value: estado,
                        child: Text(estado),
                      ),
                    )
                    .toList(),
                onChanged: (valor) {
                  if (valor != null) {
                    setState(() => _estadoSeleccionado = valor);
                  }
                },
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: cargando ? null : _guardar,
                  child: cargando
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Guardar señalética'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

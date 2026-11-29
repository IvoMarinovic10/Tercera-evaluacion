import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../data/models/senaletica.dart';
import '../../shared/providers/senal_provider.dart';

class CrearInspeccionScreen extends StatefulWidget {
  final String senaleticaId;

  const CrearInspeccionScreen({super.key, required this.senaleticaId});

  @override
  State<CrearInspeccionScreen> createState() => _CrearInspeccionScreenState();
}

class _CrearInspeccionScreenState extends State<CrearInspeccionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _observacionController = TextEditingController();
  final _recomendacionController = TextEditingController();

  String _estadoConservacion = 'Bueno';
  File? _fotoCapturada;

  @override
  void dispose() {
    _observacionController.dispose();
    _recomendacionController.dispose();
    super.dispose();
  }

  Future<void> _tomarFoto() async {
    try {
      final picker = ImagePicker();
      final XFile? imagen = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 600,
        imageQuality: 40,
      );

      if (imagen != null) {
        setState(() {
          _fotoCapturada = File(imagen.path);
        });
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo abrir la cámara. Revisa los permisos.'),
        ),
      );
    }
  }

  Future<void> _guardarInspeccion() async {
    if (!_formKey.currentState!.validate()) return;

    if (_fotoCapturada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes tomar una fotografía de evidencia.'),
        ),
      );
      return;
    }

    final provider = context.read<SenalProvider>();
    final exito = await provider.registrarInspeccion(
      senaleticaId: widget.senaleticaId,
      estadoConservacion: _estadoConservacion,
      observacion: _observacionController.text.trim(),
      recomendacion: _recomendacionController.text.trim(),
      fotoArchivo: _fotoCapturada!,
    );

    if (!mounted) return;

    if (exito) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inspección registrada con éxito')),
      );
      Navigator.pop(context, _estadoConservacion);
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
      appBar: AppBar(title: Text('Inspección ${widget.senaleticaId}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _estadoConservacion,
                decoration: const InputDecoration(
                  labelText: 'Estado de conservación',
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
                    setState(() => _estadoConservacion = valor);
                  }
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _observacionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Observaciones técnicas',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) => (valor == null || valor.trim().isEmpty)
                    ? 'Escribe una observación'
                    : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _recomendacionController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Recomendación',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) => (valor == null || valor.trim().isEmpty)
                    ? 'Escribe una recomendación'
                    : null,
              ),
              const SizedBox(height: 16),

              if (_fotoCapturada != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    _fotoCapturada!,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                )
              else
                Container(
                  height: 140,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(child: Text('Sin fotografía capturada')),
                ),
              const SizedBox(height: 12),

              OutlinedButton.icon(
                icon: const Icon(Icons.camera_alt),
                label: const Text('Tomar Fotografía'),
                onPressed: cargando ? null : _tomarFoto,
              ),
              const SizedBox(height: 20),

              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: cargando ? null : _guardarInspeccion,
                  child: cargando
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Guardar Inspección'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

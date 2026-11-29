import 'package:flutter/material.dart';
import '../../app/theme.dart';

/// Etiqueta visual con color semántico para el estado de conservación.
class EstadoChip extends StatelessWidget {
  final String estado;

  const EstadoChip({super.key, required this.estado});

  @override
  Widget build(BuildContext context) {
    final color = SenalVialTheme.colorPorEstado(estado);
    return Chip(
      label: Text(
        estado,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: color.withValues(alpha: 0.12),
      side: BorderSide(color: color.withValues(alpha: 0.4)),
      visualDensity: VisualDensity.compact,
    );
  }
}

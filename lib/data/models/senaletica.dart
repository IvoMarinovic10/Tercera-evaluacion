import 'package:cloud_firestore/cloud_firestore.dart';

/// Estados de conservación permitidos para una señalética.
const List<String> estadosConservacionPermitidos = ['Bueno', 'Regular', 'Malo'];

/// Modelo tipado para un documento de la colección `senaleticas`.
class Senaletica {
  final String id;
  final String codigoQR;
  final String nombre;
  final String descripcion;
  final String ubicacionTexto;
  final String estadoActual;
  final DateTime? fechaInstalacion;
  final bool activa;

  const Senaletica({
    required this.id,
    required this.codigoQR,
    required this.nombre,
    required this.descripcion,
    required this.ubicacionTexto,
    required this.estadoActual,
    this.fechaInstalacion,
    this.activa = true,
  });

  factory Senaletica.fromMap(Map<String, dynamic> map, {String? docId}) {
    final rawFecha = map['fechaInstalacion'];
    DateTime? fecha;
    if (rawFecha is Timestamp) {
      fecha = rawFecha.toDate();
    } else if (rawFecha is DateTime) {
      fecha = rawFecha;
    }

    final estado = map['estadoActual']?.toString() ?? 'Bueno';

    return Senaletica(
      id: (map['id'] ?? docId ?? '').toString(),
      codigoQR: (map['codigoQR'] ?? map['id'] ?? docId ?? '').toString(),
      nombre: (map['nombre'] ?? '').toString(),
      descripcion: (map['descripcion'] ?? '').toString(),
      ubicacionTexto: (map['ubicacionTexto'] ?? '').toString(),
      estadoActual: estadosConservacionPermitidos.contains(estado)
          ? estado
          : 'Bueno',
      fechaInstalacion: fecha,
      activa: map['activa'] is bool ? map['activa'] as bool : true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'codigoQR': codigoQR,
      'nombre': nombre,
      'descripcion': descripcion,
      'ubicacionTexto': ubicacionTexto,
      'estadoActual': estadoActual,
      'fechaInstalacion': fechaInstalacion != null
          ? Timestamp.fromDate(fechaInstalacion!)
          : Timestamp.now(),
      'activa': activa,
    };
  }

  Senaletica copyWith({String? estadoActual}) {
    return Senaletica(
      id: id,
      codigoQR: codigoQR,
      nombre: nombre,
      descripcion: descripcion,
      ubicacionTexto: ubicacionTexto,
      estadoActual: estadoActual ?? this.estadoActual,
      fechaInstalacion: fechaInstalacion,
      activa: activa,
    );
  }
}

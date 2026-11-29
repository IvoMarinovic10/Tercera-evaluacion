import 'package:cloud_firestore/cloud_firestore.dart';

/// Modelo tipado para un documento de la colección `inspecciones`.
class Inspeccion {
  final String id;
  final String senaleticaId;
  final String tecnicoUid;
  final String tecnicoEmail;
  final DateTime fechaHora;
  final String estadoConservacion;
  final String observacion;
  final String recomendacion;
  final String fotoPath;
  final String fotoUrl;

  const Inspeccion({
    required this.id,
    required this.senaleticaId,
    required this.tecnicoUid,
    required this.tecnicoEmail,
    required this.fechaHora,
    required this.estadoConservacion,
    required this.observacion,
    required this.recomendacion,
    required this.fotoPath,
    required this.fotoUrl,
  });

  factory Inspeccion.fromMap(Map<String, dynamic> map, {String? docId}) {
    final rawFecha = map['fechaHora'];
    DateTime fecha = DateTime.now();
    if (rawFecha is Timestamp) {
      fecha = rawFecha.toDate();
    } else if (rawFecha is DateTime) {
      fecha = rawFecha;
    }

    return Inspeccion(
      id: (map['id'] ?? docId ?? '').toString(),
      senaleticaId: (map['senaleticaId'] ?? '').toString(),
      tecnicoUid: (map['tecnicoUid'] ?? '').toString(),
      tecnicoEmail: (map['tecnicoEmail'] ?? 'sin-correo').toString(),
      fechaHora: fecha,
      estadoConservacion: (map['estadoConservacion'] ?? 'Bueno').toString(),
      observacion: (map['observacion'] ?? '').toString(),
      recomendacion: (map['recomendacion'] ?? '').toString(),
      fotoPath: (map['fotoPath'] ?? '').toString(),
      fotoUrl: (map['fotoUrl'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'senaleticaId': senaleticaId,
      'tecnicoUid': tecnicoUid,
      'tecnicoEmail': tecnicoEmail,
      'fechaHora': Timestamp.fromDate(fechaHora),
      'estadoConservacion': estadoConservacion,
      'observacion': observacion,
      'recomendacion': recomendacion,
      'fotoPath': fotoPath,
      'fotoUrl': fotoUrl,
    };
  }
}

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../models/inspeccion.dart';
import '../models/senaletica.dart';

/// Servicio de acceso a Firebase Authentication, Cloud Firestore y Firebase Storage.
class FirebaseService {
  final FirebaseAuth _auth;
  final FirebaseFirestore _db;
  final FirebaseStorage _storage;

  FirebaseService({
    FirebaseAuth? auth,
    FirebaseFirestore? db,
    FirebaseStorage? storage,
  }) : _auth = auth ?? FirebaseAuth.instance,
       _db = db ?? FirebaseFirestore.instance,
       _storage = storage ?? FirebaseStorage.instance;

  User? get usuarioActual => _auth.currentUser;

  Future<void> iniciarSesion(String correo, String clave) async {
    await _auth.signInWithEmailAndPassword(
      email: correo.trim(),
      password: clave.trim(),
    );
  }

  Future<void> cerrarSesion() async {
    await _auth.signOut();
  }

  Future<List<Senaletica>> obtenerSenaleticas() async {
    final respuesta = await _db.collection('senaleticas').get();
    return respuesta.docs
        .map((doc) => Senaletica.fromMap(doc.data(), docId: doc.id))
        .toList();
  }

  Future<void> crearSenaletica(Senaletica senaletica) async {
    final docRef = _db.collection('senaleticas').doc(senaletica.id);
    final existente = await docRef.get();
    if (existente.exists) {
      throw StateError('Ya existe una señalética con el código ${senaletica.id}.');
    }
    await docRef.set(senaletica.toMap());
  }

  Future<Senaletica?> buscarPorQR(String codigoQR) async {
    final respuesta = await _db
        .collection('senaleticas')
        .where('codigoQR', isEqualTo: codigoQR.trim())
        .get();

    if (respuesta.docs.isEmpty) {
      return null;
    }

    final doc = respuesta.docs.first;
    return Senaletica.fromMap(doc.data(), docId: doc.id);
  }

  Future<List<Inspeccion>> obtenerInspecciones(String senaleticaId) async {
    final respuesta = await _db
        .collection('inspecciones')
        .where('senaleticaId', isEqualTo: senaleticaId)
        .get();

    final lista = respuesta.docs
        .map((doc) => Inspeccion.fromMap(doc.data(), docId: doc.id))
        .toList();

    lista.sort((a, b) => b.fechaHora.compareTo(a.fechaHora));
    return lista;
  }

  Future<void> registrarInspeccion({
    required String senaleticaId,
    required String estadoConservacion,
    required String observacion,
    required String recomendacion,
    required File fotoArchivo,
  }) async {
    final usuario = _auth.currentUser;
    if (usuario == null) {
      throw StateError('Sesión no válida.');
    }

    final docRef = _db.collection('inspecciones').doc();
    final extension =
        fotoArchivo.path.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
    final fotoPath =
        'inspecciones/$senaleticaId/${docRef.id}/evidencia.$extension';

    final tarea = await _storage.ref(fotoPath).putFile(
      fotoArchivo,
      SettableMetadata(
        contentType: extension == 'png' ? 'image/png' : 'image/jpeg',
        customMetadata: {
          'senaleticaId': senaleticaId,
          'inspeccionId': docRef.id,
          'tecnicoUid': usuario.uid,
        },
      ),
    );
    final fotoUrl = await tarea.ref.getDownloadURL();

    final inspeccion = Inspeccion(
      id: docRef.id,
      senaleticaId: senaleticaId,
      tecnicoUid: usuario.uid,
      tecnicoEmail: usuario.email ?? 'sin-correo',
      fechaHora: DateTime.now(),
      estadoConservacion: estadoConservacion,
      observacion: observacion,
      recomendacion: recomendacion,
      fotoPath: fotoPath,
      fotoUrl: fotoUrl,
    );

    await docRef.set(inspeccion.toMap());
    await _db.collection('senaleticas').doc(senaleticaId).update({
      'estadoActual': estadoConservacion,
    });
  }
}

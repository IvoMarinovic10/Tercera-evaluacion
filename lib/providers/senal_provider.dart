import 'dart:io';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class SenalProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  bool cargando = false;
  String? errorMensaje;

  List<dynamic> senaleticas = [];
  List<dynamic> inspecciones = [];

  User? get usuarioActual => _auth.currentUser;

  // --- 1. AUTENTICACIÓN (RF-28) ---
  Future<bool> iniciarSesion(String correo, String clave) async {
    cargando = true;
    errorMensaje = null;
    notifyListeners();

    try {
      await _auth.signInWithEmailAndPassword(
        email: correo.trim(),
        password: clave.trim(),
      );
      cargando = false;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      cargando = false;
      if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        errorMensaje = 'Correo o contraseña incorrectos.';
      } else if (e.code == 'network-request-failed') {
        errorMensaje = 'Sin conexión a internet.';
      } else {
        errorMensaje = 'Error al iniciar sesión: ${e.message}';
      }
      notifyListeners();
      return false;
    } catch (e) {
      cargando = false;
      errorMensaje = 'Ocurrió un error inesperado.';
      notifyListeners();
      return false;
    }
  }

  Future<void> cerrarSesion() async {
    await _auth.signOut();
  }

  // --- 2. LISTAR SEÑALÉTICAS (RF-29) ---
  Future<void> cargarSenaleticas() async {
    cargando = true;
    errorMensaje = null;
    notifyListeners();

    try {
      final respuesta = await _db.collection('senaleticas').get();
      senaleticas = respuesta.docs.map((doc) {
        final datos = doc.data();
        datos['docId'] = doc.id;
        return datos;
      }).toList();
    } catch (e) {
      errorMensaje =
          'No se pudieron cargar las señaléticas. Revisa tu conexión.';
    }

    cargando = false;
    notifyListeners();
  }

  // --- 3. CREAR SEÑALÉTICA (RF-30) ---
  Future<bool> crearSenaletica({
    required String id,
    required String nombre,
    required String descripcion,
    required String ubicacionTexto,
    required String estadoActual,
  }) async {
    cargando = true;
    errorMensaje = null;
    notifyListeners();

    try {
      final existente = await _db.collection('senaleticas').doc(id).get();
      if (existente.exists) {
        cargando = false;
        errorMensaje = 'Ya existe una señalética con el código $id.';
        notifyListeners();
        return false;
      }

      await _db.collection('senaleticas').doc(id).set({
        'id': id,
        'codigoQR': id,
        'nombre': nombre,
        'descripcion': descripcion,
        'ubicacionTexto': ubicacionTexto,
        'estadoActual': estadoActual,
        'fechaInstalacion': Timestamp.now(),
        'activa': true,
      });

      await cargarSenaleticas();
      return true;
    } catch (e) {
      cargando = false;
      errorMensaje = 'Error al guardar la señalética.';
      notifyListeners();
      return false;
    }
  }

  // --- 4. BUSCAR POR CÓDIGO QR (RF-33 / RF-43) ---
  Future<dynamic> buscarPorQR(String codigoQR) async {
    try {
      final respuesta = await _db
          .collection('senaleticas')
          .where('codigoQR', isEqualTo: codigoQR.trim())
          .get();

      if (respuesta.docs.isEmpty) {
        return null;
      }

      final doc = respuesta.docs.first;
      final datos = doc.data();
      datos['docId'] = doc.id;
      return datos;
    } catch (e) {
      errorMensaje = 'Error de conexión al buscar el código QR.';
      notifyListeners();
      return null;
    }
  }

  // --- 5. CARGAR HISTORIAL DE INSPECCIONES (RF-45) ---
  Future<void> cargarInspecciones(String senaleticaId) async {
    cargando = true;
    errorMensaje = null;
    notifyListeners();

    try {
      final respuesta = await _db
          .collection('inspecciones')
          .where('senaleticaId', isEqualTo: senaleticaId)
          .get();

      inspecciones = respuesta.docs.map((doc) {
        final datos = doc.data();
        datos['docId'] = doc.id;
        return datos;
      }).toList();

      inspecciones.sort((a, b) {
        final Timestamp fechaA = a['fechaHora'] ?? Timestamp.now();
        final Timestamp fechaB = b['fechaHora'] ?? Timestamp.now();
        return fechaB.compareTo(fechaA);
      });
    } catch (e) {
      errorMensaje = 'No se pudo cargar el historial de inspecciones.';
    }

    cargando = false;
    notifyListeners();
  }

  // --- 6. GUARDAR INSPECCIÓN Y FOTO EN STORAGE (RF-31, RF-32, RF-34, RF-35, RF-37) ---
  Future<bool> registrarInspeccion({
    required String senaleticaId,
    required String estadoConservacion,
    required String observacion,
    required String recomendacion,
    required File fotoArchivo,
  }) async {
    cargando = true;
    errorMensaje = null;
    notifyListeners();

    try {
      final usuario = _auth.currentUser;
      if (usuario == null) {
        errorMensaje = 'Sesión no válida.';
        cargando = false;
        notifyListeners();
        return false;
      }

      // 1) Crear documento para obtener un identificador estable
      final docRef = _db.collection('inspecciones').doc();
      final extension = fotoArchivo.path.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
      final fotoPath =
          'inspecciones/$senaleticaId/${docRef.id}/evidencia.$extension';

      // 2) Subir la evidencia a Firebase Storage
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

      // 3) Crear documento de inspección en Firestore
      await docRef.set({
        'id': docRef.id,
        'senaleticaId': senaleticaId,
        'tecnicoUid': usuario.uid,
        'tecnicoEmail': usuario.email ?? 'sin-correo',
        'fechaHora': Timestamp.now(),
        'estadoConservacion': estadoConservacion,
        'observacion': observacion,
        'recomendacion': recomendacion,
        'fotoPath': fotoPath,
        'fotoUrl': fotoUrl,
      });

      // 3) Actualizar el estado actual de la señalética
      await _db.collection('senaleticas').doc(senaleticaId).update({
        'estadoActual': estadoConservacion,
      });

      await cargarInspecciones(senaleticaId);
      await cargarSenaleticas();

      return true;
    } catch (e) {
      cargando = false;
      errorMensaje = 'Error al guardar la inspección. Revisa tu conexión.';
      notifyListeners();
      return false;
    }
  }
}

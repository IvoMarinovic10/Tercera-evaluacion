import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../data/models/inspeccion.dart';
import '../../data/models/senaletica.dart';
import '../../data/services/firebase_service.dart';

/// Proveedor de estado centralizado para autenticación, señaléticas e inspecciones.
class SenalProvider extends ChangeNotifier {
  final FirebaseService _service;

  SenalProvider({FirebaseService? service})
    : _service = service ?? FirebaseService();

  bool cargando = false;
  String? errorMensaje;

  List<Senaletica> senaleticas = [];
  List<Inspeccion> inspecciones = [];

  User? get usuarioActual => _service.usuarioActual;

  // --- 1. AUTENTICACIÓN (RF-28) ---
  Future<bool> iniciarSesion(String correo, String clave) async {
    cargando = true;
    errorMensaje = null;
    notifyListeners();

    try {
      await _service.iniciarSesion(correo, clave);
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
    } catch (_) {
      cargando = false;
      errorMensaje = 'Ocurrió un error inesperado.';
      notifyListeners();
      return false;
    }
  }

  Future<void> cerrarSesion() async {
    await _service.cerrarSesion();
  }

  // --- 2. LISTAR SEÑALÉTICAS (RF-29) ---
  Future<void> cargarSenaleticas() async {
    cargando = true;
    errorMensaje = null;
    notifyListeners();

    try {
      senaleticas = await _service.obtenerSenaleticas();
    } catch (_) {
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
      final nueva = Senaletica(
        id: id,
        codigoQR: id,
        nombre: nombre,
        descripcion: descripcion,
        ubicacionTexto: ubicacionTexto,
        estadoActual: estadoActual,
        fechaInstalacion: DateTime.now(),
        activa: true,
      );
      await _service.crearSenaletica(nueva);
      await cargarSenaleticas();
      return true;
    } on StateError catch (e) {
      cargando = false;
      errorMensaje = e.message;
      notifyListeners();
      return false;
    } catch (_) {
      cargando = false;
      errorMensaje = 'Error al guardar la señalética.';
      notifyListeners();
      return false;
    }
  }

  // --- 4. BUSCAR POR CÓDIGO QR (RF-33 / RF-43) ---
  Future<Senaletica?> buscarPorQR(String codigoQR) async {
    errorMensaje = null;
    try {
      return await _service.buscarPorQR(codigoQR);
    } catch (_) {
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
      inspecciones = await _service.obtenerInspecciones(senaleticaId);
    } catch (_) {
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
      await _service.registrarInspeccion(
        senaleticaId: senaleticaId,
        estadoConservacion: estadoConservacion,
        observacion: observacion,
        recomendacion: recomendacion,
        fotoArchivo: fotoArchivo,
      );

      await cargarInspecciones(senaleticaId);
      await cargarSenaleticas();
      return true;
    } on StateError catch (e) {
      cargando = false;
      errorMensaje = e.message;
      notifyListeners();
      return false;
    } catch (_) {
      cargando = false;
      errorMensaje = 'Error al guardar la inspección. Revisa tu conexión.';
      notifyListeners();
      return false;
    }
  }
}

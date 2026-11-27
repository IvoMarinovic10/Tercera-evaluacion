# Señal Vial

Aplicación Android Flutter para que técnicos autenticados consulten señaléticas, las identifiquen mediante QR y registren inspecciones con fotografías.

## Alcance
Incluye RF-28 a RF-35, RF-37, RF-43 y RF-45. Excluye operación offline, sincronización, generación/reemplazo de QR y estados de sincronización.

## Tecnologías
- Flutter/Dart
- Firebase Authentication
- Cloud Firestore
- Firebase Storage
- `provider`
- `mobile_scanner`
- `image_picker`

## Requisitos
- Flutter compatible con el SDK declarado en `pubspec.yaml`.
- Android SDK/JDK 17.
- Proyecto Firebase Android registrado.
- Cuenta de prueba en Firebase Authentication.
- Dispositivo o emulador con cámara para QR y fotografías.

## Configuración
1. Clonar el repositorio.
2. Ejecutar `flutter pub get`.
3. Crear/conectar el proyecto Firebase con FlutterFire CLI.
4. Registrar Android y conservar `android/app/google-services.json` generado.
5. Habilitar Authentication por correo/contraseña.
6. Crear Cloud Firestore y Firebase Storage.
7. Desplegar las reglas:
   ```bash
   firebase deploy --only firestore:rules,storage
   ```
8. Ejecutar `flutter run`.

No se incluyen contraseñas, credenciales privadas, keystores ni claves de firma.

## Datos
- `senaleticas/{id}`: id, codigoQR, nombre, descripcion, ubicacionTexto, estadoActual, fechaInstalacion, activa.
- `inspecciones/{id}`: id, senaleticaId, tecnicoUid, tecnicoEmail, fechaHora, estadoConservacion, observacion, recomendacion, fotoPath, fotoUrl.
- Fotografías: `inspecciones/{senaleticaId}/{inspeccionId}/evidencia.jpg|png`.

## Seguridad y permisos
Las vistas privadas usan `authStateChanges()`. Las reglas exigen sesión para leer y escribir. Los estados de conservación se limitan a Bueno, Regular y Malo. Android requiere permiso de cámara.

## Especificaciones
La metodología SDD está en `specs/`.

## Compilación
```bash
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

La firma release usa `android/key.properties` y un keystore fuera del repositorio. Ejemplo ficticio: `android/key.properties.example`.

## Release
Crear y publicar:
```bash
git tag v1.0.0
git push origin v1.0.0
```
Adjuntar `build/app/outputs/flutter-apk/app-release.apk` al GitHub Release. El AAB firmado se entrega por el medio indicado y debe encontrarse en `build/app/outputs/bundle/release/app-release.aab`.

## Evidencias y uso de IA
Los archivos SDD, fichas de hitos, plan de pruebas y trazabilidad están en el repositorio. Las capturas reales deben corresponder al dispositivo utilizado y pueden guardarse en `docs/evidence/`. Este proyecto utiliza herramientas de IA como apoyo de implementación y documentación; el autor debe revisar y defender el código.

## Recursos externos
- Paquetes mantenidos de pub.dev declarados en `pubspec.yaml`.
- Servicios de Firebase.
- No se usan imágenes personales ni datos reales.

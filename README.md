# Señal Vial

Aplicación móvil Android desarrollada en Flutter para que técnicos autenticados consulten señaléticas, las identifiquen mediante códigos QR y registren inspecciones en terreno con evidencia fotográfica persistida en Firebase.

## Alcance implementado y exclusiones
- **Implementado:** RF-28 (autenticación), RF-29 (consulta de señaléticas), RF-30 (creación de señaléticas desde terreno), RF-31/RF-32 (captura y asociación de fotografías), RF-33/RF-43 (escaneo QR), RF-34 (registro de inspecciones), RF-35 (actualización de conservación: Bueno, Regular, Malo), RF-37 (observaciones y recomendaciones) y RF-45 (historial ordenado descendente).
- **Excluido por alcance:** RF-38 (operación sin conexión), RF-39 (sincronización), RF-40 (estado de sincronización), RF-41/RF-42 (generación/descarga de QR) y RF-46 (reemplazo/desactivación de QR).

## Tecnologías y justificación de dependencias
- **Flutter / Dart** (`sdk: ^3.14.0`): interfaz móvil Android y lógica de negocio.
- **Firebase (`firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`)**: autenticación de técnicos, base de datos documental y almacenamiento de fotografías.
- **`provider` (`^6.1.2`)**: gestión de estado centralizada fuera de las vistas (`SenalProvider`).
- **`mobile_scanner` (`^6.0.2`)**: lectura de códigos QR en tiempo real mediante la cámara del dispositivo.
- **`image_picker` (`^1.1.2`)**: captura fotográfica real con la cámara y vista previa antes de subir a Storage.

## Estructura del repositorio
```text
senal_vial_app/
├── lib/
│   ├── app/                 # navegación, configuración, tema corporativo
│   ├── features/
│   │   ├── auth/            # inicio de sesión
│   │   ├── senaleticas/     # listado, creación y ficha de detalle
│   │   ├── qr_scanner/      # lectura QR con cámara
│   │   └── inspecciones/    # formulario de inspección y fotografía
│   ├── data/                # modelos tipados y servicios Firebase
│   └── shared/              # provider y widgets reutilizables
├── specs/                   # especificaciones SDD (00-context.md a 08-release.md)
├── docs/                    # evidencias por hito y ficha Google Play
├── assets/
│   └── store_listing/       # icono 512x512, feature graphic 1024x500 y capturas
├── test/                    # pruebas unitarias y de widgets
├── README.md
└── CHANGELOG.md
```

## Requisitos previos y configuración
1. Flutter compatible con el SDK declarado en `pubspec.yaml` y Android SDK / JDK 17.
2. Dispositivo Android o emulador con cámara funcional.
3. Clonar el repositorio y ejecutar:
   ```bash
   flutter pub get
   ```
4. Configurar Firebase con FlutterFire CLI, registrar la app Android (conservando `android/app/google-services.json` fuera de secretos públicos si corresponde) y habilitar Authentication (correo/contraseña), Cloud Firestore y Firebase Storage.
5. Desplegar las reglas de seguridad:
   ```bash
   firebase deploy --only firestore:rules,storage
   ```
6. Ejecutar la aplicación:
   ```bash
   flutter run
   ```

## Colecciones Firestore y Storage
- `senaleticas/{id}`: `id`, `codigoQR`, `nombre`, `descripcion`, `ubicacionTexto`, `estadoActual` (`Bueno` | `Regular` | `Malo`), `fechaInstalacion`, `activa`.
- `inspecciones/{id}`: `id`, `senaleticaId`, `tecnicoUid`, `tecnicoEmail`, `fechaHora`, `estadoConservacion`, `observacion`, `recomendacion`, `fotoPath`, `fotoUrl`.
- **Firebase Storage:** `inspecciones/{senaleticaId}/{inspeccionId}/evidencia.jpg|png`.

## Seguridad y permisos
- Las pantallas privadas están protegidas mediante `authStateChanges()`.
- `firestore.rules` y `storage.rules` exigen usuario autenticado (`request.auth != null`) y validan los campos obligatorios y el estado controlado.
- `AndroidManifest.xml` declara el permiso `android.permission.CAMERA`.
- No se incluyen contraseñas, keystores (`*.jks`, `*.keystore`) ni `android/key.properties` en el repositorio.

## Compilación APK y AAB firmado
```bash
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```
La firma release utiliza `android/key.properties` y un keystore externo al repositorio (ver plantilla ficticia en `android/key.properties.example`).
- APK generado: `build/app/outputs/flutter-apk/app-release.apk`
- AAB firmado: `build/app/outputs/bundle/release/app-release.aab`

## Release y flujo de uso
1. Etiquetar y publicar en GitHub Releases (`v1.0.0`) adjuntando `app-release.apk`: https://github.com/IvoMarinovic10/Tercera-evaluacion/releases/tag/v1.0.0
2. Flujo principal: Iniciar sesión → Menú técnico → Consultar listado o Escanear QR → Ficha de señalética e historial → Nueva inspección con fotografía.
3. Notas de versión en [CHANGELOG.md](CHANGELOG.md) y ficha comercial en [docs/store_listing.md](docs/store_listing.md).

## Declaración de autoría, recursos externos y uso de IA
- **Estudiante:** Ivo Marinovic (Fecha: 27/11/2026)
- **Herramientas de IA utilizadas:** Gemini y Copilot como apoyo en implementación y documentación SDD, revisado y comprendido por el autor para su defensa individual.
- **Recursos externos:** Paquetes oficiales de pub.dev declarados en `pubspec.yaml` y servicios de Firebase. No se utilizan imágenes personales ni datos reales en códigos QR.

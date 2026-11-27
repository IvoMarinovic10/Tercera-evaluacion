# 08 - Release

Versión objetivo: 1.0.0+1.

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

El APK queda en `build/app/outputs/flutter-apk/app-release.apk`. El AAB queda en `build/app/outputs/bundle/release/app-release.aab`.

La firma release usa `android/key.properties` y el keystore externo al repositorio. No deben incluirse ni subir estos archivos.

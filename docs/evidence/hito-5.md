# Ficha Hito 5 - Release y defensa

Completar después del release:
- URL del repositorio.
- Tag y GitHub Release.
- URL directa APK.
- Ruta AAB firmado.
- Comandos y resultados.
- Evidencia de firma sin secretos.
- README actualizado.
- Demostración realizada.

## Verificación técnica realizada
- `flutter test`: aprobado.
- `flutter build apk --release`: aprobado; APK generado.
- `flutter build appbundle --release`: aprobado; AAB generado.
- APK verificado por apksigner: firma válida mediante esquema v2.
- AAB contiene entradas de firma `META-INF/UPLOAD.SF` y `META-INF/UPLOAD.RSA`.
- No se revelan rutas, contraseñas ni material de la clave en esta ficha.

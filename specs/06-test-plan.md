# 06 - Plan de pruebas

| ID | Escenario | Datos de prueba | Resultado esperado | Estado / evidencia |
|---|---|---|---|---|
| TC-01 | Login con credenciales válidas | Correo y contraseña de técnico registrado en Firebase Auth | Acceso a la aplicación y sesión activa. | Pendiente evidencia en dispositivo |
| TC-02 | Login con contraseña incorrecta | Correo válido + contraseña errónea | Mensaje de error; no se inicia sesión. | Pendiente evidencia en dispositivo |
| TC-03 | Abrir pantalla privada sin sesión | Estado `currentUser == null` | Redirección al login o bloqueo de acceso. | Pendiente evidencia en dispositivo |
| TC-04 | Consultar señaléticas | Colección `senaleticas` con registros en Firestore | Listado de documentos reales de Firestore. | Pendiente evidencia en dispositivo |
| TC-05 | Escanear QR registrado | QR con texto `SIG-0001` activo en Firestore | Se abre la ficha del activo correcto. | Pendiente evidencia en dispositivo |
| TC-06 | Escanear QR desconocido o inactivo | QR `SIG-9999` o señalética con `activa: false` | Se informa que no existe o no está activo. | Pendiente evidencia en dispositivo |
| TC-07 | Denegar permiso de cámara | Permiso `CAMERA` denegado en Android | La app informa y permite recuperarse sin bloquearse. | Pendiente evidencia en dispositivo |
| TC-08 | Capturar fotografía | Cámara real del dispositivo | Se obtiene imagen real y se muestra vista previa. | Pendiente evidencia en dispositivo |
| TC-09 | Guardar inspección y fotografía | Estado `Regular`, observación, recomendación y foto | Documento en Firestore y archivo/referencia en Storage. | Pendiente evidencia en dispositivo |
| TC-10 | Consultar historial | Señalética con 2 o más inspecciones | Se muestran inspecciones del activo seleccionado, de más reciente a más antigua. | Pendiente evidencia en dispositivo |
| TC-11 | Fallo de red al guardar | Modo avión / sin conexión al guardar | Se informa el error; no se comunica éxito falso. | Pendiente evidencia en dispositivo |
| TC-12 | Instalar APK release | `build/app/outputs/flutter-apk/app-release.apk` | La app instala, inicia y ejecuta el flujo principal. | Pendiente evidencia en dispositivo |

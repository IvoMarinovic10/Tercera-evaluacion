# FICHA HITO 2 – FIREBASE Y AUTENTICACIÓN (DÍAS 4–6)

- **URL del repositorio y commit:** https://github.com/IvoMarinovic10/Tercera-evaluacion / `4906377`
- **Proyecto Firebase configurado (sí/no):** Sí (`lib/firebase_options.dart` y `firebase.json`)
- **Proveedor de autenticación utilizado:** Firebase Authentication (Correo / Contraseña)
- **Prueba de login exitoso (evidencia):** TC-01 — Acceso al menú principal (`HomeScreen`) tras validar sesión.
- **Prueba de credenciales inválidas (resultado):** TC-02 — Muestra mensaje comprensible (`Correo o contraseña incorrectos.`) sin iniciar sesión.
- **Prueba de acceso sin sesión (resultado):** TC-03 — `StreamBuilder<User?>` con `authStateChanges()` redirige automáticamente a `LoginScreen`.
- **Consulta de señaléticas desde Firestore (evidencia):** TC-04 — Listado de documentos reales de la colección `senaleticas` en `SenaleticasListScreen`.
- **Reglas de seguridad revisadas (sí/no; ubicación):** Sí — `firestore.rules` y `storage.rules` (exigen `request.auth != null` y validan campos/estados).
- **Incidencias y correcciones realizadas:** Separación de `FirebaseService`, modelos tipados y manejo de mensajes de error amigables.

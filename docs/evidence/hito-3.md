# FICHA HITO 3 – QR, CÁMARA E INSPECCIÓN (DÍAS 7–10)

- **URL del repositorio y commit:** https://github.com/IvoMarinovic10/Tercera-evaluacion / `4906377`
- **Dispositivo/emulador utilizado:** [COMPLETAR DISPOSITIVO ANDROID Y VERSIÓN]
- **QR válido probado y resultado:** TC-05 — Lectura con `mobile_scanner` y apertura directa de `DetalleSenaleticaScreen`.
- **QR inválido/no registrado probado y resultado:** TC-06 — Diálogo informativo si el QR no existe o la señalética está inactiva, permitiendo reintentar sin bloqueo.
- **Captura con cámara real (evidencia):** TC-08 — Captura con `image_picker` (`ImageSource.camera`) y vista previa en `CrearInspeccionScreen`.
- **Fotografía cargada a Firebase Storage (ruta/evidencia):** TC-09 — Ruta `inspecciones/{senaleticaId}/{inspeccionId}/evidencia.jpg|png` con metadatos y `fotoUrl`.
- **Inspección creada en Firestore (ID/evidencia):** Documento en `inspecciones/{id}` y actualización de `estadoActual` en `senaleticas/{senaleticaId}`.
- **Relación inspección-señalética-técnico verificada:** Vinculación por `senaleticaId`, `tecnicoUid` y `tecnicoEmail`.
- **Observaciones/estado guardados correctamente:** Estado controlado (`Bueno`, `Regular`, `Malo`), observación y recomendación obligatorias.
- **Defectos conocidos y plan de corrección:** Se agregó diferenciación entre QR no encontrado, señalética inactiva y error de red en el escáner.

# 03 - Arquitectura

Flutter presenta pantallas y Provider mantiene el estado. `SenalProvider` coordina Firebase Authentication, Cloud Firestore y Firebase Storage.

```text
UI/Screens -> SenalProvider -> Firebase Auth
                           -> Cloud Firestore
                           -> Firebase Storage
```

Navegación protegida mediante `authStateChanges()`. El escáner usa `mobile_scanner` y la cámara usa `image_picker`.

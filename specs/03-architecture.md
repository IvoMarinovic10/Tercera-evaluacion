# 03 - Arquitectura

La aplicación sigue una arquitectura por features y capas alineada con la estructura del repositorio:

```text
lib/
├── app/                 # Configuración global, tema corporativo, HomeScreen, AcercaScreen y guardia de sesión
├── features/
│   ├── auth/            # LoginScreen (RF-28)
│   ├── senaleticas/     # Listado, creación y ficha de detalle con historial (RF-29, RF-30, RF-45)
│   ├── qr_scanner/      # Escáner QR con control de lecturas repetidas (RF-33, RF-43)
│   └── inspecciones/    # Formulario de inspección y captura fotográfica (RF-31, RF-32, RF-34, RF-35, RF-37)
├── data/
│   ├── models/          # Modelos tipados Senaletica e Inspeccion con serialización segura
│   └── services/        # FirebaseService (Authentication, Cloud Firestore y Firebase Storage)
└── shared/
    ├── providers/       # SenalProvider (ChangeNotifier)
    └── widgets/         # EstadoChip y componentes reutilizables
```

## Flujo de datos
```text
UI (features/) -> SenalProvider (shared/providers/) -> FirebaseService (data/services/) -> Firebase Auth / Firestore / Storage
```

## Decisiones técnicas
- **Navegación protegida**: `StreamBuilder<User?>` sobre `FirebaseAuth.instance.authStateChanges()` en `lib/app/app.dart`.
- **Cámara y QR**: `mobile_scanner` para lectura QR real y `image_picker` para captura fotográfica desde la cámara del dispositivo.
- **Identidad corporativa**: `SenalVialTheme` en `lib/app/theme.dart` define paleta vial (ámbar `#F59E0B`, asfalto `#1E293B`), colores semánticos de estado y áreas táctiles mínimas de 48dp.

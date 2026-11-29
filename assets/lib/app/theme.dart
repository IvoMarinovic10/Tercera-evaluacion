import 'package:flutter/material.dart';

/// Identidad visual corporativa de Señal Vial.
class SenalVialTheme {
  static const Color vialAmber = Color(0xFFF59E0B);
  static const Color asphaltNavy = Color(0xFF1E293B);
  static const Color slateSurface = Color(0xFFF8FAFC);

  static const Color estadoBueno = Color(0xFF16A34A);
  static const Color estadoRegular = Color(0xFFD97706);
  static const Color estadoMalo = Color(0xFFDC2626);

  static Color colorPorEstado(String estado) {
    switch (estado) {
      case 'Bueno':
        return estadoBueno;
      case 'Regular':
        return estadoRegular;
      case 'Malo':
        return estadoMalo;
      default:
        return asphaltNavy;
    }
  }

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: asphaltNavy,
      primary: asphaltNavy,
      secondary: vialAmber,
      surface: slateSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: slateSurface,
      appBarTheme: const AppBarTheme(
        backgroundColor: asphaltNavy,
        foregroundColor: Colors.white,
        centerTitle: false,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: asphaltNavy,
          foregroundColor: Colors.white,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: asphaltNavy,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: vialAmber,
        foregroundColor: asphaltNavy,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

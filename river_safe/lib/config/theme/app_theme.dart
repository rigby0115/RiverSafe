import 'package:flutter/material.dart';

class AppTheme {
  // Paleta de colores RiverSafe
  static const Color primaryBlue = Color(0xFF0055FF); 
  static const Color darkBackground = Color(0xFF121212); 
  static const Color surfaceDark = Color(0xFF1E1E1E); 

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      // Definimos el fondo general de la app aquí
      scaffoldBackgroundColor: darkBackground,
      
      // Color primario semilla para generar tonalidades coherentes
      primaryColor: primaryBlue,

      // CORRECCIÓN 1: Usamos CardThemeData en lugar de CardTheme
      cardTheme: const CardThemeData(
        color: surfaceDark,
        elevation: 2,
        margin: EdgeInsets.all(8), // Un pequeño margen base
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12))),
      ),
      
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0, // Evita que cambie de color al scrollear
      ),

      // CORRECCIÓN 2: ColorScheme actualizado sin 'background'
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        secondary: primaryBlue,
        // En Material 3, 'surface' reemplaza a background en muchos casos
        surface: darkBackground, 
        onSurface: Colors.white, // Color de texto sobre superficie
        error: Color(0xFFCF6679),
      ),
    );
  }
}
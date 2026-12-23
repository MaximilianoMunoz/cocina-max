import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colores.dart';

/// Tema base: Fredoka para la UI, Lilita One para títulos y números
/// (ver [CocinaTexto]).
ThemeData temaCocinaMax() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: CocinaColores.rojoJitomate,
      primary: CocinaColores.rojoJitomate,
      secondary: CocinaColores.turquesaTalavera,
      surface: CocinaColores.cremaTortilla,
    ),
  );
  return base.copyWith(
    scaffoldBackgroundColor: CocinaColores.moradoJamaica,
    textTheme: GoogleFonts.fredokaTextTheme(base.textTheme).apply(
      bodyColor: CocinaColores.tintaMole,
      displayColor: CocinaColores.tintaMole,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      width: 380,
      elevation: 6,
      backgroundColor: CocinaColores.moradoNoche,
      contentTextStyle: CocinaTexto.display(16).copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: CocinaColores.orillaDorada, width: 2),
      ),
    ),
  );
}

abstract final class CocinaTexto {
  /// Lilita One sin color: el color lo pone quien la usa (relleno o
  /// contorno, ver `TextoContorno`).
  static TextStyle display(double tamano) =>
      GoogleFonts.lilitaOne(fontSize: tamano, height: 1.1);

  static TextStyle ui({
    double tamano = 14,
    FontWeight peso = FontWeight.w600,
    Color color = CocinaColores.tintaMole,
  }) => GoogleFonts.fredoka(fontSize: tamano, fontWeight: peso, color: color);
}

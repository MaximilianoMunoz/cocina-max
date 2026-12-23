import 'dart:ui';

/// Tokens de color del design system (canvas "Cocina Max", tablero
/// Fundamentos). Usar SIEMPRE estos nombres, nunca hex sueltos en pantallas.
abstract final class CocinaColores {
  /// CTA principal, alertas.
  static const rojoJitomate = Color(0xFFE8412C);

  /// Monedas, estrellas, highlights.
  static const amarilloMostaza = Color(0xFFFFC229);

  /// Mostrador, botones secundarios, jugador 1.
  static const turquesaTalavera = Color(0xFF17B2A6);

  /// Papel picado, combos, ofertas, jugador 2.
  static const rosaMexicano = Color(0xFFE4157A);

  /// Marcos del HUD, power-ups.
  static const moradoJamaica = Color(0xFF6A2C8F);

  /// Éxito, paciencia llena, "listo".
  static const verdeAguacate = Color(0xFF6CBF3A);

  /// Paciencia media, "se está quemando".
  static const naranjaPapaya = Color(0xFFFF8A1F);

  /// Paneles, burbujas de pedido.
  static const cremaTortilla = Color(0xFFFFF3D6);

  /// Marcos de paneles, barra de madera.
  static const maderaCajeta = Color(0xFFB5652B);

  /// Contornos y texto.
  static const tintaMole = Color(0xFF3B1F14);

  /// Orilla de lo morado (pastillas, avatares).
  static const orillaDorada = Color(0xFFF7DDA6);

  /// Lo morado de los menús: pastillas y botones redondos.
  static const moradoNoche = Color(0xFF4B1766);

  /// Títulos y texto de apoyo sobre papel crema.
  static const tintaTitulo = Color(0xFF4A1D10);
  static const tintaApoyo = Color(0xFF6B4A3A);

  /// La orilla de los papeles.
  static const orillaPapel = Color(0xFFA9682F);

  /// Botón deshabilitado.
  static const deshabilitado = Color(0xFFC9BBA8);

  /// Barra de paciencia: verde → mostaza → papaya → jitomate.
  static Color paciencia(double fraccion) {
    if (fraccion > .6) return verdeAguacate;
    if (fraccion > .4) return amarilloMostaza;
    if (fraccion > .2) return naranjaPapaya;
    return rojoJitomate;
  }
}

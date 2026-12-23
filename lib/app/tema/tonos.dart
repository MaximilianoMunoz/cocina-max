import 'dart:ui';

/// Los cuatro tonos de una pieza con volumen (botones, sellos, letreros):
/// la luz de arriba, su color, la sombra de abajo y el contorno. Lo que
/// lleva [oscura] escribe en el tono del contorno en lugar de blanco.
class Tonos {
  const Tonos(
    this.luz,
    this.base,
    this.sombra,
    this.linea, {
    this.oscura = false,
  });

  final Color luz;
  final Color base;
  final Color sombra;
  final Color linea;
  final bool oscura;

  /// Lo siguiente que hay que hacer (jugar, comprar, listo).
  static const verde = Tonos(
    Color(0xFF93DA5C),
    Color(0xFF5DB52E),
    Color(0xFF3F8A1B),
    Color(0xFF22500B),
  );
  static const rojo = Tonos(
    Color(0xFFFF8468),
    Color(0xFFE8412C),
    Color(0xFFB92A17),
    Color(0xFF5E0C06),
  );
  static const talavera = Tonos(
    Color(0xFF4FE0D2),
    Color(0xFF17B2A6),
    Color(0xFF0D8179),
    Color(0xFF083F3B),
  );
  static const rosa = Tonos(
    Color(0xFFFF7DBB),
    Color(0xFFE4157A),
    Color(0xFFA80C57),
    Color(0xFF4E0428),
  );
  static const oro = Tonos(
    Color(0xFFFFE680),
    Color(0xFFFFC229),
    Color(0xFFD98E0A),
    Color(0xFF6B3E00),
    oscura: true,
  );
  static const morado = Tonos(
    Color(0xFF8E4DBA),
    Color(0xFF5E2388),
    Color(0xFF43155F),
    Color(0xFF220634),
  );
  static const crema = Tonos(
    Color(0xFFFFFFFF),
    Color(0xFFFFF3DC),
    Color(0xFFE2C79C),
    Color(0xFF8A5A2A),
    oscura: true,
  );

  /// Apagado: todavía no se puede.
  static const gris = Tonos(
    Color(0xFFE9E1DA),
    Color(0xFFCFC3B8),
    Color(0xFFA79788),
    Color(0xFF5C4C42),
    oscura: true,
  );
}

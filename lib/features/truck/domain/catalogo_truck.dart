/// Un cosmético: pintura, toldo, estilo de cocina o adorno. Solo se ve:
/// no cambia la partida.
class Cosmetico {
  const Cosmetico({
    required this.id,
    required this.nombre,
    this.monedas = 0,
    this.chiles = 0,
    this.colores = const [],
    this.lugar,
  });

  final String id;
  final String nombre;

  /// Precio (los dos en 0 = se tiene desde el inicio).
  final int monedas;
  final int chiles;

  /// Colores (`#RRGGBB`) para pinturas y toldos.
  final List<String> colores;

  /// Para los adornos: pared, barra o techo.
  final String? lugar;

  bool get gratis => monedas == 0 && chiles == 0;
}

enum TipoCosmetico { pintura, toldo, estilo, adorno }

abstract final class CatalogoTruck {
  static const lugaresAdorno = ['pared', 'barra', 'techo'];

  static const pinturas = [
    Cosmetico(id: 'jitomate', nombre: 'Jitomate', colores: ['#E8412C']),
    Cosmetico(id: 'talavera', nombre: 'Talavera', colores: ['#17B2A6']),
    Cosmetico(id: 'rosa', nombre: 'Rosa mexicano', colores: ['#E4157A']),
    Cosmetico(id: 'jamaica', nombre: 'Jamaica', colores: ['#6A2C8F']),
    Cosmetico(
      id: 'aguacate',
      nombre: 'Aguacate',
      monedas: 400,
      colores: ['#6CBF3A'],
    ),
    Cosmetico(id: 'dorada', nombre: 'Dorada', chiles: 12, colores: ['#D9A93A']),
  ];

  static const toldos = [
    Cosmetico(
      id: 'rojo',
      nombre: 'Crema y rojo',
      colores: ['#FFF3D6', '#E8412C'],
    ),
    Cosmetico(
      id: 'turquesa',
      nombre: 'Crema y talavera',
      colores: ['#FFF3D6', '#17B2A6'],
    ),
    Cosmetico(
      id: 'fiesta',
      nombre: 'Mostaza y rosa',
      colores: ['#FFC229', '#E4157A'],
    ),
    Cosmetico(
      id: 'verde',
      nombre: 'Crema y verde',
      monedas: 300,
      colores: ['#FFF3D6', '#6CBF3A'],
    ),
  ];

  static const estilos = [
    Cosmetico(id: 'talavera', nombre: 'Talavera'),
    Cosmetico(id: 'cantina', nombre: 'Cantina', monedas: 800),
    Cosmetico(id: 'neon', nombre: 'Neón de noche', chiles: 20),
  ];

  static const adornos = [
    Cosmetico(id: 'calavera', nombre: 'Calavera', lugar: 'pared'),
    Cosmetico(
      id: 'mascara',
      nombre: 'Máscara de luchador',
      monedas: 350,
      lugar: 'pared',
    ),
    Cosmetico(
      id: 'nopal',
      nombre: 'Cuadro de nopal',
      chiles: 8,
      lugar: 'pared',
    ),
    Cosmetico(
      id: 'maceta',
      nombre: 'Maceta con nopal',
      monedas: 200,
      lugar: 'barra',
    ),
    Cosmetico(
      id: 'cochinito',
      nombre: 'Cochinito',
      monedas: 300,
      lugar: 'barra',
    ),
    Cosmetico(id: 'molcajete', nombre: 'Molcajete', chiles: 6, lugar: 'barra'),
    Cosmetico(id: 'papelPicado', nombre: 'Papel picado', lugar: 'techo'),
    Cosmetico(id: 'pinata', nombre: 'Piñata', monedas: 450, lugar: 'techo'),
    Cosmetico(id: 'foquitos', nombre: 'Foquitos', chiles: 10, lugar: 'techo'),
  ];

  static List<Cosmetico> de(TipoCosmetico t) => switch (t) {
    TipoCosmetico.pintura => pinturas,
    TipoCosmetico.toldo => toldos,
    TipoCosmetico.estilo => estilos,
    TipoCosmetico.adorno => adornos,
  };

  static Cosmetico? buscar(TipoCosmetico t, String id) {
    for (final c in de(t)) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// Llave con la que se guarda lo comprado (`pintura:dorada`).
  static String llave(TipoCosmetico t, String id) => '${t.name}:$id';
}

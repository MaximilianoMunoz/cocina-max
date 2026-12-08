/// Productos que se compran con dinero (App Store / Google Play). Los ids
/// deben existir igual en las dos tiendas.
enum Producto {
  chiles20('chiles_20', chiles: 20),
  chiles60('chiles_60', chiles: 60),
  chiles130('chiles_130', chiles: 130),
  chiles300('chiles_300', chiles: 300),

  /// Quita los anuncios entre partidas (los de recompensa siguen, porque
  /// los elige el jugador).
  sinAnuncios('sin_anuncios', unaVez: true),

  /// Paquete Lucha Libre: pintura jamaica, toldo de fiesta, máscara y
  /// estilo cantina.
  paqueteLucha('paquete_lucha', unaVez: true);

  const Producto(this.id, {this.chiles = 0, this.unaVez = false});

  final String id;

  /// Chiles de oro que da (0 = no da chiles).
  final int chiles;

  /// Se compra una sola vez (y se puede restaurar).
  final bool unaVez;

  static Producto? porId(String id) {
    for (final p in values) {
      if (p.id == id) return p;
    }
    return null;
  }
}

/// Un producto con el precio que da la tienda del teléfono.
typedef ProductoEnTienda = ({Producto producto, String precio});

/// Compras con dinero real.
abstract interface class ComprasRepository {
  /// Los productos que la tienda tiene dados de alta (vacío si todavía no).
  Future<List<ProductoEnTienda>> productos();

  /// Abre la compra; el resultado llega a quien dio [entregarCon].
  Future<void> comprar(Producto producto);

  /// Vuelve a entregar lo que se compró una sola vez (en otro teléfono).
  Future<void> restaurar();

  /// Quién entrega cada compra (o restauración) terminada. La compra se
  /// cierra con la tienda solo si [entregar] regresa `true`; si no, la
  /// tienda la vuelve a mandar después y no se pierde.
  void entregarCon(Future<bool> Function(Producto producto) entregar);
}

/// Lo que puede dar un anuncio con recompensa.
enum PremioAnuncio { monedas, chiles, duplicar }

/// Anuncios (AdMob).
abstract interface class AnunciosRepository {
  Future<void> iniciar();

  /// Muestra un anuncio con recompensa; `true` si se vio completo.
  Future<bool> conRecompensa();

  /// Anuncio entre partidas (si hay uno cargado).
  Future<void> entrePartidas();
}

/// Sin anuncios ni compras (pruebas y antes de configurar las tiendas).
class TiendaApagada implements ComprasRepository, AnunciosRepository {
  const TiendaApagada();

  @override
  Future<List<ProductoEnTienda>> productos() async => const [];

  @override
  Future<void> comprar(Producto producto) async {}

  @override
  Future<void> restaurar() async {}

  @override
  void entregarCon(Future<bool> Function(Producto producto) entregar) {}

  @override
  Future<void> iniciar() async {}

  @override
  Future<bool> conRecompensa() async => false;

  @override
  Future<void> entrePartidas() async {}
}

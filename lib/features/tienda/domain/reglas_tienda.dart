import '../../jugador/domain/perfil_jugador.dart';
import '../../truck/domain/catalogo_truck.dart';
import 'tienda.dart';

/// Reglas de la tienda: lo que dan los anuncios (con límite por día) y lo
/// que entrega cada compra.
abstract final class ReglasTienda {
  static const monedasPorAnuncio = 100;
  static const chilesPorAnuncio = 2;
  static const anunciosDeMonedas = 5;
  static const anunciosDeChiles = 1;

  /// Cada cuántas partidas sale un anuncio entre partidas.
  static const partidasEntreAnuncios = 3;

  /// El día como número (20261208), para reiniciar los límites.
  static int dia(DateTime t) => t.year * 10000 + t.month * 100 + t.day;

  /// Cuántos anuncios de [premio] le quedan hoy.
  static int quedan(PerfilJugador p, PremioAnuncio premio, DateTime hoy) {
    final vistos = p.anunciosHoy['dia'] == dia(hoy)
        ? p.anunciosHoy
        : const <String, int>{};
    return switch (premio) {
      PremioAnuncio.monedas => anunciosDeMonedas - (vistos['monedas'] ?? 0),
      PremioAnuncio.chiles => anunciosDeChiles - (vistos['chiles'] ?? 0),
      PremioAnuncio.duplicar => 1,
    };
  }

  /// Lo que da un anuncio visto completo; `null` si ya no le quedan hoy.
  /// Con [duplicar] se le dan otra vez las monedas de su última partida.
  static PerfilJugador? premiar(
    PerfilJugador p,
    PremioAnuncio premio,
    DateTime hoy, {
    int duplicar = 0,
  }) {
    if (quedan(p, premio, hoy) <= 0) return null;
    final d = dia(hoy);
    final vistos = <String, int>{
      ...(p.anunciosHoy['dia'] == d ? p.anunciosHoy : const <String, int>{}),
      'dia': d,
    };
    return switch (premio) {
      PremioAnuncio.monedas => p.copyWith(
        monedas: p.monedas + monedasPorAnuncio,
        anunciosHoy: {...vistos, 'monedas': (vistos['monedas'] ?? 0) + 1},
      ),
      PremioAnuncio.chiles => p.copyWith(
        chiles: p.chiles + chilesPorAnuncio,
        anunciosHoy: {...vistos, 'chiles': (vistos['chiles'] ?? 0) + 1},
      ),
      PremioAnuncio.duplicar => p.copyWith(monedas: p.monedas + duplicar),
    };
  }

  /// Entrega lo que se compró con dinero. Lo que se compra una vez no se
  /// entrega dos veces.
  static PerfilJugador aplicarCompra(PerfilJugador p, Producto producto) {
    switch (producto) {
      case Producto.sinAnuncios:
        return p.copyWith(sinAnuncios: true);
      case Producto.paqueteLucha:
        const incluye = [
          (TipoCosmetico.adorno, 'mascara'),
          (TipoCosmetico.estilo, 'cantina'),
          (TipoCosmetico.toldo, 'verde'),
        ];
        final nuevos = [
          for (final (t, id) in incluye)
            if (!p.cosmeticos.contains(CatalogoTruck.llave(t, id)))
              CatalogoTruck.llave(t, id),
        ];
        return p.copyWith(
          cosmeticos: [...p.cosmeticos, ...nuevos],
          truck: p.truck.copyWith(
            pintura: 'jamaica',
            toldo: 'verde',
            estilo: 'cantina',
            adornos: {...p.truck.adornos, 'pared': 'mascara'},
          ),
        );
      default:
        return p.copyWith(chiles: p.chiles + producto.chiles);
    }
  }
}

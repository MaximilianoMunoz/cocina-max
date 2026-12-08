import '../../jugador/domain/perfil_jugador.dart';
import 'apariencia_truck.dart';
import 'catalogo_truck.dart';
import 'filtro_nombres.dart';

/// Reglas de la personalización: qué se tiene, comprarlo y ponerlo. Todo
/// es de adorno (no cambia la partida).
abstract final class ReglasTruck {
  static const largoNombre = 20;

  static bool tiene(PerfilJugador p, TipoCosmetico t, String id) {
    final c = CatalogoTruck.buscar(t, id);
    if (c == null) return false;
    return c.gratis || p.cosmeticos.contains(CatalogoTruck.llave(t, id));
  }

  /// La mascota del techo: la hamburguesa siempre; el hot dog y el taco
  /// cuando se tiene su menú.
  static bool tieneMascota(PerfilJugador p, String mascota) =>
      switch (mascota) {
        'hotDog' => p.menus.contains('hotDogs'),
        'taco' => p.menus.contains('tacos'),
        _ => true,
      };

  /// Compra [id] y lo pone; `null` si no alcanza o ya se tiene.
  static PerfilJugador? comprar(
    PerfilJugador p,
    TipoCosmetico t,
    String id, {
    required bool conChiles,
  }) {
    final c = CatalogoTruck.buscar(t, id);
    if (c == null || tiene(p, t, id)) return null;
    if (conChiles
        ? (c.chiles == 0 || p.chiles < c.chiles)
        : (c.monedas == 0 || p.monedas < c.monedas)) {
      return null;
    }
    final comprado = p.copyWith(
      monedas: conChiles ? p.monedas : p.monedas - c.monedas,
      chiles: conChiles ? p.chiles - c.chiles : p.chiles,
      cosmeticos: [...p.cosmeticos, CatalogoTruck.llave(t, id)],
    );
    return poner(comprado, t, id);
  }

  /// Pone [id] (si se tiene). Un adorno que ya está puesto se quita.
  static PerfilJugador? poner(PerfilJugador p, TipoCosmetico t, String id) {
    if (!tiene(p, t, id)) return null;
    final truck = p.truck;
    final nuevo = switch (t) {
      TipoCosmetico.pintura => truck.copyWith(pintura: id),
      TipoCosmetico.toldo => truck.copyWith(toldo: id),
      TipoCosmetico.estilo => truck.copyWith(estilo: id),
      TipoCosmetico.adorno => _alternarAdorno(truck, id),
    };
    return p.copyWith(truck: nuevo);
  }

  static AparienciaTruck _alternarAdorno(AparienciaTruck truck, String id) {
    final lugar = CatalogoTruck.buscar(TipoCosmetico.adorno, id)!.lugar!;
    final adornos = {...truck.adornos};
    if (adornos[lugar] == id) {
      adornos.remove(lugar);
    } else {
      adornos[lugar] = id;
    }
    return truck.copyWith(adornos: adornos);
  }

  static PerfilJugador? ponerMascota(PerfilJugador p, String mascota) =>
      tieneMascota(p, mascota)
      ? p.copyWith(truck: p.truck.copyWith(mascota: mascota))
      : null;

  /// Cambia el nombre del truck; `null` si es muy largo o trae groserías.
  static PerfilJugador? nombrar(PerfilJugador p, String nombre) {
    final limpio = nombre.trim();
    if (limpio.length > largoNombre || !FiltroNombres.esLimpio(limpio)) {
      return null;
    }
    return p.copyWith(truck: p.truck.copyWith(nombre: limpio));
  }

  /// Colores del truck para dibujarlo.
  static ({String cuerpo, String toldoA, String toldoB}) colores(
    AparienciaTruck t,
  ) {
    final pintura =
        CatalogoTruck.buscar(TipoCosmetico.pintura, t.pintura) ??
        CatalogoTruck.pinturas.first;
    final toldo =
        CatalogoTruck.buscar(TipoCosmetico.toldo, t.toldo) ??
        CatalogoTruck.toldos.first;
    return (
      cuerpo: pintura.colores.first,
      toldoA: toldo.colores.first,
      toldoB: toldo.colores.last,
    );
  }
}

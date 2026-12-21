import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comida.dart';
import 'arte_comun.dart';

final _cache = <String, ({String svg, double alto})>{};

/// SVG de una hamburguesa armada en vista 3/4, con [capas] de arriba hacia
/// abajo (como `Pedido.capas`). Mide 100 de ancho y [alto] de alto. Se ve
/// un poco desde arriba, así que sin el pan se nota lo último que se puso,
/// y lo de abajo asoma por la orilla.
({String svg, double alto}) svgHamburguesa(List<Ingrediente> capas) =>
    _cache.putIfAbsent(capas.map((c) => c.index).join(','), () {
      final cerrada = capas.firstOrNull == Ingrediente.panArriba;
      final b = StringBuffer();
      if (capas.contains(Ingrediente.panAbajo)) b.write(cuerpoPanAbajo());
      var y = 0.0;
      for (final c in capas.reversed) {
        final capa = capaHamburguesa(c.name);
        if (capa == null) continue;
        y -= capa.sube;
        b.write(mover(0, y, 1, capa.dibujo));
      }
      if (cerrada) b.write(mover(0, y - 5, 1, cuerpoPanArriba()));
      final arriba = cerrada ? y - 38 : y - 15;
      final alto = 19 - arriba;
      return (
        svg: documento('-42 ${n(arriba)} 84 ${n(alto)}', b.toString()),
        alto: 100 * alto / 84,
      );
    });

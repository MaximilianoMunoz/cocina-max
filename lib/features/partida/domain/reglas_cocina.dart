import 'cliente_en_fila.dart';
import 'cocina.dart';
import 'estado_partida.dart';
import 'ingrediente.dart';
import 'nivel.dart';
import 'pedido.dart';
import 'reglas_partida.dart';

enum _Area { plancha, freidora, bebidas }

/// Reglas de la cocina: cocción, platos de armado y lo que hace cada toque.
/// Todo pasa en el momento del toque: la carne cruda brinca a la plancha, la
/// dorada al plato y el plato listo al cliente.
abstract final class ReglasCocina {
  /// Segundos (a velocidad normal) para estar listo, empezar a quemarse y
  /// quemarse del todo.
  static const _tiempos = {
    Ingrediente.carne: (listo: 5.0, quemandose: 9.0, quemado: 12.0),
    Ingrediente.papas: (listo: 4.0, quemandose: 8.0, quemado: 11.0),
    Ingrediente.aros: (listo: 4.0, quemandose: 8.0, quemado: 11.0),
  };

  /// Segundos para llenar un vaso (las bebidas no se queman).
  static const segundosLlenado = 3.0;

  /// Lugares de la plancha que caben en la parrilla (los demás se ven con
  /// candado hasta comprar la mejora).
  static const lugaresParrilla = 4;

  static const platos = 3;

  static Cocina cocinaInicial(Nivel nivel, Modificadores m) => Cocina(
    plancha: List.filled(m.lugaresPlancha.clamp(1, lugaresParrilla), null),
    freidora: List.filled(nivel.freidora.length, null),
    bebidas: List.filled(nivel.bebidas.length, null),
    platos: List.filled(platos, const Plato()),
  );

  static double _segundosListo(Ingrediente i) =>
      i.estacion == Estacion.bebidas ? segundosLlenado : _tiempos[i]!.listo;

  static EstadoCoccion estado(Coccion c) {
    final s = c.segundos;
    if (c.ingrediente.estacion == Estacion.bebidas) {
      if (s >= segundosLlenado) return EstadoCoccion.listo;
      return s < .3 ? EstadoCoccion.crudo : EstadoCoccion.cocinando;
    }
    final t = _tiempos[c.ingrediente]!;
    if (s < .6) return EstadoCoccion.crudo;
    if (s < t.listo) return EstadoCoccion.cocinando;
    if (s < t.quemandose) return EstadoCoccion.listo;
    if (s < t.quemado) return EstadoCoccion.quemandose;
    return EstadoCoccion.quemado;
  }

  /// Avance hacia "listo" (0 a 1): el relojito de cocción o lo lleno del
  /// vaso.
  static double progreso(Coccion c) =>
      (c.segundos / _segundosListo(c.ingrediente)).clamp(0.0, 1.0);

  /// Qué tan cocido va, de 0 (crudo) a 1 (en su punto) y hasta 2
  /// (quemado), para pintarlo cada vez más dorado.
  static double punto(Coccion c) {
    if (c.ingrediente.estacion == Estacion.bebidas) return progreso(c);
    final t = _tiempos[c.ingrediente]!;
    final s = c.segundos;
    if (s <= t.listo) return s / t.listo;
    return 1 + ((s - t.listo) / (t.quemado - t.listo)).clamp(0.0, 1.0);
  }

  /// Mientras se está quemando: lo que le queda antes de quemarse del todo
  /// (1 = acaba de empezar, 0 = ya se quemó).
  static double margenQuemado(Coccion c) {
    final t = _tiempos[c.ingrediente];
    if (t == null) return 1;
    return (1 - (c.segundos - t.quemandose) / (t.quemado - t.quemandose)).clamp(
      0.0,
      1.0,
    );
  }

  // ---------------------------------------------------------------------
  // Toques del jugador
  // ---------------------------------------------------------------------

  /// Cumple [accion] en el momento. Se ignora si la partida no está
  /// corriendo.
  static EstadoPartida tocar(EstadoPartida e, AccionCocina accion) {
    if (e.terminada || e.pausada || e.enCuentaRegresiva) return e;
    return switch (accion) {
      AccionPlancha(:final lugar) => _tocarCoccion(
        e,
        _Area.plancha,
        lugar,
        Ingrediente.carne,
      ),
      AccionFreidora(:final lugar) =>
        lugar < e.nivel.freidora.length
            ? _tocarCoccion(e, _Area.freidora, lugar, e.nivel.freidora[lugar])
            : e,
      AccionBebida(:final lugar) =>
        lugar < e.nivel.bebidas.length
            ? _tocarCoccion(e, _Area.bebidas, lugar, e.nivel.bebidas[lugar])
            : e,
      AccionIngrediente(:final ingrediente) => _tocarIngrediente(
        e,
        ingrediente,
      ),
      AccionBasura() => _tirarPlato(e),
      AccionPlato(:final plato) => _tocarPlato(e, plato),
      AccionCliente(:final clienteId) => _tocarCliente(e, clienteId),
    };
  }

  /// El cliente que espera justo la hamburguesa de [plato] (el de menos
  /// paciencia primero), o `null`.
  static int? clienteParaPlato(EstadoPartida e, int plato) {
    if (plato >= e.cocina.platos.length) return null;
    final p = e.cocina.platos[plato];
    return _menosPaciente(
      e,
      (c) => !c.hamburguesaServida && c.pedido.loCumple(p),
    );
  }

  /// El cliente que todavía espera [extra] (el de menos paciencia primero).
  static int? clienteParaExtra(EstadoPartida e, Ingrediente extra) =>
      _menosPaciente(e, (c) => c.extrasPendientes.contains(extra));

  static int? _menosPaciente(
    EstadoPartida e,
    bool Function(ClienteEnFila cliente) filtro,
  ) {
    final candidatos = e.clientes.where(filtro).toList()
      ..sort((a, b) => a.fraccionPaciencia.compareTo(b.fraccionPaciencia));
    return candidatos.isEmpty ? null : candidatos.first.id;
  }

  /// A qué plato va [ingrediente] (carne, queso, verdura o salsa): a uno en
  /// el que siga cabiendo en el pedido de alguien. Primero los que van más
  /// avanzados, pero sin echar a perder uno que ya está listo. `null` = a
  /// ninguno.
  static int? platoPara(EstadoPartida e, Ingrediente ingrediente) {
    final pedidos = [
      for (final c in e.clientes)
        if (!c.hamburguesaServida) c.pedido,
    ];
    final platos = e.cocina.platos;
    int? mejor;
    var puntos = -1;
    for (var i = 0; i < platos.length; i++) {
      final plato = platos[i];
      final con = [...plato.relleno, ingrediente];
      if (!pedidos.any((p) => p.admite(con))) continue;
      final yaListo = pedidos.any((p) => p.loCumple(plato));
      final p = (yaListo ? 0 : 100) + plato.relleno.length;
      if (p > puntos) {
        mejor = i;
        puntos = p;
      }
    }
    return mejor;
  }

  static EstadoPartida _tocarIngrediente(EstadoPartida e, Ingrediente i) {
    if (!e.nivel.ingredientes.contains(i)) return e;
    final x = DisposicionCocina.ingrediente(i, e.nivel);
    if (i == Ingrediente.carne) {
      final libre = e.cocina.plancha.indexOf(null);
      if (libre < 0) {
        return ReglasPartida.conEvento(
          e,
          TipoEvento.planchaLlena,
          DisposicionCocina.medio(DisposicionCocina.plancha),
        );
      }
      return _tocarCoccion(e, _Area.plancha, libre, Ingrediente.carne);
    }
    if (i.esPostre) return _servirExtra(e, i, x, e.cocina);
    if (!i.esRelleno) return e;
    final destino = platoPara(e, i);
    if (destino == null) {
      return ReglasPartida.conEvento(e, TipoEvento.nadieLoPidio, x);
    }
    return e.copyWith(cocina: _agregarAlPlato(e.cocina, destino, i));
  }

  static EstadoPartida _tocarPlato(EstadoPartida e, int plato) {
    if (plato >= e.cocina.platos.length) return e;
    final cliente = clienteParaPlato(e, plato);
    if (cliente != null) return _entregarPlato(e, plato, cliente);
    final actual = e.cocina.platoSeleccionado;
    final nuevo = actual == plato || e.cocina.platos[plato].vacio
        ? null
        : plato;
    return e.copyWith(cocina: e.cocina.copyWith(platoSeleccionado: nuevo));
  }

  static EstadoPartida _tocarCliente(EstadoPartida e, int clienteId) {
    final cliente = e.clientes.where((c) => c.id == clienteId).firstOrNull;
    if (cliente == null || cliente.hamburguesaServida) return e;
    final platos = e.cocina.platos;
    for (var i = 0; i < platos.length; i++) {
      if (cliente.pedido.loCumple(platos[i])) {
        return _entregarPlato(e, i, clienteId);
      }
    }
    return e;
  }

  static EstadoPartida _entregarPlato(EstadoPartida e, int plato, int id) {
    final k = e.cocina;
    final sinPlato = e.copyWith(
      cocina: k.copyWith(
        platoSeleccionado: k.platoSeleccionado == plato
            ? null
            : k.platoSeleccionado,
        platos: _cambiarPlato(k.platos, plato, const Plato()),
      ),
    );
    return ReglasPartida.servirHamburguesa(sinPlato, id);
  }

  static EstadoPartida _tirarPlato(EstadoPartida e) {
    final seleccionado = e.cocina.platoSeleccionado;
    final x = DisposicionCocina.medio(DisposicionCocina.basura);
    if (seleccionado == null || e.cocina.platos[seleccionado].vacio) {
      return ReglasPartida.conEvento(e, TipoEvento.eligePlato, x);
    }
    final cocina = e.cocina.copyWith(
      platoSeleccionado: null,
      platos: _cambiarPlato(e.cocina.platos, seleccionado, const Plato()),
    );
    return ReglasPartida.conEvento(
      ReglasPartida.desperdiciar(e.copyWith(cocina: cocina)),
      TipoEvento.basura,
      x,
      valor: -ReglasPartida.costoDesperdicio,
    );
  }

  /// Le da [extra] al cliente que lo espera. [cocina] es como queda la
  /// cocina si sí se entrega (sin el vaso o la canastilla).
  static EstadoPartida _servirExtra(
    EstadoPartida e,
    Ingrediente extra,
    double x,
    Cocina cocina,
  ) {
    final cliente = clienteParaExtra(e, extra);
    if (cliente == null) {
      return ReglasPartida.conEvento(e, TipoEvento.nadieLoPidio, x);
    }
    return ReglasPartida.servirExtra(
      e.copyWith(cocina: cocina),
      cliente,
      extra,
    );
  }

  // ---------------------------------------------------------------------
  // Estaciones
  // ---------------------------------------------------------------------

  static List<Coccion?> _lista(Cocina k, _Area area) => switch (area) {
    _Area.plancha => k.plancha,
    _Area.freidora => k.freidora,
    _Area.bebidas => k.bebidas,
  };

  static Cocina _conLista(Cocina k, _Area area, List<Coccion?> lista) =>
      switch (area) {
        _Area.plancha => k.copyWith(plancha: lista),
        _Area.freidora => k.copyWith(freidora: lista),
        _Area.bebidas => k.copyWith(bebidas: lista),
      };

  static double _x(EstadoPartida e, _Area area, int lugar) => switch (area) {
    _Area.plancha => DisposicionCocina.lugarPlancha(lugar),
    _Area.freidora => DisposicionCocina.centro(
      DisposicionCocina.freidora,
      lugar,
      e.cocina.freidora.length,
    ),
    _Area.bebidas => DisposicionCocina.centro(
      DisposicionCocina.bebidas,
      lugar,
      e.cocina.bebidas.length,
    ),
  };

  static List<Coccion?> _cambiar(
    List<Coccion?> lista,
    int lugar,
    Coccion? valor,
  ) => [for (var i = 0; i < lista.length; i++) i == lugar ? valor : lista[i]];

  /// Lugar vacío: empieza a cocinar. Listo: la carne va al plato y lo demás
  /// al cliente que lo pidió. Quemado: a la basura (cuesta monedas). Crudo
  /// o cocinándose: no pasa nada.
  static EstadoPartida _tocarCoccion(
    EstadoPartida e,
    _Area area,
    int lugar,
    Ingrediente nuevo,
  ) {
    final lista = _lista(e.cocina, area);
    if (lugar >= lista.length) return e;
    final actual = lista[lugar];
    final x = _x(e, area, lugar);
    if (actual == null) {
      final lleno = _cambiar(lista, lugar, Coccion(ingrediente: nuevo));
      return e.copyWith(cocina: _conLista(e.cocina, area, lleno));
    }
    final sinEso = _conLista(e.cocina, area, _cambiar(lista, lugar, null));
    switch (estado(actual)) {
      case EstadoCoccion.crudo:
      case EstadoCoccion.cocinando:
        return e;
      case EstadoCoccion.quemado:
        return ReglasPartida.conEvento(
          ReglasPartida.desperdiciar(e.copyWith(cocina: sinEso)),
          TipoEvento.quemado,
          x,
          valor: -ReglasPartida.costoDesperdicio,
        );
      case EstadoCoccion.listo:
      case EstadoCoccion.quemandose:
        if (area != _Area.plancha) {
          return _servirExtra(e, actual.ingrediente, x, sinEso);
        }
        final destino = platoPara(e, Ingrediente.carne);
        if (destino == null) {
          return ReglasPartida.conEvento(e, TipoEvento.sinPlato, x);
        }
        return e.copyWith(
          cocina: _agregarAlPlato(sinEso, destino, Ingrediente.carne),
        );
    }
  }

  // ---------------------------------------------------------------------
  // Platos
  // ---------------------------------------------------------------------

  static List<Plato> _cambiarPlato(List<Plato> platos, int i, Plato plato) => [
    for (var j = 0; j < platos.length; j++) j == i ? plato : platos[j],
  ];

  static Cocina _agregarAlPlato(Cocina k, int i, Ingrediente ingrediente) =>
      k.copyWith(
        platos: _cambiarPlato(k.platos, i, k.platos[i].con(ingrediente)),
      );

  // ---------------------------------------------------------------------
  // Tiempo
  // ---------------------------------------------------------------------

  /// Avanza la cocción [dt] segundos (al doble con "Fuego rápido").
  static EstadoPartida avanzar(EstadoPartida e, double dt) {
    final m = e.modificadores;
    final k = e.cocina;
    final fuego = e.fuegoRapidoRestante > 0 ? 2.0 : 1.0;
    List<Coccion?> avanza(List<Coccion?> lista, double velocidad) => [
      for (final c in lista)
        c?.copyWith(segundos: c.segundos + dt * velocidad * fuego),
    ];
    return e.copyWith(
      cocina: k.copyWith(
        plancha: avanza(k.plancha, m.velocidadPlancha),
        freidora: avanza(k.freidora, m.velocidadFreidora),
        bebidas: avanza(k.bebidas, m.velocidadBebidas),
      ),
    );
  }

  /// Cocción instantánea: todo lo que está en la lumbre queda listo.
  static EstadoPartida todoListo(EstadoPartida e) {
    List<Coccion?> listos(List<Coccion?> lista) => [
      for (final c in lista)
        if (c == null)
          null
        else if (estado(c) == EstadoCoccion.crudo ||
            estado(c) == EstadoCoccion.cocinando)
          c.copyWith(segundos: _segundosListo(c.ingrediente))
        else
          c,
    ];
    final k = e.cocina;
    return e.copyWith(
      cocina: k.copyWith(
        plancha: listos(k.plancha),
        freidora: listos(k.freidora),
        bebidas: listos(k.bebidas),
      ),
    );
  }
}

import 'cocina.dart';
import 'estado_partida.dart';
import 'ingrediente.dart';
import 'nivel.dart';
import 'pedido.dart';
import 'reglas_partida.dart';

enum _Area { plancha, freidora, bebidas }

/// Reglas de la cocina: cocción, platos de armado y el chef que camina
/// cumpliendo los toques del jugador en orden.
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

  /// El chef no acepta más de 4 toques pendientes.
  static const maxCola = 4;

  /// Ancho de la cocina que recorre el chef por segundo.
  static const velocidadChef = 1.6;

  static Cocina cocinaInicial(Nivel nivel, Modificadores m) => Cocina(
    plancha: List.filled(m.lugaresPlancha, null),
    freidora: List.filled(nivel.freidora.length, null),
    bebidas: List.filled(nivel.bebidas.length, null),
    platos: const [Plato(), Plato(), Plato()],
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

  /// Avance hacia "listo" (0 a 1) para el anillo de cocción.
  static double progreso(Coccion c) =>
      (c.segundos / _segundosListo(c.ingrediente)).clamp(0.0, 1.0);

  // ---------------------------------------------------------------------
  // Posiciones
  // ---------------------------------------------------------------------

  /// A dónde camina el chef para cumplir [accion] (0 a 1).
  static double posicion(AccionCocina accion, EstadoPartida e) {
    final k = e.cocina;
    return switch (accion) {
      AccionPlancha(:final lugar) => DisposicionCocina.centro(
        DisposicionCocina.plancha,
        lugar,
        k.plancha.length,
      ),
      AccionFreidora(:final lugar) => DisposicionCocina.centro(
        DisposicionCocina.freidora,
        lugar,
        k.freidora.length,
      ),
      AccionBebida(:final lugar) => DisposicionCocina.centro(
        DisposicionCocina.bebidas,
        lugar,
        k.bebidas.length,
      ),
      AccionIngrediente(:final ingrediente) => posicionIngrediente(
        ingrediente,
        e.nivel,
      ),
      AccionBasura() => DisposicionCocina.basura,
      AccionEntregar(:final plato) => DisposicionCocina.platos[plato],
    };
  }

  static double posicionIngrediente(Ingrediente i, Nivel nivel) {
    if (i == Ingrediente.panAbajo) {
      return DisposicionCocina.centro(DisposicionCocina.pan, 0, 2);
    }
    if (i == Ingrediente.panArriba) {
      return DisposicionCocina.centro(DisposicionCocina.pan, 1, 2);
    }
    final verduras = nivel.verdurasYSalsas;
    final v = verduras.indexOf(i);
    if (v >= 0) {
      return DisposicionCocina.centro(
        DisposicionCocina.verduras,
        v,
        verduras.length,
      );
    }
    final postres = nivel.postres;
    final p = postres.indexOf(i);
    if (p >= 0) {
      return DisposicionCocina.centro(
        DisposicionCocina.postres,
        p,
        postres.length,
      );
    }
    return .5;
  }

  // ---------------------------------------------------------------------
  // Toques del jugador
  // ---------------------------------------------------------------------

  /// Agrega una acción a la cola del chef [chef]. Se ignora si la cola ya
  /// tiene [maxCola] acciones o la partida no está corriendo.
  static EstadoPartida encolar(EstadoPartida e, int chef, AccionCocina accion) {
    if (e.terminada || e.pausada || e.enCuentaRegresiva) return e;
    if (chef >= e.chefs.length) return e;
    final c = e.chefs[chef];
    if (c.cola.length >= maxCola) return e;
    return _conChef(e, chef, c.copyWith(cola: [...c.cola, accion]));
  }

  /// Tocar un plato: si ya es justo lo que pidió alguien, el chef lo entrega;
  /// si no, se selecciona (o se deselecciona) para entregarlo a mano.
  static EstadoPartida tocarPlato(EstadoPartida e, int chef, int plato) {
    final cliente = clienteParaPlato(e, plato);
    if (cliente != null) {
      return encolar(
        _seleccionar(e, null),
        chef,
        AccionCocina.entregar(plato: plato, clienteId: cliente),
      );
    }
    final actual = e.cocina.platoSeleccionado;
    return _seleccionar(e, actual == plato ? null : plato);
  }

  /// Tocar un cliente: le lleva el plato seleccionado o, si no hay, el
  /// primero que coincide con su pedido.
  static EstadoPartida tocarCliente(EstadoPartida e, int chef, int clienteId) {
    final plato = e.cocina.platoSeleccionado ?? platoParaCliente(e, clienteId);
    if (plato == null || e.cocina.platos[plato].vacio) return e;
    return encolar(
      _seleccionar(e, null),
      chef,
      AccionCocina.entregar(plato: plato, clienteId: clienteId),
    );
  }

  /// El cliente que espera justo lo que tiene [plato] (el de menos
  /// paciencia primero), o `null`.
  static int? clienteParaPlato(EstadoPartida e, int plato) {
    final p = e.cocina.platos[plato];
    if (!p.cerrado) return null;
    final candidatos = e.clientes.where((c) => c.pedido.loCumple(p)).toList()
      ..sort((a, b) => a.fraccionPaciencia.compareTo(b.fraccionPaciencia));
    return candidatos.isEmpty ? null : candidatos.first.id;
  }

  static int? platoParaCliente(EstadoPartida e, int clienteId) {
    final cliente = e.clientes.where((c) => c.id == clienteId).firstOrNull;
    if (cliente == null) return null;
    for (var i = 0; i < e.cocina.platos.length; i++) {
      if (cliente.pedido.loCumple(e.cocina.platos[i])) return i;
    }
    return null;
  }

  static EstadoPartida _seleccionar(EstadoPartida e, int? plato) =>
      e.copyWith(cocina: e.cocina.copyWith(platoSeleccionado: plato));

  // ---------------------------------------------------------------------
  // Tiempo
  // ---------------------------------------------------------------------

  /// Avanza la cocción y mueve a los chefs [dt] segundos.
  static EstadoPartida avanzar(EstadoPartida e, double dt) {
    var estado = _cocinar(e, dt);
    for (var i = 0; i < estado.chefs.length; i++) {
      estado = _moverChef(estado, i, dt);
    }
    return estado;
  }

  static EstadoPartida _cocinar(EstadoPartida e, double dt) {
    final m = e.modificadores;
    final k = e.cocina;
    List<Coccion?> avanza(List<Coccion?> lista, double velocidad) => [
      for (final c in lista) c?.copyWith(segundos: c.segundos + dt * velocidad),
    ];
    return e.copyWith(
      cocina: k.copyWith(
        plancha: avanza(k.plancha, m.velocidadPlancha),
        freidora: avanza(k.freidora, m.velocidadFreidora),
        bebidas: avanza(k.bebidas, m.velocidadBebidas),
      ),
    );
  }

  static EstadoPartida _moverChef(EstadoPartida e, int i, double dt) {
    final chef = e.chefs[i];
    if (chef.cola.isEmpty) return e;
    final accion = chef.cola.first;
    final destino = posicion(accion, e);
    final paso = velocidadChef * dt * (e.turboRestante > 0 ? 2 : 1);
    final distancia = destino - chef.x;
    if (distancia.abs() > paso) {
      return _conChef(e, i, chef.copyWith(x: chef.x + paso * distancia.sign));
    }
    final llego = _conChef(
      e,
      i,
      chef.copyWith(x: destino, cola: chef.cola.sublist(1)),
    );
    return aplicar(llego, accion);
  }

  static EstadoPartida _conChef(EstadoPartida e, int i, Chef chef) =>
      e.copyWith(
        chefs: [
          for (var j = 0; j < e.chefs.length; j++) j == i ? chef : e.chefs[j],
        ],
      );

  /// Cumple [accion] en el momento en que el chef llega a su lugar.
  static EstadoPartida aplicar(EstadoPartida e, AccionCocina accion) {
    final x = posicion(accion, e);
    return switch (accion) {
      AccionPlancha(:final lugar) => _tocarCoccion(
        e,
        _Area.plancha,
        lugar,
        Ingrediente.carne,
        x,
      ),
      AccionFreidora(:final lugar) =>
        lugar < e.nivel.freidora.length
            ? _tocarCoccion(
                e,
                _Area.freidora,
                lugar,
                e.nivel.freidora[lugar],
                x,
              )
            : e,
      AccionBebida(:final lugar) =>
        lugar < e.nivel.bebidas.length
            ? _tocarCoccion(e, _Area.bebidas, lugar, e.nivel.bebidas[lugar], x)
            : e,
      AccionIngrediente(:final ingrediente) => _ponerEnPlato(e, ingrediente, x),
      AccionBasura() => _tirarPlato(e, x),
      AccionEntregar(:final plato, :final clienteId) => _entregar(
        e,
        plato,
        clienteId,
      ),
    };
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

  static List<Coccion?> _cambiar(
    List<Coccion?> lista,
    int lugar,
    Coccion? valor,
  ) => [for (var i = 0; i < lista.length; i++) i == lugar ? valor : lista[i]];

  /// Lugar vacío: empieza a cocinar. Listo: va al plato. Quemado: a la
  /// basura (cuesta monedas). Crudo o cocinándose: no pasa nada.
  static EstadoPartida _tocarCoccion(
    EstadoPartida e,
    _Area area,
    int lugar,
    Ingrediente nuevo,
    double x,
  ) {
    final lista = _lista(e.cocina, area);
    if (lugar >= lista.length) return e;
    final actual = lista[lugar];
    if (actual == null) {
      final lleno = _cambiar(lista, lugar, Coccion(ingrediente: nuevo));
      return e.copyWith(cocina: _conLista(e.cocina, area, lleno));
    }
    switch (estado(actual)) {
      case EstadoCoccion.crudo:
      case EstadoCoccion.cocinando:
        return e;
      case EstadoCoccion.quemado:
        final vacio = _cambiar(lista, lugar, null);
        return ReglasPartida.conEvento(
          ReglasPartida.desperdiciar(
            e.copyWith(cocina: _conLista(e.cocina, area, vacio)),
          ),
          TipoEvento.quemado,
          x,
          valor: -ReglasPartida.costoDesperdicio,
        );
      case EstadoCoccion.listo:
      case EstadoCoccion.quemandose:
        final destino = platoDestino(e.cocina, actual.ingrediente);
        if (destino == null) {
          return ReglasPartida.conEvento(e, TipoEvento.sinPlato, x);
        }
        final vacio = _cambiar(lista, lugar, null);
        final cocina = _conLista(e.cocina, area, vacio);
        return e.copyWith(
          cocina: _agregarAlPlato(cocina, destino, actual.ingrediente),
        );
    }
  }

  // ---------------------------------------------------------------------
  // Platos
  // ---------------------------------------------------------------------

  /// A qué plato va [ingrediente]: el seleccionado si le sirve; si no, el
  /// primero que le sirva. `null` = a ninguno.
  static int? platoDestino(Cocina k, Ingrediente ingrediente) {
    bool sirve(Plato p) {
      if (ingrediente == Ingrediente.panAbajo) return p.capas.isEmpty;
      if (ingrediente == Ingrediente.panArriba) {
        return p.abierto && p.relleno.contains(Ingrediente.carne);
      }
      if (ingrediente.esRelleno) return p.abierto;
      if (ingrediente.esExtra) return p.extras.length < 3;
      return false;
    }

    final seleccionado = k.platoSeleccionado;
    if (seleccionado != null && sirve(k.platos[seleccionado])) {
      return seleccionado;
    }
    if (ingrediente.esExtra) {
      for (var i = 0; i < k.platos.length; i++) {
        if (!k.platos[i].vacio && sirve(k.platos[i])) return i;
      }
    }
    for (var i = 0; i < k.platos.length; i++) {
      if (sirve(k.platos[i])) return i;
    }
    return null;
  }

  static Cocina _agregarAlPlato(Cocina k, int i, Ingrediente ingrediente) {
    final plato = k.platos[i];
    final nuevo = ingrediente.esExtra
        ? plato.conExtra(ingrediente)
        : plato.encima(ingrediente);
    return k.copyWith(
      platos: [
        for (var j = 0; j < k.platos.length; j++) j == i ? nuevo : k.platos[j],
      ],
    );
  }

  static EstadoPartida _ponerEnPlato(
    EstadoPartida e,
    Ingrediente ingrediente,
    double x,
  ) {
    final destino = platoDestino(e.cocina, ingrediente);
    if (destino == null) {
      return ReglasPartida.conEvento(e, TipoEvento.sinPlato, x);
    }
    return e.copyWith(cocina: _agregarAlPlato(e.cocina, destino, ingrediente));
  }

  static EstadoPartida _tirarPlato(EstadoPartida e, double x) {
    final seleccionado = e.cocina.platoSeleccionado;
    if (seleccionado == null || e.cocina.platos[seleccionado].vacio) return e;
    final cocina = e.cocina.copyWith(
      platoSeleccionado: null,
      platos: [
        for (var j = 0; j < e.cocina.platos.length; j++)
          j == seleccionado ? const Plato() : e.cocina.platos[j],
      ],
    );
    return ReglasPartida.conEvento(
      ReglasPartida.desperdiciar(e.copyWith(cocina: cocina)),
      TipoEvento.basura,
      x,
      valor: -ReglasPartida.costoDesperdicio,
    );
  }

  static EstadoPartida _entregar(EstadoPartida e, int plato, int clienteId) {
    if (plato >= e.cocina.platos.length) return e;
    final p = e.cocina.platos[plato];
    if (p.vacio) return e;
    final despues = ReglasPartida.entregar(e, clienteId: clienteId, plato: p);
    if (despues.clientesAtendidos == e.clientesAtendidos) return despues;
    final k = despues.cocina;
    return despues.copyWith(
      cocina: k.copyWith(
        platoSeleccionado: k.platoSeleccionado == plato
            ? null
            : k.platoSeleccionado,
        platos: [
          for (var j = 0; j < k.platos.length; j++)
            j == plato ? const Plato() : k.platos[j],
        ],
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

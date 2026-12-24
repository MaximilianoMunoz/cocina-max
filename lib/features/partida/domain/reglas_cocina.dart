import 'cliente_en_fila.dart';
import 'cocina.dart';
import 'estado_partida.dart';
import 'ingrediente.dart';
import 'nivel.dart';
import 'pedido.dart';
import 'reglas_partida.dart';

enum _Area { plancha, freidora, bebidas }

enum _Espera { escurridor, charola }

/// Reglas de la cocina: cocción, platos de armado y lo que hace cada toque.
/// Todo pasa en el momento del toque: la carne cruda brinca a la plancha, la
/// dorada al plato y el plato listo al cliente.
abstract final class ReglasCocina {
  /// Segundos (a velocidad normal) para estar listo, empezar a quemarse y
  /// quemarse del todo. Más cortos desde el 2026-12-15 (la carne tardaba 5
  /// s: era tiempo muerto y el juego se sentía lento); lo que tarda en
  /// quemarse después de estar listo no cambió.
  static const _tiempos = {
    Ingrediente.carne: (listo: 3.5, quemandose: 7.5, quemado: 10.5),
    Ingrediente.salchicha: (listo: 3.0, quemandose: 7.0, quemado: 10.0),
    Ingrediente.tortilla: (listo: 2.0, quemandose: 5.5, quemado: 8.5),
    Ingrediente.papas: (listo: 3.0, quemandose: 7.0, quemado: 10.0),
    Ingrediente.aros: (listo: 3.0, quemandose: 7.0, quemado: 10.0),
  };

  /// Cuánto dura "¡En su punto!" desde que queda lista (segundos reales: ya
  /// lista, la cocción corre a velocidad normal aunque el equipo sea
  /// mejor). Sacarla ahí es solo premio: después sigue valiendo lo normal.
  static const ventanaEnSuPunto = 1.0;

  /// En la Hora de fiesta todo se cocina así de rápido y nada se quema.
  static const velocidadFiesta = 25.0;

  /// Segundos para llenar un vaso (las bebidas no se queman).
  static const segundosLlenado = 2.5;

  /// Segundos para que el trompo se vuelva a dorar después de cortarlo.
  static const segundosTrompo = 2.5;

  /// Qué tan dorado está el trompo (0 recién cortado, 1 listo para cortar).
  static double trompoListo(Cocina k) =>
      (k.trompo / segundosTrompo).clamp(0.0, 1.0);

  /// Lugares de la plancha que caben en la parrilla (los demás se ven con
  /// candado hasta comprar la mejora).
  static const lugaresParrilla = 4;

  /// Platos de armado (en la tabla van dos arriba y dos abajo).
  static const platos = 4;

  /// Lugares del escurridor (papas y aros) y de la charola de aguas.
  static const lugaresEscurridor = 2;
  static const lugaresCharola = 2;

  /// Lo más que se le puede apilar encima del pan a un plato.
  static const maxRelleno = 6;

  /// Las aguas arrancan llenando su vaso: se sirven solas.
  static Cocina cocinaInicial(Nivel nivel, Modificadores m) => Cocina(
    plancha: List.filled(m.lugaresPlancha.clamp(1, lugaresParrilla), null),
    freidora: List.filled(nivel.freidora.length, null),
    bebidas: [for (final b in nivel.bebidas) Coccion(ingrediente: b)],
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

  /// Está justo en su punto (lo de la plancha, el primer segundo después
  /// de quedar listo).
  static bool enSuPunto(Coccion c) {
    if (c.ingrediente.estacion != Estacion.plancha) return false;
    final listo = _tiempos[c.ingrediente]!.listo;
    return c.segundos >= listo && c.segundos < listo + ventanaEnSuPunto;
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
        e.nivel.menu.enPlancha,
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
      AccionEscurridor(:final lugar) => _tocarEspera(
        e,
        _Espera.escurridor,
        lugar,
      ),
      AccionCharola(:final lugar) => _tocarEspera(e, _Espera.charola, lugar),
      AccionPinata() => ReglasPartida.romperPinata(e),
    };
  }

  /// Los que esperan su platillo, en orden de llegada: el primero es el que
  /// lleva más tiempo esperando.
  static List<ClienteEnFila> _esperanPlato(EstadoPartida e) => [
    for (final c in e.clientes)
      if (!c.hamburguesaServida) c,
  ]..sort((a, b) => a.id.compareTo(b.id));

  /// De quién es cada plato (el id del cliente; `null` = de nadie, o
  /// vacío). En orden de llegada, cada quien se queda con el más avanzado
  /// que le sirva: la primera preparación es del que lleva más tiempo
  /// esperando, aunque a medias ya sea justo lo que pidió otro (pedido del
  /// usuario, 2026-12-23). Entre dos igual de avanzados, el que menos les
  /// sirva a los que llegaron después.
  static List<int?> _duenos(EstadoPartida e) {
    final platos = e.cocina.platos;
    final duenos = List<int?>.filled(platos.length, null);
    final fila = _esperanPlato(e);
    for (final (turno, cliente) in fila.indexed) {
      int? mejor;
      var puntos = -1;
      for (var i = 0; i < platos.length; i++) {
        final relleno = platos[i].relleno;
        if (platos[i].vacio || duenos[i] != null) continue;
        if (!cliente.pedido.admite(relleno)) continue;
        final aOtros = fila
            .skip(turno + 1)
            .where((c) => c.pedido.admite(relleno))
            .length;
        final p = relleno.length * 100 - aOtros;
        if (p > puntos) {
          mejor = i;
          puntos = p;
        }
      }
      if (mejor != null) duenos[mejor] = cliente.id;
    }
    return duenos;
  }

  /// El cliente al que se le entrega [plato] al tocarlo: su dueño, si ya
  /// tiene todo lo que pidió. Uno repetido (el cliente ya tiene otro igual
  /// listo) no es de nadie y también se le puede dar. Si no, `null`.
  static int? clienteParaPlato(EstadoPartida e, int plato) {
    if (plato >= e.cocina.platos.length) return null;
    final dueno = _duenos(e)[plato];
    for (final c in _esperanPlato(e)) {
      if (dueno != null && c.id != dueno) continue;
      if (c.pedido.loCumple(e.cocina.platos[plato])) return c.id;
    }
    return null;
  }

  /// El cliente que todavía espera [extra] (el que lleva más tiempo
  /// esperando primero).
  static int? clienteParaExtra(EstadoPartida e, Ingrediente extra) =>
      _primeroEnLlegar(e, (c) => c.extrasPendientes.contains(extra));

  /// Los clientes van llegando con id creciente: el de id menor es el que
  /// lleva más tiempo esperando (pedido del usuario, 2026-12-08).
  static int? _primeroEnLlegar(
    EstadoPartida e,
    bool Function(ClienteEnFila cliente) filtro,
  ) {
    int? primero;
    for (final c in e.clientes) {
      if (filtro(c) && (primero == null || c.id < primero)) primero = c.id;
    }
    return primero;
  }

  /// Dónde está parado el cliente [id] (para volar hacia él).
  static Ubicacion _cliente(EstadoPartida e, int id) => Ubicacion.cliente(
    e.clientes.where((c) => c.id == id).firstOrNull?.lugar ?? 0,
  );

  /// A qué plato va [ingrediente] (carne, queso, verdura o salsa):
  ///
  /// 1. Al plato que el jugador tocó, si tocó uno (y no está ya listo para
  ///    entregarse, ni es algo que su dueño no pidió: tocar un plato a
  ///    medias creyendo que ya estaba no debe echarlo a perder).
  /// 2. Al del cliente que lleva más tiempo esperando de los que todavía lo
  ///    necesitan; si ese cliente no tiene plato, empieza uno vacío. Lo que
  ///    solo pidió otro nunca se le pone al del primero.
  /// 3. Si nadie lo necesita, a un plato que no sea de nadie, para que no se
  ///    pierda y se pueda seguir armando: la carne al que todavía no tiene
  ///    carne y lo demás al que ya la tiene. Lo de la plancha, que se puede
  ///    quemar, si no hay de otra va al del que llegó al último.
  ///
  /// `null` = no hay dónde ponerlo.
  static int? platoPara(EstadoPartida e, Ingrediente ingrediente) {
    final platos = e.cocina.platos;
    bool cabe(int i) => platos[i].relleno.length < maxRelleno;
    bool listo(int i) => clienteParaPlato(e, i) != null;

    final duenos = _duenos(e);
    final fila = _esperanPlato(e);
    bool leSirve(int i) {
      final dueno = fila.where((c) => c.id == duenos[i]).firstOrNull;
      return dueno == null ||
          dueno.pedido.admite([...platos[i].relleno, ingrediente]);
    }

    final elegido = e.cocina.platoSeleccionado;
    if (elegido != null &&
        elegido < platos.length &&
        cabe(elegido) &&
        !listo(elegido) &&
        leSirve(elegido)) {
      return elegido;
    }

    final vacio = platos.indexWhere((p) => p.vacio);
    for (final cliente in fila) {
      final suyo = duenos.indexOf(cliente.id);
      final plato = suyo >= 0 ? suyo : vacio;
      if (plato < 0 || !cabe(plato)) continue;
      if (cliente.pedido.admite([...platos[plato].relleno, ingrediente])) {
        return plato;
      }
    }

    final base = e.nivel.menu.enPlancha;
    int? mejor;
    var puntos = -1;
    for (var i = 0; i < platos.length; i++) {
      final plato = platos[i];
      if (!cabe(i) || listo(i)) continue;
      final dueno = duenos[i];
      if (dueno != null && ingrediente != base) continue;
      final conCarne = plato.relleno.contains(base);
      final p = dueno != null
          ? fila.indexWhere((c) => c.id == dueno)
          : 100 +
                plato.relleno.length +
                (ingrediente == base
                    ? (conCarne ? 0 : (plato.vacio ? 100 : 200))
                    : (conCarne ? 200 : (plato.vacio ? 0 : 100)));
      if (p > puntos) {
        mejor = i;
        puntos = p;
      }
    }
    return mejor;
  }

  static EstadoPartida _tocarIngrediente(EstadoPartida e, Ingrediente i) {
    if (!e.nivel.ingredientes.contains(i)) return e;
    final fuente = Ubicacion.fuente(i);
    if (i == e.nivel.menu.enPlancha) {
      final libre = e.cocina.plancha.indexOf(null);
      if (libre < 0) {
        return ReglasPartida.conEvento(e, TipoEvento.planchaLlena, fuente);
      }
      final puesta = _tocarCoccion(e, _Area.plancha, libre, i);
      return ReglasPartida.conMovimiento(
        puesta,
        fuente,
        Ubicacion.plancha(libre),
        cosa: i,
        punto: 0,
      );
    }
    if (i == Ingrediente.carnePastor) return _cortarTrompo(e, fuente);
    if (!i.esRelleno) return e;
    final destino = platoPara(e, i);
    if (destino == null) {
      return ReglasPartida.conEvento(e, TipoEvento.sinPlato, fuente);
    }
    return ReglasPartida.conMovimiento(
      e.copyWith(cocina: _agregarAlPlato(e.cocina, destino, i)),
      fuente,
      Ubicacion.plato(destino),
      cosa: i,
    );
  }

  /// Tacos: el trompo dorado sirve carne al plato que la necesite y
  /// vuelve a empezar a dorarse; si todavía no se dora, avisa.
  static EstadoPartida _cortarTrompo(EstadoPartida e, Ubicacion trompo) {
    if (trompoListo(e.cocina) < 1) {
      return ReglasPartida.conEvento(e, TipoEvento.trompoCrudo, trompo);
    }
    final destino = platoPara(e, Ingrediente.carnePastor);
    if (destino == null) {
      return ReglasPartida.conEvento(e, TipoEvento.sinPlato, trompo);
    }
    return ReglasPartida.conMovimiento(
      e.copyWith(
        cocina: _agregarAlPlato(
          e.cocina,
          destino,
          Ingrediente.carnePastor,
        ).copyWith(trompo: 0),
      ),
      trompo,
      Ubicacion.plato(destino),
      cosa: Ingrediente.carnePastor,
    );
  }

  static EstadoPartida _tocarPlato(EstadoPartida e, int plato) {
    if (plato >= e.cocina.platos.length) return e;
    final cliente = clienteParaPlato(e, plato);
    if (cliente != null) return _entregarPlato(e, plato, cliente);
    // Si todavía no se puede entregar, se selecciona: lo siguiente que se
    // toque va a ese plato (y la basura lo tira). Otro toque lo suelta.
    final suelta = e.cocina.platoSeleccionado == plato;
    final elegido = e.copyWith(
      cocina: e.cocina.copyWith(platoSeleccionado: suelta ? null : plato),
    );
    // Ya es justo lo que pidió alguien que llegó después, pero es del que
    // lleva más tiempo esperando: se avisa qué le falta para dárselo.
    final tiene = e.cocina.platos[plato];
    final fila = _esperanPlato(e);
    final id = _duenos(e)[plato];
    final dueno = fila.where((c) => c.id == id).firstOrNull;
    if (suelta || dueno == null || !fila.any((c) => c.pedido.loCumple(tiene))) {
      return elegido;
    }
    return ReglasPartida.conEvento(
      elegido,
      TipoEvento.leFalta,
      Ubicacion.plato(plato),
      cosa: Pedido.faltan(dueno.pedido.relleno, tiene.relleno).first,
    );
  }

  static EstadoPartida _tocarCliente(EstadoPartida e, int clienteId) {
    final cliente = e.clientes.where((c) => c.id == clienteId).firstOrNull;
    if (cliente == null || cliente.hamburguesaServida) return e;
    // Primero el suyo. Si no, cualquiera que sea justo lo que pidió: tocar a
    // un cliente es decidir a quién se le da.
    final platos = e.cocina.platos;
    final suyo = _duenos(e).indexOf(clienteId);
    final plato = suyo >= 0 && cliente.pedido.loCumple(platos[suyo])
        ? suyo
        : platos.indexWhere(cliente.pedido.loCumple);
    return plato < 0 ? e : _entregarPlato(e, plato, clienteId);
  }

  static EstadoPartida _entregarPlato(EstadoPartida e, int plato, int id) {
    final k = e.cocina;
    final hamburguesa = _pila(e, k.platos[plato], cerrada: true);
    final hacia = _cliente(e, id);
    final sinPlato = e.copyWith(
      cocina: k.copyWith(
        platoSeleccionado: k.platoSeleccionado == plato
            ? null
            : k.platoSeleccionado,
        platos: _cambiarPlato(k.platos, plato, const Plato()),
      ),
    );
    return ReglasPartida.conMovimiento(
      ReglasPartida.servirHamburguesa(
        sinPlato,
        id,
        enSuPunto: k.platos[plato].enSuPunto,
      ),
      Ubicacion.plato(plato),
      hacia,
      pila: hamburguesa,
    );
  }

  /// Lo que va en un plato para hacerlo volar: la hamburguesa con sus
  /// panes, o el hot dog o los tacos tal cual.
  static List<Ingrediente> _pila(
    EstadoPartida e,
    Plato plato, {
    bool cerrada = false,
  }) => e.nivel.menu == Menu.hamburguesas
      ? plato.capas(cerrada: cerrada)
      : plato.relleno;

  static EstadoPartida _tirarPlato(EstadoPartida e) {
    final seleccionado = e.cocina.platoSeleccionado;
    const basura = Ubicacion.basura();
    if (seleccionado == null || e.cocina.platos[seleccionado].vacio) {
      return ReglasPartida.conEvento(e, TipoEvento.eligePlato, basura);
    }
    final tirado = _pila(e, e.cocina.platos[seleccionado]);
    final cocina = e.cocina.copyWith(
      platoSeleccionado: null,
      platos: _cambiarPlato(e.cocina.platos, seleccionado, const Plato()),
    );
    final estado = ReglasPartida.conEvento(
      ReglasPartida.desperdiciar(e.copyWith(cocina: cocina)),
      TipoEvento.basura,
      basura,
      valor: -ReglasPartida.costoDesperdicio,
    );
    return ReglasPartida.conMovimiento(
      estado,
      Ubicacion.plato(seleccionado),
      basura,
      pila: tirado,
    );
  }

  static List<Ingrediente> _espera(Cocina k, _Espera donde) => switch (donde) {
    _Espera.escurridor => k.escurridor,
    _Espera.charola => k.charola,
  };

  static Cocina _conEspera(Cocina k, _Espera donde, List<Ingrediente> l) =>
      switch (donde) {
        _Espera.escurridor => k.copyWith(escurridor: l),
        _Espera.charola => k.copyWith(charola: l),
      };

  static Ubicacion _ubicacionEspera(_Espera donde, int lugar) =>
      switch (donde) {
        _Espera.escurridor => Ubicacion.escurridor(lugar),
        _Espera.charola => Ubicacion.charola(lugar),
      };

  /// Lo que está en [lugar] del escurridor o de la charola, al cliente que
  /// lo pidió (si nadie, se queda ahí).
  static EstadoPartida _tocarEspera(EstadoPartida e, _Espera donde, int lugar) {
    final lista = _espera(e.cocina, donde);
    if (lugar >= lista.length) return e;
    final sinEso = _conEspera(e.cocina, donde, [
      for (var j = 0; j < lista.length; j++)
        if (j != lugar) lista[j],
    ]);
    return _servirExtra(
      e,
      lista[lugar],
      _ubicacionEspera(donde, lugar),
      sinEso,
    );
  }

  /// Le da [extra] al cliente que lo espera y lo hace volar desde
  /// [desde]. [cocina] es como queda la cocina si sí se entrega (sin el
  /// vaso o la canastilla).
  static EstadoPartida _servirExtra(
    EstadoPartida e,
    Ingrediente extra,
    Ubicacion desde,
    Cocina cocina,
  ) {
    final cliente = clienteParaExtra(e, extra);
    if (cliente == null) {
      return ReglasPartida.conEvento(e, TipoEvento.nadieLoPidio, desde);
    }
    final hacia = _cliente(e, cliente);
    return ReglasPartida.conMovimiento(
      ReglasPartida.servirExtra(e.copyWith(cocina: cocina), cliente, extra),
      desde,
      hacia,
      cosa: extra,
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

  static Ubicacion _ubicacion(_Area area, int lugar) => switch (area) {
    _Area.plancha => Ubicacion.plancha(lugar),
    _Area.freidora => Ubicacion.freidora(lugar),
    _Area.bebidas => Ubicacion.bebida(lugar),
  };

  static List<Coccion?> _cambiar(
    List<Coccion?> lista,
    int lugar,
    Coccion? valor,
  ) => [for (var i = 0; i < lista.length; i++) i == lugar ? valor : lista[i]];

  /// Lugar vacío: empieza a cocinar. Listo: la carne va a un plato; lo
  /// demás, al cliente que lo pidió o, si nadie, a esperar (las papas y los
  /// aros al escurridor, los vasos a la charola). Quemado: a la basura
  /// (cuesta monedas). Crudo o cocinándose: no pasa nada.
  static EstadoPartida _tocarCoccion(
    EstadoPartida e,
    _Area area,
    int lugar,
    Ingrediente nuevo,
  ) {
    final lista = _lista(e.cocina, area);
    if (lugar >= lista.length) return e;
    final actual = lista[lugar];
    final aqui = _ubicacion(area, lugar);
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
        final tirado = ReglasPartida.conEvento(
          ReglasPartida.desperdiciar(e.copyWith(cocina: sinEso)),
          TipoEvento.quemado,
          aqui,
          valor: -ReglasPartida.costoDesperdicio,
        );
        return ReglasPartida.conMovimiento(
          tirado,
          aqui,
          const Ubicacion.basura(),
          cosa: actual.ingrediente,
          punto: 2,
        );
      case EstadoCoccion.listo:
      case EstadoCoccion.quemandose:
        if (area != _Area.plancha) {
          final extra = actual.ingrediente;
          if (clienteParaExtra(e, extra) != null) {
            return _servirExtra(e, extra, aqui, sinEso);
          }
          final donde = area == _Area.freidora
              ? _Espera.escurridor
              : _Espera.charola;
          final espera = _espera(e.cocina, donde);
          final cupo = donde == _Espera.escurridor
              ? lugaresEscurridor
              : lugaresCharola;
          if (espera.length >= cupo) {
            return ReglasPartida.conEvento(
              e,
              donde == _Espera.escurridor
                  ? TipoEvento.escurridorLleno
                  : TipoEvento.charolaLlena,
              aqui,
            );
          }
          return ReglasPartida.conMovimiento(
            e.copyWith(cocina: _conEspera(sinEso, donde, [...espera, extra])),
            aqui,
            _ubicacionEspera(donde, espera.length),
            cosa: extra,
          );
        }
        final cocido = actual.ingrediente;
        final destino = platoPara(e, cocido);
        if (destino == null) {
          return ReglasPartida.conEvento(e, TipoEvento.sinPlato, aqui);
        }
        final justo = enSuPunto(actual);
        final servido = e.copyWith(
          cocina: _agregarAlPlato(sinEso, destino, cocido, enSuPunto: justo),
        );
        return ReglasPartida.conMovimiento(
          justo ? ReglasPartida.premiarEnSuPunto(servido, aqui) : servido,
          aqui,
          Ubicacion.plato(destino),
          cosa: cocido,
          punto: punto(actual),
        );
    }
  }

  // ---------------------------------------------------------------------
  // Platos
  // ---------------------------------------------------------------------

  static List<Plato> _cambiarPlato(List<Plato> platos, int i, Plato plato) => [
    for (var j = 0; j < platos.length; j++) j == i ? plato : platos[j],
  ];

  static Cocina _agregarAlPlato(
    Cocina k,
    int i,
    Ingrediente ingrediente, {
    bool enSuPunto = false,
  }) => k.copyWith(
    platos: _cambiarPlato(
      k.platos,
      i,
      k.platos[i].con(ingrediente, enSuPunto: enSuPunto),
    ),
  );

  // ---------------------------------------------------------------------
  // Tiempo
  // ---------------------------------------------------------------------

  /// Avanza [c]: rápido hasta quedar listo (según el equipo y el "Fuego
  /// rápido") y de ahí en adelante a tiempo normal, para que un equipo
  /// mejor no queme más rápido. En la fiesta, listo se queda listo.
  static Coccion _avanzarCoccion(
    Coccion c,
    double dt,
    double velocidad, {
    required bool fiesta,
  }) {
    if (c.ingrediente.estacion == Estacion.bebidas) {
      return c.copyWith(segundos: c.segundos + dt * velocidad);
    }
    final listo = _tiempos[c.ingrediente]!.listo;
    if (c.segundos >= listo) {
      return fiesta ? c : c.copyWith(segundos: c.segundos + dt);
    }
    final s = c.segundos + dt * velocidad;
    if (s <= listo) return c.copyWith(segundos: s);
    // Lo que sobra del paso después de quedar listo ya corre normal.
    return c.copyWith(
      segundos: fiesta ? listo : listo + (s - listo) / velocidad,
    );
  }

  /// Al romper la piñata, lo que ya estaba dorado queda en su punto (se
  /// salva hasta lo que se estaba quemando).
  static Cocina alEmpezarFiesta(Cocina k) => k.copyWith(
    plancha: [
      for (final c in k.plancha)
        if (c != null &&
            (estado(c) == EstadoCoccion.listo ||
                estado(c) == EstadoCoccion.quemandose))
          c.copyWith(segundos: _segundosListo(c.ingrediente))
        else
          c,
    ],
  );

  /// Avanza la cocción [dt] segundos (al doble con "Fuego rápido", casi al
  /// instante en la Hora de fiesta).
  static EstadoPartida avanzar(EstadoPartida e, double dt) {
    final m = e.modificadores;
    final k = e.cocina;
    final fiesta = e.enFiesta;
    final fuego = fiesta
        ? velocidadFiesta
        : e.fuegoRapidoRestante > 0
        ? 2.0
        : 1.0;
    List<Coccion?> avanza(List<Coccion?> lista, double velocidad) => [
      for (final c in lista)
        c == null
            ? null
            : _avanzarCoccion(c, dt, velocidad * fuego, fiesta: fiesta),
    ];
    final plancha = avanza(k.plancha, m.velocidadPlancha);
    final freidora = avanza(k.freidora, m.velocidadFreidora);
    // Lo que se acaba de quemar en este paso (para el reto "sin quemar").
    var quemados = 0;
    for (final (antes, ahora) in [
      (k.plancha, plancha),
      (k.freidora, freidora),
    ]) {
      for (var i = 0; i < ahora.length; i++) {
        final a = antes[i];
        final b = ahora[i];
        if (a != null &&
            b != null &&
            estado(a) != EstadoCoccion.quemado &&
            estado(b) == EstadoCoccion.quemado) {
          quemados++;
        }
      }
    }
    return _acomodarListos(
      e.copyWith(
        quemados: e.quemados + quemados,
        cocina: k.copyWith(
          plancha: plancha,
          freidora: freidora,
          bebidas: avanza(k.bebidas, m.velocidadBebidas),
          trompo: k.trompo + dt * m.velocidadPlancha * fuego,
        ),
      ),
    );
  }

  /// Lo que se hace solo: las papas y los aros listos se van al
  /// escurridor (si hay lugar; si no, siguen en el aceite y se pueden
  /// quemar), los vasos llenos a la charola, y cada vitrolero empieza otro
  /// vaso en cuanto el suyo se va.
  static EstadoPartida _acomodarListos(EstadoPartida e) {
    var r = e;
    final k0 = r.cocina;
    for (var i = 0; i < k0.freidora.length; i++) {
      final k = r.cocina;
      final c = k.freidora[i];
      if (c == null || k.escurridor.length >= lugaresEscurridor) continue;
      final s = estado(c);
      if (s != EstadoCoccion.listo && s != EstadoCoccion.quemandose) continue;
      r = ReglasPartida.conMovimiento(
        r.copyWith(
          cocina: k.copyWith(
            freidora: _cambiar(k.freidora, i, null),
            escurridor: [...k.escurridor, c.ingrediente],
          ),
        ),
        Ubicacion.freidora(i),
        Ubicacion.escurridor(k.escurridor.length),
        cosa: c.ingrediente,
        punto: punto(c),
      );
    }
    // Vasos llenos a la charola: primero el agua que menos hay en ella.
    final llenos = [
      for (var i = 0; i < r.cocina.bebidas.length; i++)
        if (r.cocina.bebidas[i] case final c?
            when estado(c) == EstadoCoccion.listo)
          i,
    ];
    int enCharola(int i) => r.cocina.charola
        .where((x) => x == r.cocina.bebidas[i]!.ingrediente)
        .length;
    llenos.sort((a, b) => enCharola(a).compareTo(enCharola(b)));
    for (final i in llenos) {
      final k = r.cocina;
      if (k.charola.length >= lugaresCharola) break;
      final vaso = k.bebidas[i]!.ingrediente;
      r = ReglasPartida.conMovimiento(
        r.copyWith(
          cocina: k.copyWith(
            bebidas: _cambiar(k.bebidas, i, Coccion(ingrediente: vaso)),
            charola: [...k.charola, vaso],
          ),
        ),
        Ubicacion.bebida(i),
        Ubicacion.charola(k.charola.length),
        cosa: vaso,
      );
    }
    // Vitrolero sin vaso (se sirvió directo): empieza otro.
    final k = r.cocina;
    if (k.bebidas.any((c) => c == null)) {
      r = r.copyWith(
        cocina: k.copyWith(
          bebidas: [
            for (var i = 0; i < k.bebidas.length; i++)
              k.bebidas[i] ??
                  (i < r.nivel.bebidas.length
                      ? Coccion(ingrediente: r.nivel.bebidas[i])
                      : null),
          ],
        ),
      );
    }
    return r;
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
        trompo: k.trompo < segundosTrompo ? segundosTrompo : k.trompo,
      ),
    );
  }
}

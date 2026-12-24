import 'dart:math';

import 'cliente_en_fila.dart';
import 'cocina.dart';
import 'estado_partida.dart';
import 'generador_clientes.dart';
import 'ingrediente.dart';
import 'nivel.dart';
import 'reglas_cocina.dart';
import 'resultado_partida.dart';

/// Lo que paga un cliente al recibir su pedido.
typedef Cobro = ({int precio, int propina, int bonoCombo});

/// Reglas del juego como funciones puras sobre [EstadoPartida]. La capa
/// application solo las llama; aquí no hay tiempo real ni Flutter. La cocina
/// (estaciones, platos y toques) vive en `ReglasCocina`.
abstract final class ReglasPartida {
  static const maxStrikes = 3;

  /// Entregas separadas por menos de esto suben el combo.
  static const ventanaComboSegundos = 5.0;

  /// El combo deja de crecer en x3.
  static const comboMaximo = 3;

  /// Lo quemado o tirado va a la basura y cuesta monedas.
  static const costoDesperdicio = 5;

  /// Cuánto dura cada power-up con efecto en el tiempo (segundos).
  static const duracionCongelar = 10.0;
  static const duracionPropinaDoble = 20.0;
  static const duracionFuegoRapido = 15.0;

  /// Propina extra por sacar algo de la plancha en su punto.
  static const propinaEnSuPunto = 5;

  /// La piñata: cada plato entregado prende un pico (dos si llevaba algo en
  /// su punto); con los siete se le puede pegar cuando uno quiera y empieza
  /// la Hora de fiesta (todo al instante, monedas al doble, nadie pierde la
  /// paciencia y la fila se llena más rápido).
  static const picosPinata = 7;
  static const picosEnSuPunto = 2;
  static const duracionFiesta = 6.0;
  static const factorFiesta = 2;
  static const respiroEnFiesta = .5;

  static const _vidaEvento = 1.2;

  /// El segundo cliente llega poco después del primero para que la partida
  /// arranque con trabajo; de ahí en adelante, al ritmo del nivel (antes
  /// llegaban 3 casi juntos y agobiaban, pedido del usuario 2026-12-08).
  static const clientesDeArranque = 2;
  static const segundosDeArranque = 3.0;

  /// La llegada se adapta a qué tan rápido atiendes (2026-12-15: con un
  /// ritmo fijo, o se juntaban los 4 o el truck se quedaba casi vacío):
  /// con menos de [filaMinima] en la fila, el siguiente llega este rato
  /// después de que alguien se va (o de que llegó el anterior); con la
  /// fila llena, entra justo este rato después de que se libere un lugar.
  /// Con la fila en su mínimo o más, llegan al ritmo del nivel.
  static const respiroTrasSalida = 2.0;

  /// En un nivel por clientes, lo que tarda en cerrar después de que se va
  /// el último: da tiempo de ver cómo se va y cómo caen sus monedas.
  static const segundosDeCierre = 1.4;

  /// Cuántos clientes procura haber en la fila: crece conforme atiendes
  /// (1 al empezar, luego 2, hasta uno menos que los lugares), así el
  /// arranque es tranquilo y luego siempre hay a quién atender.
  static int filaMinima(EstadoPartida e) => e.enFiesta
      ? e.nivel.lugares
      : min(e.nivel.lugares - 1, 1 + e.clientesAtendidos);

  static double _respiro(EstadoPartida e) =>
      e.enFiesta ? respiroEnFiesta : respiroTrasSalida;

  /// Cuándo llega el siguiente después de que se fueron clientes y quedaron
  /// [quedan] en la fila.
  static double _trasSalida(EstadoPartida e, int quedan) {
    // Ya no viene nadie más: es lo que falta para cerrar.
    if (e.llegaronTodos) return segundosDeCierre;
    // Estaba esperando en la esquina a que hubiera lugar.
    if (e.siguienteClienteEn <= 0) return _respiro(e);
    if (quedan < filaMinima(e)) {
      return min(e.siguienteClienteEn, _respiro(e));
    }
    return e.siguienteClienteEn;
  }

  /// Lo que se le repone de paciencia (fracción de la total) a un cliente
  /// que pidió varias cosas cada vez que recibe una que no es la última:
  /// da tiempo de preparar lo demás (pedido del usuario, 2026-12-15).
  static const alivioPorEntrega = .15;

  static EstadoPartida inicial(
    Nivel nivel, {
    required int semilla,
    Modificadores modificadores = const Modificadores(),
    Map<PowerUp, int> powerUps = const {},
    bool conCuentaRegresiva = true,
  }) => EstadoPartida(
    nivel: nivel,
    semilla: semilla,
    segundosRestantes: nivel.duracionSegundos.toDouble(),
    cocina: ReglasCocina.cocinaInicial(nivel, modificadores),
    modificadores: modificadores,
    powerUps: powerUps,
    segundosCuenta: conCuentaRegresiva ? 3 : 0,
    siguienteClienteEn: .5,
  );

  static int estrellasPara(int monedas, List<int> metas) =>
      metas.where((meta) => monedas >= meta).length;

  /// Cómo va el reto del nivel (`null` si no trae): cuánto lleva, si ya se
  /// cumplió y si ya no se puede cumplir.
  static ({int va, int meta, bool cumplido, bool perdido})? avanceReto(
    EstadoPartida e,
  ) {
    final reto = e.nivel.reto;
    if (reto == null) return null;
    return switch (reto.tipo) {
      TipoReto.sinQuemar => (
        va: e.quemados,
        meta: 0,
        cumplido: e.terminada && e.quemados == 0,
        perdido: e.quemados > 0,
      ),
      TipoReto.sinPerder => (
        va: e.strikes,
        meta: 0,
        cumplido: e.terminada && e.strikes == 0,
        perdido: e.strikes > 0,
      ),
      TipoReto.combo => (
        va: min(e.comboMaximo, reto.meta),
        meta: reto.meta,
        cumplido: e.comboMaximo >= reto.meta,
        perdido: e.terminada && e.comboMaximo < reto.meta,
      ),
      TipoReto.clientes => (
        va: min(e.clientesAtendidos, reto.meta),
        meta: reto.meta,
        cumplido: e.clientesAtendidos >= reto.meta,
        perdido: e.terminada && e.clientesAtendidos < reto.meta,
      ),
    };
  }

  /// Al terminar: se ganó el nivel y se cumplió su reto.
  static bool retoCumplido(EstadoPartida e) =>
      e.resultado is PartidaGanada && (avanceReto(e)?.cumplido ?? false);

  /// Pasan [dt] segundos: cuenta regresiva, paciencia (se van los que la
  /// agotan), cocción, llegada de clientes y el final (se acaba el tiempo o,
  /// en un nivel por clientes, se va el último).
  static EstadoPartida avanzar(EstadoPartida e, double dt) {
    if (e.terminada || e.pausada || dt <= 0) return e;
    var estado = _envejecerEventos(e, dt);
    if (estado.segundosCuenta > 0) {
      if (dt <= estado.segundosCuenta) {
        return estado.copyWith(segundosCuenta: estado.segundosCuenta - dt);
      }
      // Lo que sobra después del "¡A cocinar!" ya cuenta como juego.
      final sobra = dt - estado.segundosCuenta;
      return avanzar(estado.copyWith(segundosCuenta: 0), sobra);
    }

    estado = estado.copyWith(
      congelarRestante: max(0, estado.congelarRestante - dt),
      propinaDobleRestante: max(0, estado.propinaDobleRestante - dt),
      fuegoRapidoRestante: max(0, estado.fuegoRapidoRestante - dt),
      fiestaRestante: max(0, estado.fiestaRestante - dt),
      segundosDesdeUltimaEntrega: estado.segundosDesdeUltimaEntrega + dt,
    );
    if (e.congelarRestante <= 0 && !e.enFiesta) {
      estado = _bajarPaciencia(estado, dt);
    }
    estado = ReglasCocina.avanzar(estado, dt);

    if (!estado.nivel.porClientes) {
      estado = estado.copyWith(
        segundosRestantes: max(0, estado.segundosRestantes - dt),
      );
    }
    if (estado.strikes >= maxStrikes) {
      return estado.copyWith(
        resultado: const ResultadoPartida.derrota(
          motivo: MotivoDerrota.clientesEnojados,
        ),
      );
    }
    if (estado.segundosRestantes <= 0) return _terminar(estado);
    return _llegarClientes(estado, dt);
  }

  static EstadoPartida pausar(EstadoPartida e, {required bool pausada}) =>
      e.terminada ? e : e.copyWith(pausada: pausada);

  /// El cliente [clienteId] recibe su hamburguesa (la cocina ya revisó que
  /// es la que pidió). Si con eso tiene todo, paga y se va. El plato prende
  /// picos de la piñata (más si llevaba algo [enSuPunto]).
  static EstadoPartida servirHamburguesa(
    EstadoPartida e,
    int clienteId, {
    bool enSuPunto = false,
  }) {
    final cliente = e.clientes.where((c) => c.id == clienteId).firstOrNull;
    final servido = _servir(
      e,
      clienteId,
      (c) => c.copyWith(hamburguesaServida: true),
    );
    if (cliente == null || e.terminada) return servido;
    return _prenderPicos(
      servido,
      enSuPunto ? picosEnSuPunto : 1,
      Ubicacion.cliente(cliente.lugar),
    );
  }

  /// En la fiesta y con la piñata llena no se prenden más.
  static EstadoPartida _prenderPicos(
    EstadoPartida e,
    int cuantos,
    Ubicacion desde,
  ) {
    final nuevos = min(cuantos, picosPinata - e.picos);
    if (e.enFiesta || nuevos <= 0) return e;
    const pinata = Ubicacion.pinata();
    final prendidos = conEvento(
      e.copyWith(picos: e.picos + nuevos),
      TipoEvento.picos,
      desde,
      hacia: pinata,
      valor: nuevos,
    );
    return prendidos.picos < picosPinata
        ? prendidos
        : conEvento(prendidos, TipoEvento.pinataLlena, pinata);
  }

  /// Pegarle a la piñata: solo si está llena. Lo dorado queda en su punto y
  /// el siguiente cliente se apura.
  static EstadoPartida romperPinata(EstadoPartida e) {
    if (e.terminada || e.enFiesta || e.picos < picosPinata) return e;
    return conEvento(
      e.copyWith(
        picos: 0,
        fiestaRestante: duracionFiesta,
        cocina: ReglasCocina.alEmpezarFiesta(e.cocina),
        siguienteClienteEn: min(e.siguienteClienteEn, respiroEnFiesta),
      ),
      TipoEvento.fiesta,
      const Ubicacion.pinata(),
    );
  }

  /// Algo salió de la plancha justo a tiempo: propina extra en el momento.
  static EstadoPartida premiarEnSuPunto(EstadoPartida e, Ubicacion donde) {
    final propina = propinaEnSuPunto * (e.enFiesta ? factorFiesta : 1);
    return conEvento(
      _ganar(
        e.copyWith(enSuPunto: e.enSuPunto + 1, propinas: e.propinas + propina),
        propina,
      ),
      TipoEvento.enSuPunto,
      donde,
      valor: propina,
    );
  }

  /// Suma [monedas] y avisa de cada estrella que se cruza.
  static EstadoPartida _ganar(EstadoPartida e, int monedas) {
    var estado = e.copyWith(monedas: e.monedas + monedas);
    final antes = estrellasPara(e.monedas, e.nivel.metas);
    final ahora = estrellasPara(estado.monedas, e.nivel.metas);
    for (var k = antes + 1; k <= ahora; k++) {
      estado = conEvento(
        estado,
        TipoEvento.estrella,
        const Ubicacion.cocina(),
        valor: k,
      );
    }
    return estado;
  }

  /// El cliente [clienteId] recibe [extra] (papas, aros o bebida).
  static EstadoPartida servirExtra(
    EstadoPartida e,
    int clienteId,
    Ingrediente extra,
  ) => _servir(
    e,
    clienteId,
    (c) => c.copyWith(extrasServidos: [...c.extrasServidos, extra]),
  );

  static EstadoPartida _servir(
    EstadoPartida e,
    int clienteId,
    ClienteEnFila Function(ClienteEnFila) recibir,
  ) {
    if (e.terminada) return e;
    final antes = e.clientes.where((c) => c.id == clienteId).firstOrNull;
    if (antes == null) return e;
    final cliente = recibir(antes);
    if (!cliente.completo) {
      final aliviado = cliente.copyWith(
        pacienciaRestante: min(
          cliente.pacienciaTotal,
          cliente.pacienciaRestante + cliente.pacienciaTotal * alivioPorEntrega,
        ),
      );
      return e.copyWith(
        clientes: [
          for (final c in e.clientes) c.id == clienteId ? aliviado : c,
        ],
      );
    }
    return _cobrar(e, cliente);
  }

  /// El cliente ya tiene todo: paga (con propina y combo) y libera su lugar.
  static EstadoPartida _cobrar(EstadoPartida e, ClienteEnFila cliente) {
    final donde = Ubicacion.cliente(cliente.lugar);
    final combo = e.segundosDesdeUltimaEntrega <= ventanaComboSegundos
        ? e.combo + 1
        : 1;
    final pago = cobro(
      cliente,
      combo: combo,
      propinaDoble: e.propinaDobleRestante > 0,
      factorPropina: e.modificadores.propina,
      fiesta: e.enFiesta,
    );
    var estado = e.copyWith(
      propinas: e.propinas + pago.propina,
      combo: combo,
      comboMaximo: max(e.comboMaximo, combo),
      segundosDesdeUltimaEntrega: 0,
      clientesAtendidos: e.clientesAtendidos + 1,
      clientes: [
        for (final c in e.clientes)
          if (c.id != cliente.id) c,
      ],
    );
    estado = estado.copyWith(
      siguienteClienteEn: _trasSalida(estado, estado.clientes.length),
    );
    estado = conEvento(
      estado,
      TipoEvento.cobro,
      donde,
      valor: pago.precio + pago.bonoCombo,
    );
    if (pago.propina > 0) {
      estado = conEvento(
        estado,
        TipoEvento.propina,
        donde,
        valor: pago.propina,
      );
    }
    if (combo > 1) {
      estado = conEvento(
        estado,
        TipoEvento.combo,
        const Ubicacion.cocina(),
        valor: combo,
      );
    }
    return _ganar(estado, pago.precio + pago.propina + pago.bonoCombo);
  }

  /// Precio del pedido + propina por la paciencia que le quedaba (hasta la
  /// mitad del precio; el VIP da el doble) + bono de combo (25 % del precio
  /// por cada nivel arriba de x1, hasta x3). En la Hora de [fiesta], todo al
  /// doble.
  static Cobro cobro(
    ClienteEnFila cliente, {
    required int combo,
    bool propinaDoble = false,
    double factorPropina = 1,
    bool fiesta = false,
  }) {
    final precio = cliente.pedido.precio;
    final propina =
        ((precio * .5 * cliente.fraccionPaciencia * factorPropina).round() *
            cliente.tipo.propina) *
        (propinaDoble ? 2 : 1);
    final bonoCombo = (precio * .25 * (min(combo, comboMaximo) - 1)).round();
    final f = fiesta ? factorFiesta : 1;
    return (precio: precio * f, propina: propina * f, bonoCombo: bonoCombo * f);
  }

  /// Tirar algo: cuesta monedas (nunca baja de 0) y rompe el combo.
  static EstadoPartida desperdiciar(EstadoPartida e) => e.terminada
      ? e
      : e.copyWith(monedas: max(0, e.monedas - costoDesperdicio), combo: 0);

  /// Usa un power-up si queda alguno.
  static EstadoPartida usarPowerUp(EstadoPartida e, PowerUp powerUp) {
    final quedan = e.powerUps[powerUp] ?? 0;
    if (quedan <= 0 || e.terminada || e.pausada || e.enCuentaRegresiva) {
      return e;
    }
    final estado = e.copyWith(powerUps: {...e.powerUps, powerUp: quedan - 1});
    final usado = switch (powerUp) {
      PowerUp.congelarPaciencia => estado.copyWith(
        congelarRestante: duracionCongelar,
      ),
      PowerUp.propinaDoble => estado.copyWith(
        propinaDobleRestante: duracionPropinaDoble,
      ),
      PowerUp.fuegoRapido => estado.copyWith(
        fuegoRapidoRestante: duracionFuegoRapido,
      ),
      PowerUp.coccionInstantanea => ReglasCocina.todoListo(estado),
    };
    return conEvento(
      usado,
      TipoEvento.powerUp,
      const Ubicacion.cocina(),
      valor: powerUp.index,
    );
  }

  /// Agrega un aviso para la pantalla: un texto flotante en [donde] o, con
  /// [hacia], algo que vuela de un lugar a otro.
  static EstadoPartida conEvento(
    EstadoPartida e,
    TipoEvento tipo,
    Ubicacion donde, {
    int valor = 0,
    Ubicacion? hacia,
    Ingrediente? cosa,
    double? punto,
    List<Ingrediente> pila = const [],
  }) => e.copyWith(
    siguienteEventoId: e.siguienteEventoId + 1,
    eventos: [
      ...e.eventos,
      EventoPartida(
        id: e.siguienteEventoId,
        tipo: tipo,
        donde: donde,
        hacia: hacia,
        cosa: cosa,
        punto: punto,
        pila: pila,
        valor: valor,
      ),
    ],
  );

  /// Algo se movió de [desde] a [hacia] (la pantalla lo hace volar).
  static EstadoPartida conMovimiento(
    EstadoPartida e,
    Ubicacion desde,
    Ubicacion hacia, {
    Ingrediente? cosa,
    double? punto,
    List<Ingrediente> pila = const [],
  }) => conEvento(
    e,
    TipoEvento.movimiento,
    desde,
    hacia: hacia,
    cosa: cosa,
    punto: punto,
    pila: pila,
  );

  static EstadoPartida _envejecerEventos(EstadoPartida e, double dt) {
    if (e.eventos.isEmpty) return e;
    return e.copyWith(
      eventos: [
        for (final ev in e.eventos)
          if (ev.edad + dt < _vidaEvento) ev.copyWith(edad: ev.edad + dt),
      ],
    );
  }

  static EstadoPartida _bajarPaciencia(EstadoPartida e, double dt) {
    var estado = e;
    var strikes = e.strikes;
    var combo = e.combo;
    final siguen = <ClienteEnFila>[];
    for (final cliente in e.clientes) {
      final paciencia = cliente.pacienciaRestante - dt;
      if (paciencia <= 0) {
        strikes++;
        combo = 0;
        estado = conEvento(
          estado,
          TipoEvento.seFue,
          Ubicacion.cliente(cliente.lugar),
        );
      } else {
        siguen.add(cliente.copyWith(pacienciaRestante: paciencia));
      }
    }
    if (siguen.length == e.clientes.length) {
      return estado.copyWith(clientes: siguen);
    }
    final despues = estado.copyWith(
      strikes: strikes,
      combo: combo,
      clientes: siguen,
    );
    return despues.copyWith(
      siguienteClienteEn: _trasSalida(despues, siguen.length),
    );
  }

  static EstadoPartida _terminar(EstadoPartida e) {
    final estrellas = estrellasPara(e.monedas, e.nivel.metas);
    return e.copyWith(
      resultado: estrellas == 0
          ? const ResultadoPartida.derrota(
              motivo: MotivoDerrota.metaNoAlcanzada,
            )
          : ResultadoPartida.victoria(estrellas: estrellas),
    );
  }

  static EstadoPartida _llegarClientes(EstadoPartida e, double dt) {
    final falta = max(0.0, e.siguienteClienteEn - dt);
    if (e.llegaronTodos) {
      return falta <= 0 && e.clientes.isEmpty
          ? _terminar(e)
          : e.copyWith(siguienteClienteEn: falta);
    }
    if (falta > 0) return e.copyWith(siguienteClienteEn: falta);
    final ocupados = {for (final c in e.clientes) c.lugar};
    final libre = [
      for (var i = 0; i < e.nivel.lugares; i++)
        if (!ocupados.contains(i)) i,
    ].firstOrNull;
    // Fila llena: espera en la esquina y entra [respiroTrasSalida] después
    // de que alguien se vaya.
    if (libre == null) return e.copyWith(siguienteClienteEn: 0);
    final nuevo = GeneradorClientes.crear(
      e.nivel,
      semilla: e.semilla,
      numero: e.clientesCreados,
      lugar: libre,
      factorPaciencia: e.modificadores.paciencia,
    );
    final llegado = e.copyWith(
      clientes: [...e.clientes, nuevo],
      clientesCreados: e.clientesCreados + 1,
    );
    return llegado.copyWith(
      siguienteClienteEn: llegado.clientesCreados < clientesDeArranque
          ? segundosDeArranque
          : llegado.clientes.length < filaMinima(llegado)
          ? _respiro(e)
          : e.nivel.segundosEntreClientes,
    );
  }
}

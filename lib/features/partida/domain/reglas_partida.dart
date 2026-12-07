import 'dart:math';

import 'cliente_en_fila.dart';
import 'estado_partida.dart';
import 'generador_clientes.dart';
import 'nivel.dart';
import 'pedido.dart';
import 'resultado_partida.dart';

/// Lo que paga un cliente al recibir su pedido.
typedef Cobro = ({int precio, int propina, int bonoCombo});

/// Reglas del juego como funciones puras sobre [EstadoPartida]. La capa
/// application solo las llama; aquí no hay tiempo real ni Flutter.
abstract final class ReglasPartida {
  static const maxStrikes = 3;

  /// Entregas separadas por menos de esto suben el combo.
  static const ventanaComboSegundos = 5.0;

  /// El combo deja de crecer en x3.
  static const comboMaximo = 3;

  /// Lo quemado va a la basura y cuesta monedas.
  static const costoDesperdicio = 5;

  static EstadoPartida inicial(Nivel nivel, {required int semilla}) =>
      EstadoPartida(
        nivel: nivel,
        semilla: semilla,
        segundosRestantes: nivel.duracionSegundos.toDouble(),
        siguienteClienteEn: .5,
      );

  static int estrellasPara(int monedas, List<int> metas) =>
      metas.where((meta) => monedas >= meta).length;

  /// Avanza el reloj [dt] segundos: baja la paciencia, se van los que la
  /// agotaron (strike), llegan clientes nuevos y se decide el final.
  static EstadoPartida avanzar(EstadoPartida e, double dt) {
    if (e.terminada || dt <= 0) return e;

    var strikes = e.strikes;
    var combo = e.combo;
    final siguen = <ClienteEnFila>[];
    for (final cliente in e.clientes) {
      final paciencia = cliente.pacienciaRestante - dt;
      if (paciencia <= 0) {
        strikes++;
        combo = 0;
      } else {
        siguen.add(cliente.copyWith(pacienciaRestante: paciencia));
      }
    }

    final restantes = e.segundosRestantes - dt;
    final estado = e.copyWith(
      segundosRestantes: max(0, restantes),
      strikes: strikes,
      combo: combo,
      clientes: siguen,
      segundosDesdeUltimaEntrega: e.segundosDesdeUltimaEntrega + dt,
    );

    if (strikes >= maxStrikes) {
      return estado.copyWith(
        resultado: const ResultadoPartida.derrota(
          motivo: MotivoDerrota.clientesEnojados,
        ),
      );
    }
    if (restantes <= 0) return _terminar(estado);
    return _llegarClientes(estado, dt);
  }

  /// Entrega [plato] al cliente [clienteId]. Si no es lo que pidió no paga
  /// y se rompe el combo; si sí, paga y libera su lugar.
  static EstadoPartida entregar(
    EstadoPartida e, {
    required int clienteId,
    required Plato plato,
  }) {
    if (e.terminada) return e;
    final cliente = e.clientes.where((c) => c.id == clienteId).firstOrNull;
    if (cliente == null) return e;
    if (!cliente.pedido.loCumple(plato)) return e.copyWith(combo: 0);

    final combo = e.segundosDesdeUltimaEntrega <= ventanaComboSegundos
        ? e.combo + 1
        : 1;
    final pago = cobro(cliente, combo: combo);
    return e.copyWith(
      monedas: e.monedas + pago.precio + pago.propina + pago.bonoCombo,
      combo: combo,
      segundosDesdeUltimaEntrega: 0,
      clientesAtendidos: e.clientesAtendidos + 1,
      clientes: [
        for (final c in e.clientes)
          if (c.id != clienteId) c,
      ],
    );
  }

  /// Precio del pedido + propina por la paciencia que le quedaba (hasta la
  /// mitad del precio; el VIP da el doble) + bono de combo (25 % del precio
  /// por cada nivel arriba de x1, hasta x3).
  static Cobro cobro(ClienteEnFila cliente, {required int combo}) {
    final precio = cliente.pedido.precio;
    final propina =
        (precio * .5 * cliente.fraccionPaciencia).round() *
        cliente.tipo.propina;
    final bonoCombo = (precio * .25 * (min(combo, comboMaximo) - 1)).round();
    return (precio: precio, propina: propina, bonoCombo: bonoCombo);
  }

  /// Tirar algo quemado: cuesta monedas (nunca baja de 0) y rompe el combo.
  static EstadoPartida desperdiciar(EstadoPartida e) => e.terminada
      ? e
      : e.copyWith(monedas: max(0, e.monedas - costoDesperdicio), combo: 0);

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
    final falta = e.siguienteClienteEn - dt;
    if (falta > 0) return e.copyWith(siguienteClienteEn: falta);
    // Fila llena: el siguiente llega en cuanto se libere un lugar.
    if (e.clientes.length >= e.nivel.lugares) {
      return e.copyWith(siguienteClienteEn: 0);
    }
    final nuevo = GeneradorClientes.crear(
      e.nivel,
      semilla: e.semilla,
      numero: e.clientesCreados,
    );
    return e.copyWith(
      clientes: [...e.clientes, nuevo],
      clientesCreados: e.clientesCreados + 1,
      siguienteClienteEn: e.nivel.segundosEntreClientes,
    );
  }
}

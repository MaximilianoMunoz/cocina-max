import 'package:freezed_annotation/freezed_annotation.dart';

import 'cliente_en_fila.dart';
import 'cocina.dart';
import 'nivel.dart';
import 'resultado_partida.dart';

part 'estado_partida.freezed.dart';
part 'estado_partida.g.dart';

/// Todo lo que pasa en una partida (de 1 minuto o de tantos clientes).
/// Inmutable: cada cambio lo produce `ReglasPartida` y es serializable para
/// el modo en pareja.
@freezed
abstract class EstadoPartida with _$EstadoPartida {
  const EstadoPartida._();

  const factory EstadoPartida({
    required Nivel nivel,

    /// Misma semilla = mismos clientes y pedidos (los dos teléfonos en versus).
    required int semilla,

    /// Lo que le queda al reloj. En un nivel por clientes no se mueve.
    required double segundosRestantes,
    required Cocina cocina,
    @Default(Modificadores()) Modificadores modificadores,

    /// Cuenta regresiva "3, 2, 1, ¡A cocinar!" antes de empezar.
    @Default(3.0) double segundosCuenta,
    @Default(false) bool pausada,
    @Default(0) int monedas,
    @Default(0) int propinas,

    /// Clientes que se fueron enojados (3 = derrota).
    @Default(0) int strikes,

    /// Cosas que se dejaron quemar (para el reto "sin quemar").
    @Default(0) int quemados,
    @Default(0) int combo,
    @Default(0) int comboMaximo,

    /// Tiempo desde la última entrega correcta (para el combo).
    @Default(999.0) double segundosDesdeUltimaEntrega,
    @Default(<ClienteEnFila>[]) List<ClienteEnFila> clientes,

    /// Cuenta regresiva para que llegue el siguiente cliente.
    @Default(0.0) double siguienteClienteEn,
    @Default(0) int clientesCreados,
    @Default(0) int clientesAtendidos,

    /// Power-ups que se trajeron a la partida y cuántos quedan.
    @Default(<PowerUp, int>{}) Map<PowerUp, int> powerUps,
    @Default(0.0) double congelarRestante,
    @Default(0.0) double propinaDobleRestante,
    @Default(0.0) double fuegoRapidoRestante,

    /// Picos prendidos de la piñata (7 = llena, se le puede pegar).
    @Default(0) int picos,

    /// Lo que le queda a la Hora de fiesta (segundos).
    @Default(0.0) double fiestaRestante,

    /// Cuántas veces se sacó algo de la plancha en su punto.
    @Default(0) int enSuPunto,
    @Default(<EventoPartida>[]) List<EventoPartida> eventos,
    @Default(0) int siguienteEventoId,
    @Default(ResultadoPartida.enCurso()) ResultadoPartida resultado,
  }) = _EstadoPartida;

  factory EstadoPartida.fromJson(Map<String, dynamic> json) =>
      _$EstadoPartidaFromJson(json);

  bool get terminada => resultado is! PartidaEnCurso;

  bool get enCuentaRegresiva => segundosCuenta > 0 && !terminada;

  /// Hora de fiesta: todo sale al instante y las monedas valen doble.
  bool get enFiesta => fiestaRestante > 0 && !terminada;

  /// Los que ya se fueron, contentos o enojados.
  int get clientesQueSeFueron => clientesAtendidos + strikes;

  /// En un nivel por clientes: ya llegó el último (falta que se vayan los
  /// que están en la fila).
  bool get llegaronTodos => switch (nivel.clientesTotales) {
    final total? => clientesCreados >= total,
    null => false,
  };

  /// Ya casi acaba: los últimos 15 s o los últimos 3 clientes.
  bool get enRush =>
      !terminada &&
      switch (nivel.clientesTotales) {
        final total? => total - clientesQueSeFueron <= 3,
        null => segundosRestantes <= 15,
      };
}

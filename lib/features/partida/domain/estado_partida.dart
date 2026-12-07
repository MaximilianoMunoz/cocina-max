import 'package:freezed_annotation/freezed_annotation.dart';

import 'cliente_en_fila.dart';
import 'nivel.dart';
import 'resultado_partida.dart';

part 'estado_partida.freezed.dart';
part 'estado_partida.g.dart';

/// Todo lo que pasa en una partida de 90 s. Inmutable: cada cambio lo
/// produce `ReglasPartida` y es serializable para el modo en pareja.
@freezed
abstract class EstadoPartida with _$EstadoPartida {
  const EstadoPartida._();

  const factory EstadoPartida({
    required Nivel nivel,

    /// Misma semilla = mismos clientes y pedidos (los dos teléfonos en versus).
    required int semilla,
    required double segundosRestantes,
    @Default(0) int monedas,

    /// Clientes que se fueron enojados (3 = derrota).
    @Default(0) int strikes,
    @Default(0) int combo,

    /// Tiempo desde la última entrega correcta (para el combo).
    @Default(999.0) double segundosDesdeUltimaEntrega,
    @Default(<ClienteEnFila>[]) List<ClienteEnFila> clientes,

    /// Cuenta regresiva para que llegue el siguiente cliente.
    @Default(0.0) double siguienteClienteEn,
    @Default(0) int clientesCreados,
    @Default(0) int clientesAtendidos,
    @Default(ResultadoPartida.enCurso()) ResultadoPartida resultado,
  }) = _EstadoPartida;

  factory EstadoPartida.fromJson(Map<String, dynamic> json) =>
      _$EstadoPartidaFromJson(json);

  bool get terminada => resultado is! PartidaEnCurso;
}

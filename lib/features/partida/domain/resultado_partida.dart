import 'package:freezed_annotation/freezed_annotation.dart';

part 'resultado_partida.freezed.dart';
part 'resultado_partida.g.dart';

enum MotivoDerrota {
  /// Se fueron 3 clientes enojados.
  clientesEnojados,

  /// Se acabaron los 90 s sin llegar a la meta de la primera estrella.
  metaNoAlcanzada,
}

@freezed
sealed class ResultadoPartida with _$ResultadoPartida {
  const factory ResultadoPartida.enCurso() = PartidaEnCurso;
  const factory ResultadoPartida.victoria({required int estrellas}) =
      PartidaGanada;
  const factory ResultadoPartida.derrota({required MotivoDerrota motivo}) =
      PartidaPerdida;

  factory ResultadoPartida.fromJson(Map<String, dynamic> json) =>
      _$ResultadoPartidaFromJson(json);
}

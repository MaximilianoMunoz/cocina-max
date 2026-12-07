import 'package:freezed_annotation/freezed_annotation.dart';

import 'cocina.dart';
import 'nivel.dart';

part 'config_partida.freezed.dart';
part 'config_partida.g.dart';

/// Con qué se arranca una partida: el nivel, las mejoras ya compradas y los
/// power-ups que se eligieron en la pre-partida.
@freezed
abstract class ConfigPartida with _$ConfigPartida {
  const factory ConfigPartida({
    required Nivel nivel,
    @Default(Modificadores()) Modificadores modificadores,
    @Default(<PowerUp, int>{}) Map<PowerUp, int> powerUps,
  }) = _ConfigPartida;

  factory ConfigPartida.fromJson(Map<String, dynamic> json) =>
      _$ConfigPartidaFromJson(json);
}

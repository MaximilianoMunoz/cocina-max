import 'package:freezed_annotation/freezed_annotation.dart';

import '../../jugador/domain/apariencia_chef.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/domain/ingrediente.dart';

part 'sala.freezed.dart';
part 'sala.g.dart';

enum ModoPareja { coop, versus }

enum EstadoSala { esperando, jugando, terminada }

@freezed
abstract class JugadorSala with _$JugadorSala {
  const factory JugadorSala({
    required String uid,
    required String nombre,
    required AparienciaChef apariencia,

    /// 1 = anfitrión (turquesa), 2 = invitado (rosa).
    required int numero,
    @Default(false) bool listo,
    @Default(true) bool conectado,
  }) = _JugadorSala;

  factory JugadorSala.fromJson(Map<String, dynamic> json) =>
      _$JugadorSalaFromJson(json);
}

/// Cómo va cada jugador en versus (lo publica cada teléfono).
@freezed
abstract class MarcadorVersus with _$MarcadorVersus {
  const factory MarcadorVersus({
    @Default(0) int monedas,
    @Default(0) int clientes,
    @Default(0) int comboMaximo,
    @Default(0) int strikes,
    @Default(false) bool terminado,
  }) = _MarcadorVersus;

  factory MarcadorVersus.fromJson(Map<String, dynamic> json) =>
      _$MarcadorVersusFromJson(json);
}

enum Emote { fuego, risa, susto, aplauso }

@freezed
abstract class EmoteEnviado with _$EmoteEnviado {
  const factory EmoteEnviado({required Emote emote, required int momento}) =
      _EmoteEnviado;

  factory EmoteEnviado.fromJson(Map<String, dynamic> json) =>
      _$EmoteEnviadoFromJson(json);
}

/// Una sala de juego en pareja, identificada por su código de 5 letras.
@freezed
abstract class Sala with _$Sala {
  const Sala._();

  const factory Sala({
    required String codigo,
    required String anfitrion,
    @Default(ModoPareja.coop) ModoPareja modo,
    required String nivelId,
    @Default(0) int semilla,
    @Default(EstadoSala.esperando) EstadoSala estado,
    @Default(<String, JugadorSala>{}) Map<String, JugadorSala> jugadores,
    @Default(<String, MarcadorVersus>{}) Map<String, MarcadorVersus> marcadores,
    @Default(<String, EmoteEnviado>{}) Map<String, EmoteEnviado> emotes,
  }) = _Sala;

  factory Sala.fromJson(Map<String, dynamic> json) => _$SalaFromJson(json);

  bool get llena => jugadores.length >= 2;

  bool get todosListos =>
      llena && jugadores.values.every((j) => j.listo && j.conectado);

  JugadorSala? jugador(String uid) => jugadores[uid];

  JugadorSala? rivalDe(String uid) =>
      jugadores.values.where((j) => j.uid != uid).firstOrNull;
}

/// Lo que toca el invitado en cooperativo; el anfitrión lo aplica con el
/// chef 2.
@freezed
sealed class ToqueCoop with _$ToqueCoop {
  const factory ToqueCoop.plancha(int lugar) = ToquePlancha;
  const factory ToqueCoop.freidora(int lugar) = ToqueFreidora;
  const factory ToqueCoop.bebida(int lugar) = ToqueBebida;
  const factory ToqueCoop.ingrediente(Ingrediente ingrediente) =
      ToqueIngrediente;
  const factory ToqueCoop.basura() = ToqueBasura;
  const factory ToqueCoop.plato(int plato) = ToquePlato;
  const factory ToqueCoop.cliente(int clienteId) = ToqueCliente;
  const factory ToqueCoop.powerUp(PowerUp powerUp) = ToquePowerUp;

  factory ToqueCoop.fromJson(Map<String, dynamic> json) =>
      _$ToqueCoopFromJson(json);
}

/// Falla de sala con el mensaje ya redactado.
class ErrorDeSala implements Exception {
  const ErrorDeSala(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}

/// Alfabeto de los códigos: sin I, O, 0 ni 1 para que no se confundan.
const alfabetoCodigo = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

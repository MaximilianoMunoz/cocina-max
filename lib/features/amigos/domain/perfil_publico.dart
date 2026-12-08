import 'package:freezed_annotation/freezed_annotation.dart';

import '../../jugador/domain/apariencia_chef.dart';
import '../../truck/domain/apariencia_truck.dart';

part 'perfil_publico.freezed.dart';
part 'perfil_publico.g.dart';

/// Lo que los amigos pueden ver de un jugador: su nombre, nivel, chef y
/// truck (por fuera y por dentro). Se publica cada vez que guarda su
/// perfil.
@freezed
abstract class PerfilPublico with _$PerfilPublico {
  const factory PerfilPublico({
    required String uid,
    @Default('Max') String nombre,
    @Default(1) int nivel,
    @Default(AparienciaChef()) AparienciaChef chef,
    @Default(AparienciaTruck()) AparienciaTruck truck,

    /// Menús que tiene (hamburguesas, hotDogs, tacos).
    @Default(<String>['hamburguesas']) List<String> menus,

    /// Código para que lo agreguen (p. ej. `MAX-4821`).
    @Default('') String codigo,
  }) = _PerfilPublico;

  factory PerfilPublico.fromJson(Map<String, dynamic> json) =>
      _$PerfilPublicoFromJson(json);
}

/// Una amistad entre dos jugadores (un solo documento para los dos).
@freezed
abstract class Amistad with _$Amistad {
  const Amistad._();

  const factory Amistad({
    /// Los dos uids, en orden.
    required List<String> uids,

    /// Quién mandó la solicitud.
    required String de,
    @Default(false) bool aceptada,
  }) = _Amistad;

  factory Amistad.fromJson(Map<String, dynamic> json) =>
      _$AmistadFromJson(json);

  /// El otro jugador, visto desde [yo].
  String otro(String yo) => uids.first == yo ? uids.last : uids.first;

  /// Id del documento: los dos uids en orden, unidos.
  static String idPara(String a, String b) =>
      a.compareTo(b) < 0 ? '${a}_$b' : '${b}_$a';
}

/// Si un amigo está en línea y qué hace.
@freezed
abstract class Presencia with _$Presencia {
  const factory Presencia({
    @Default(false) bool enLinea,

    /// Nivel que está jugando (`null` = en los menús).
    String? jugando,

    /// Última vez que se le vio (milisegundos).
    @Default(0) int ultimaVez,
  }) = _Presencia;

  factory Presencia.fromJson(Map<String, dynamic> json) =>
      _$PresenciaFromJson(json);
}

/// Un amigo para la lista: su perfil público y si está en línea.
typedef AmigoEnLista = ({PerfilPublico perfil, Presencia presencia});

/// Invitación de un amigo a jugar en pareja (con el código de su sala).
typedef Invitacion = ({String de, String nombre, String sala});

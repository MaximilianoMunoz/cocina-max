import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingrediente.dart';

part 'pedido.freezed.dart';
part 'pedido.g.dart';

/// Lo que pide un cliente: una hamburguesa y, a veces, extras (papas,
/// bebida, postre) que se le entregan aparte.
@freezed
abstract class Pedido with _$Pedido {
  const Pedido._();

  const factory Pedido({
    /// De arriba hacia abajo, como se ve la hamburguesa: empieza en
    /// `panArriba` y termina en `panAbajo`.
    required List<Ingrediente> capas,
    @Default(<Ingrediente>[]) List<Ingrediente> extras,
  }) = _Pedido;

  factory Pedido.fromJson(Map<String, dynamic> json) => _$PedidoFromJson(json);

  /// Monedas base: 20 por la hamburguesa, 4 por capa de relleno, 6 por extra.
  int get precio => 20 + 4 * (capas.length - 2) + 6 * extras.length;

  List<Ingrediente> get relleno => capas.sublist(1, capas.length - 1);

  /// El plato tiene justo la hamburguesa que pidió. El orden del relleno no
  /// importa: es un juego de velocidad, no de precisión.
  bool loCumple(Plato plato) =>
      plato.relleno.isNotEmpty && mismos(relleno, plato.relleno);

  /// [relleno] cabe dentro de lo que pidió (le falta, pero no le sobra).
  bool admite(List<Ingrediente> parte) => contiene(relleno, parte);

  static bool mismos(List<Ingrediente> a, List<Ingrediente> b) =>
      a.length == b.length && contiene(a, b);

  /// Cada ingrediente de [parte] está en [todo], contando repetidos.
  static bool contiene(List<Ingrediente> todo, List<Ingrediente> parte) {
    final quedan = [...todo];
    for (final i in parte) {
      if (!quedan.remove(i)) return false;
    }
    return true;
  }

  /// Lo que le falta a [parte] para ser [todo], contando repetidos.
  static List<Ingrediente> faltan(
    List<Ingrediente> todo,
    List<Ingrediente> parte,
  ) {
    final quedan = [...todo];
    for (final i in parte) {
      quedan.remove(i);
    }
    return quedan;
  }
}

/// Lo que se va armando en un plato de la tabla de armado.
@freezed
abstract class Plato with _$Plato {
  const Plato._();

  const factory Plato({
    /// Lo que va encima del pan de abajo (que siempre está), de abajo hacia
    /// arriba en el orden en que se puso.
    @Default(<Ingrediente>[]) List<Ingrediente> relleno,
  }) = _Plato;

  factory Plato.fromJson(Map<String, dynamic> json) => _$PlatoFromJson(json);

  bool get vacio => relleno.isEmpty;

  Plato con(Ingrediente ingrediente) =>
      copyWith(relleno: [...relleno, ingrediente]);

  /// Para dibujarla de arriba hacia abajo, como [Pedido.capas]. [cerrada]
  /// le pone el pan de arriba (cuando ya es lo que alguien pidió).
  List<Ingrediente> capas({bool cerrada = false}) => [
    if (cerrada) Ingrediente.panArriba,
    ...relleno.reversed,
    Ingrediente.panAbajo,
  ];
}

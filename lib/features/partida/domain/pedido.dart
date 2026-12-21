import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingrediente.dart';

part 'pedido.freezed.dart';
part 'pedido.g.dart';

/// Lo que pide un cliente: una hamburguesa y, a veces, extras (papas o
/// aros y bebidas) que se le entregan aparte.
@freezed
abstract class Pedido with _$Pedido {
  const Pedido._();

  const factory Pedido({
    /// Hamburguesas: de arriba hacia abajo, como se ve, de `panArriba` a
    /// `panAbajo`. Hot dogs y tacos: solo lo que va en el plato.
    required List<Ingrediente> capas,
    @Default(<Ingrediente>[]) List<Ingrediente> extras,
    @Default(Menu.hamburguesas) Menu menu,
  }) = _Pedido;

  factory Pedido.fromJson(Map<String, dynamic> json) => _$PedidoFromJson(json);

  /// Monedas base: 20 por el platillo, 4 por cosa que lleva, 6 por extra.
  int get precio => 20 + 4 * relleno.length + 6 * extras.length;

  /// Lo que va en el plato (sin los panes de la hamburguesa).
  List<Ingrediente> get relleno =>
      menu == Menu.hamburguesas ? capas.sublist(1, capas.length - 1) : capas;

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

    /// Lleva algo que se sacó de la plancha en su punto: al entregarlo
    /// prende más picos de la piñata.
    @Default(false) bool enSuPunto,
  }) = _Plato;

  factory Plato.fromJson(Map<String, dynamic> json) => _$PlatoFromJson(json);

  bool get vacio => relleno.isEmpty;

  Plato con(Ingrediente ingrediente, {bool enSuPunto = false}) => copyWith(
    relleno: [...relleno, ingrediente],
    enSuPunto: this.enSuPunto || enSuPunto,
  );

  /// Para dibujarla de arriba hacia abajo, como [Pedido.capas]. [cerrada]
  /// le pone el pan de arriba (cuando ya es lo que alguien pidió).
  List<Ingrediente> capas({bool cerrada = false}) => [
    if (cerrada) Ingrediente.panArriba,
    ...relleno.reversed,
    Ingrediente.panAbajo,
  ];
}

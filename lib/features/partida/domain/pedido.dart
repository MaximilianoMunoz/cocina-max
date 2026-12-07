import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingrediente.dart';

part 'pedido.freezed.dart';
part 'pedido.g.dart';

/// Lo que pide un cliente.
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

  /// Los panes van en su lugar; el relleno y los extras cuentan sin importar
  /// el orden (es un juego de velocidad, no de precisión).
  bool loCumple(Plato plato) =>
      plato.cerrado &&
      _mismos(relleno, plato.relleno) &&
      _mismos(extras, plato.extras);

  static bool _mismos(List<Ingrediente> a, List<Ingrediente> b) {
    if (a.length != b.length) return false;
    final ordenA = [...a]..sort((x, y) => x.index.compareTo(y.index));
    final ordenB = [...b]..sort((x, y) => x.index.compareTo(y.index));
    for (var i = 0; i < ordenA.length; i++) {
      if (ordenA[i] != ordenB[i]) return false;
    }
    return true;
  }
}

/// Lo que se va armando en un plato del mostrador.
@freezed
abstract class Plato with _$Plato {
  const Plato._();

  const factory Plato({
    /// De arriba hacia abajo, igual que [Pedido.capas].
    @Default(<Ingrediente>[]) List<Ingrediente> capas,
    @Default(<Ingrediente>[]) List<Ingrediente> extras,
  }) = _Plato;

  factory Plato.fromJson(Map<String, dynamic> json) => _$PlatoFromJson(json);

  bool get vacio => capas.isEmpty && extras.isEmpty;

  bool get tieneBase => capas.isNotEmpty && capas.last == Ingrediente.panAbajo;

  /// Ya tiene pan de abajo y todavía no el de arriba.
  bool get abierto => tieneBase && !capas.contains(Ingrediente.panArriba);

  bool get cerrado =>
      tieneBase && capas.first == Ingrediente.panArriba && capas.length >= 3;

  List<Ingrediente> get relleno => capas.length < 2
      ? const []
      : capas.sublist(
          capas.first == Ingrediente.panArriba ? 1 : 0,
          capas.length - 1,
        );

  /// Pone una capa encima de lo que ya hay.
  Plato encima(Ingrediente ingrediente) =>
      copyWith(capas: [ingrediente, ...capas]);

  Plato conExtra(Ingrediente ingrediente) =>
      copyWith(extras: [...extras, ingrediente]);
}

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

  /// La hamburguesa debe ir en el mismo orden; los extras, en cualquiera.
  bool loCumple(Plato plato) =>
      _mismaLista(capas, plato.capas) &&
      _mismaLista(_ordenados(extras), _ordenados(plato.extras));

  static List<Ingrediente> _ordenados(List<Ingrediente> lista) =>
      [...lista]..sort((a, b) => a.index.compareTo(b.index));

  static bool _mismaLista(List<Ingrediente> a, List<Ingrediente> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// Lo que el jugador armó en un plato y entrega a un cliente.
@freezed
abstract class Plato with _$Plato {
  const factory Plato({
    @Default(<Ingrediente>[]) List<Ingrediente> capas,
    @Default(<Ingrediente>[]) List<Ingrediente> extras,
  }) = _Plato;

  factory Plato.fromJson(Map<String, dynamic> json) => _$PlatoFromJson(json);
}

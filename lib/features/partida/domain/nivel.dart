import 'package:freezed_annotation/freezed_annotation.dart';

import 'cliente_en_fila.dart';
import 'ingrediente.dart';

part 'nivel.freezed.dart';
part 'nivel.g.dart';

/// Reto opcional de un nivel: si se gana el nivel y se cumple, da [premio]
/// monedas de más.
enum TipoReto {
  /// Que nada se queme.
  sinQuemar,

  /// Que no se vaya ningún cliente enojado.
  sinPerder,

  /// Llegar a un combo de [Reto.meta].
  combo,

  /// Atender a [Reto.meta] clientes.
  clientes,
}

@freezed
abstract class Reto with _$Reto {
  const factory Reto({
    required TipoReto tipo,
    @Default(0) int meta,
    @Default(50) int premio,
  }) = _Reto;

  factory Reto.fromJson(Map<String, dynamic> json) => _$RetoFromJson(json);
}

/// Configuración de un nivel del mapa (una parada del food truck).
@freezed
abstract class Nivel with _$Nivel {
  const Nivel._();

  const factory Nivel({
    /// Identificador estable (se guarda en el progreso), p. ej. `centro-4`.
    required String id,
    required String colonia,
    required int numero,

    /// Monedas para 1, 2 y 3 estrellas.
    required List<int> metas,

    /// Ingredientes que existen en este nivel (las estaciones habilitadas).
    required List<Ingrediente> ingredientes,

    /// Tipos de cliente que pueden llegar.
    required List<TipoCliente> clientes,
    @Default(60) int duracionSegundos,

    /// Cuántos clientes vienen. Con número, el nivel no lleva reloj: se
    /// acaba cuando se va el último. `null`: es por tiempo.
    int? clientesTotales,

    /// Lugares frente a la ventanilla.
    @Default(4) int lugares,
    @Default(30.0) double pacienciaBaseSegundos,
    @Default(6.0) double segundosEntreClientes,

    /// Máximo de capas de relleno además de la carne.
    @Default(3) int maxRellenoExtra,
    @Default(1) int maxExtras,

    /// Nivel especial que cierra la colonia (más clientes).
    @Default(false) bool esEvento,

    /// Reto opcional del nivel (el primero no trae).
    Reto? reto,

    /// Qué se vende en este nivel.
    @Default(Menu.hamburguesas) Menu menu,
  }) = _Nivel;

  factory Nivel.fromJson(Map<String, dynamic> json) => _$NivelFromJson(json);

  /// Se juega atendiendo a [clientesTotales] clientes, sin reloj.
  bool get porClientes => clientesTotales != null;

  List<Ingrediente> _de(bool Function(Ingrediente) filtro) => [
    for (final i in Ingrediente.values)
      if (ingredientes.contains(i) && filtro(i)) i,
  ];

  /// Lo que se fríe: papas o aros, nunca los dos en un nivel (una sola
  /// canastilla).
  List<Ingrediente> get freidora => _de((i) => i.estacion == Estacion.freidora);

  /// Un despachador por cada bebida.
  List<Ingrediente> get bebidas => _de((i) => i.estacion == Estacion.bebidas);

  /// Lo que se pone directo en el plato con un toque: queso, verduras y
  /// salsas.
  List<Ingrediente> get verdurasYSalsas => _de(
    (i) => i.estacion == Estacion.verduras || i.estacion == Estacion.salsas,
  );

  /// Queso y verduras (los tazones de la barra).
  List<Ingrediente> get verduras => _de((i) => i.estacion == Estacion.verduras);

  /// Las botellas de salsa.
  List<Ingrediente> get salsas => _de((i) => i.estacion == Estacion.salsas);
}

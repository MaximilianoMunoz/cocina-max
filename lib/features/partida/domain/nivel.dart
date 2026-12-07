import 'package:freezed_annotation/freezed_annotation.dart';

import 'cliente_en_fila.dart';
import 'ingrediente.dart';

part 'nivel.freezed.dart';
part 'nivel.g.dart';

/// Configuración de un nivel del mapa (una parada del food truck).
@freezed
abstract class Nivel with _$Nivel {
  const factory Nivel({
    required String colonia,
    required int numero,

    /// Monedas para 1, 2 y 3 estrellas.
    required List<int> metas,

    /// Ingredientes que existen en este nivel (las estaciones habilitadas).
    required List<Ingrediente> ingredientes,

    /// Tipos de cliente que pueden llegar.
    required List<TipoCliente> clientes,
    @Default(90) int duracionSegundos,

    /// Lugares frente a la ventanilla.
    @Default(4) int lugares,
    @Default(30.0) double pacienciaBaseSegundos,
    @Default(6.0) double segundosEntreClientes,

    /// Máximo de capas de relleno además de la carne.
    @Default(3) int maxRellenoExtra,
    @Default(1) int maxExtras,
  }) = _Nivel;

  factory Nivel.fromJson(Map<String, dynamic> json) => _$NivelFromJson(json);
}

/// Nivel con el que arranca el desarrollo, mientras no existe el mapa.
const nivelElCentro4 = Nivel(
  colonia: 'El Centro',
  numero: 4,
  metas: [300, 420, 540],
  ingredientes: [
    Ingrediente.panArriba,
    Ingrediente.panAbajo,
    Ingrediente.carne,
    Ingrediente.queso,
    Ingrediente.lechuga,
    Ingrediente.jitomate,
    Ingrediente.cebolla,
    Ingrediente.catsup,
    Ingrediente.papas,
    Ingrediente.jamaica,
    Ingrediente.horchata,
    Ingrediente.churros,
  ],
  clientes: [
    TipoCliente.senora,
    TipoCliente.estudiante,
    TipoCliente.oficinista,
    TipoCliente.abuelito,
    TipoCliente.luchador,
    TipoCliente.nina,
  ],
);

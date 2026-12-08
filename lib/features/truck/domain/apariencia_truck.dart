import 'package:freezed_annotation/freezed_annotation.dart';

part 'apariencia_truck.freezed.dart';
part 'apariencia_truck.g.dart';

/// Cómo se ve el truck del jugador por fuera y su cocina por dentro. Los
/// valores son ids del `CatalogoTruck`.
@freezed
abstract class AparienciaTruck with _$AparienciaTruck {
  const factory AparienciaTruck({
    /// Nombre en el letrero (vacío = "Mi truck").
    @Default('') String nombre,
    @Default('jitomate') String pintura,
    @Default('rojo') String toldo,

    /// Letrero del techo: hamburguesa, hotDog o taco.
    @Default('hamburguesa') String mascota,

    /// Estilo de la cocina: talavera, cantina o neon.
    @Default('talavera') String estilo,

    /// Adorno puesto en cada lugar (pared, barra, techo).
    @Default(<String, String>{}) Map<String, String> adornos,
  }) = _AparienciaTruck;

  factory AparienciaTruck.fromJson(Map<String, dynamic> json) =>
      _$AparienciaTruckFromJson(json);
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'apariencia_chef.freezed.dart';
part 'apariencia_chef.g.dart';

enum PeloChef { corto, chongo, rizado, largo, rapado }

enum GorroChef { alto, bandana, gorra, ninguno }

enum EstampadoMandil { liso, rayas, talavera }

enum AccesorioChef { ninguno, bigote, lentes, paliacate }

/// Cómo se ve el chef del jugador (creador de chef). Los colores van como
/// enteros ARGB para no depender de Flutter.
@freezed
abstract class AparienciaChef with _$AparienciaChef {
  const factory AparienciaChef({
    @Default(0xFFC98B5E) int piel,
    @Default(PeloChef.corto) PeloChef pelo,
    @Default(0xFF2B1A12) int colorPelo,
    @Default(GorroChef.alto) GorroChef gorro,
    @Default(0xFF17B2A6) int mandil,
    @Default(EstampadoMandil.talavera) EstampadoMandil estampado,
    @Default(AccesorioChef.ninguno) AccesorioChef accesorio,
  }) = _AparienciaChef;

  factory AparienciaChef.fromJson(Map<String, dynamic> json) =>
      _$AparienciaChefFromJson(json);

  /// Combinaciones de ejemplo del creador de chef (y los rivales de prueba).
  static const ejemplos = <String, AparienciaChef>{
    'Max': AparienciaChef(),
    'Lupita': AparienciaChef(
      piel: 0xFF8D5A3B,
      pelo: PeloChef.chongo,
      colorPelo: 0xFF1E120B,
      gorro: GorroChef.bandana,
      mandil: 0xFFE4157A,
      estampado: EstampadoMandil.rayas,
      accesorio: AccesorioChef.lentes,
    ),
    'Toño': AparienciaChef(
      piel: 0xFFE8B48A,
      pelo: PeloChef.rizado,
      colorPelo: 0xFF8A4B22,
      gorro: GorroChef.gorra,
      mandil: 0xFFFF8A1F,
      estampado: EstampadoMandil.liso,
      accesorio: AccesorioChef.paliacate,
    ),
    'Doña Chela': AparienciaChef(
      piel: 0xFFF3CBA5,
      pelo: PeloChef.largo,
      colorPelo: 0xFFCFCFCF,
      mandil: 0xFF6A2C8F,
      accesorio: AccesorioChef.lentes,
    ),
    'Beto': AparienciaChef(
      piel: 0xFF5E3720,
      pelo: PeloChef.rapado,
      colorPelo: 0xFF1E120B,
      mandil: 0xFFE8412C,
      estampado: EstampadoMandil.rayas,
      accesorio: AccesorioChef.bigote,
    ),
    'Rosa': AparienciaChef(
      piel: 0xFFE0AC80,
      pelo: PeloChef.largo,
      colorPelo: 0xFFE4157A,
      gorro: GorroChef.ninguno,
      mandil: 0xFF6CBF3A,
      estampado: EstampadoMandil.liso,
    ),
  };
}

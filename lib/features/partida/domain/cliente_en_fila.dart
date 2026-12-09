import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingrediente.dart';
import 'pedido.dart';

part 'cliente_en_fila.freezed.dart';
part 'cliente_en_fila.g.dart';

/// Los 8 clientes del design system. [paciencia] multiplica la paciencia
/// base del nivel; [propina] multiplica la propina.
enum TipoCliente {
  oficinista(paciencia: .75, propina: 1),
  senora(paciencia: 1.3, propina: 1),
  estudiante(paciencia: 1, propina: 1),
  abuelito(paciencia: 1.3, propina: 1),
  luchador(paciencia: .75, propina: 1),
  nina(paciencia: 1, propina: 1),
  turista(paciencia: 1, propina: 1),
  vip(paciencia: .55, propina: 2);

  const TipoCliente({required this.paciencia, required this.propina});

  final double paciencia;
  final int propina;
}

/// Ánimo que se dibuja según la paciencia que le queda.
enum AnimoCliente {
  contento,
  neutral,
  impaciente,
  enojado,
  furioso;

  static AnimoCliente desde(double fraccionPaciencia) {
    if (fraccionPaciencia > .75) return contento;
    if (fraccionPaciencia > .5) return neutral;
    if (fraccionPaciencia > .3) return impaciente;
    if (fraccionPaciencia > .12) return enojado;
    return furioso;
  }
}

@freezed
abstract class ClienteEnFila with _$ClienteEnFila {
  const ClienteEnFila._();

  const factory ClienteEnFila({
    required int id,

    /// Lugar frente a la ventanilla (0 = el de la izquierda). No cambia
    /// aunque los de al lado se vayan.
    required int lugar,
    required TipoCliente tipo,
    required Pedido pedido,
    required double pacienciaTotal,
    required double pacienciaRestante,

    /// Ya recibió su hamburguesa.
    @Default(false) bool hamburguesaServida,

    /// Los extras que ya recibió (papas o aros y bebidas).
    @Default(<Ingrediente>[]) List<Ingrediente> extrasServidos,
  }) = _ClienteEnFila;

  factory ClienteEnFila.fromJson(Map<String, dynamic> json) =>
      _$ClienteEnFilaFromJson(json);

  double get fraccionPaciencia =>
      (pacienciaRestante / pacienciaTotal).clamp(0.0, 1.0);

  AnimoCliente get animo => AnimoCliente.desde(fraccionPaciencia);

  List<Ingrediente> get extrasPendientes =>
      Pedido.faltan(pedido.extras, extrasServidos);

  /// Ya tiene todo lo que pidió: paga y se va.
  bool get completo => hamburguesaServida && extrasPendientes.isEmpty;
}

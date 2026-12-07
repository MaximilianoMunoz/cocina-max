import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingrediente.dart';
import 'nivel.dart';
import 'pedido.dart';

part 'cocina.freezed.dart';
part 'cocina.g.dart';

enum EstadoCoccion { crudo, cocinando, listo, quemandose, quemado }

/// Algo que se está cocinando (carne, papas, aros) o llenando (bebida).
@freezed
abstract class Coccion with _$Coccion {
  const factory Coccion({
    required Ingrediente ingrediente,
    @Default(0.0) double segundos,
  }) = _Coccion;

  factory Coccion.fromJson(Map<String, dynamic> json) =>
      _$CoccionFromJson(json);
}

/// Lo que hay sobre las estaciones y la tabla de armado.
@freezed
abstract class Cocina with _$Cocina {
  const factory Cocina({
    /// Lugares de la plancha (`null` = vacío).
    required List<Coccion?> plancha,

    /// Una canastilla por ingrediente de freidora del nivel.
    required List<Coccion?> freidora,

    /// Un vitrolero por bebida del nivel (vaso llenándose o lleno).
    required List<Coccion?> bebidas,

    /// Los platos de armado. Cada uno ya trae su pan de abajo.
    required List<Plato> platos,

    /// Plato que el jugador tocó: lo siguiente que toque (carne, verdura,
    /// salsa) va ahí, y la basura lo tira.
    int? platoSeleccionado,

    /// Charola de espera en la ventanilla: papas, aros y bebidas listas que
    /// nadie ha pedido todavía. Ahí ya no se queman.
    @Default(<Ingrediente>[]) List<Ingrediente> charola,
  }) = _Cocina;

  factory Cocina.fromJson(Map<String, dynamic> json) => _$CocinaFromJson(json);
}

/// Un toque del jugador. Se cumple en el momento: no hay chef que camine.
@freezed
sealed class AccionCocina with _$AccionCocina {
  /// Lugar vacío: pone carne. Dorada: al plato. Quemada: a la basura.
  const factory AccionCocina.plancha(int lugar) = AccionPlancha;

  /// Canastilla vacía: a freír. Lista: al cliente que la pidió.
  const factory AccionCocina.freidora(int lugar) = AccionFreidora;

  /// Vaso vacío: a llenar. Lleno: al cliente que lo pidió.
  const factory AccionCocina.bebida(int lugar) = AccionBebida;

  /// Carne cruda (a la plancha), queso, verduras y salsas (al plato que le
  /// sirva) o postres (directo al cliente).
  const factory AccionCocina.ingrediente(Ingrediente ingrediente) =
      AccionIngrediente;

  /// Tirar el plato seleccionado.
  const factory AccionCocina.basura() = AccionBasura;

  /// Si alguien pidió justo esa hamburguesa, se le entrega; si no, el plato
  /// se selecciona (para tirarlo).
  const factory AccionCocina.plato(int plato) = AccionPlato;

  /// Le entrega al cliente el plato que tiene su hamburguesa.
  const factory AccionCocina.cliente(int clienteId) = AccionCliente;

  /// Lo que está en ese lugar de la charola de espera, al cliente que lo
  /// pidió.
  const factory AccionCocina.charola(int lugar) = AccionCharola;

  factory AccionCocina.fromJson(Map<String, dynamic> json) =>
      _$AccionCocinaFromJson(json);
}

enum PowerUp {
  congelarPaciencia,
  coccionInstantanea,
  propinaDoble,

  /// Todo se cocina al doble de rápido un rato. Se guarda como `chefTurbo`
  /// porque así se llamaba antes y hay perfiles que ya lo tienen.
  @JsonValue('chefTurbo')
  fuegoRapido,
}

/// Lo que cambian las mejoras compradas (y el nivel) en una partida.
@freezed
abstract class Modificadores with _$Modificadores {
  const factory Modificadores({
    @Default(3) int lugaresPlancha,

    /// Multiplica la velocidad de cocción / llenado (1.15 = 15 % más rápido).
    @Default(1.0) double velocidadPlancha,
    @Default(1.0) double velocidadFreidora,
    @Default(1.0) double velocidadBebidas,
    @Default(1.0) double paciencia,
    @Default(1.0) double propina,
  }) = _Modificadores;

  factory Modificadores.fromJson(Map<String, dynamic> json) =>
      _$ModificadoresFromJson(json);
}

enum TipoEvento {
  cobro,
  propina,
  combo,
  quemado,
  basura,
  seFue,

  /// No hay plato donde poner eso (todos son ya el pedido de alguien).
  sinPlato,
  planchaLlena,
  charolaLlena,

  /// Nadie en la fila pidió eso (o ya se lo entregaron).
  nadieLoPidio,

  /// Se tocó la basura sin tener un plato seleccionado.
  eligePlato,
  powerUp,
}

/// Algo que la pantalla muestra flotando un momento ("+$25", "¡Se quemó!").
@freezed
abstract class EventoPartida with _$EventoPartida {
  const factory EventoPartida({
    required int id,
    required TipoEvento tipo,

    /// Dónde ocurrió, en la misma escala que `DisposicionCocina`.
    required double x,

    /// `true` = sobre la fila de clientes; `false` = en la cocina.
    @Default(false) bool enClientes,
    @Default(0) int valor,
    @Default(0.0) double edad,
  }) = _EventoPartida;

  factory EventoPartida.fromJson(Map<String, dynamic> json) =>
      _$EventoPartidaFromJson(json);
}

typedef Tramo = ({double inicio, double fin});

/// Dónde está cada cosa a lo ancho de la cocina (0 a 1). La pantalla dibuja
/// ahí cada estación y las reglas lo usan para poner los avisos flotantes
/// en el mismo lugar.
abstract final class DisposicionCocina {
  // Fila de atrás, sobre la barra.
  static const Tramo freidora = (inicio: 0, fin: .14);
  static const Tramo plancha = (inicio: .15, fin: .44);
  static const Tramo platos = (inicio: .45, fin: .765);
  static const Tramo bebidas = (inicio: .775, fin: 1);

  // Fila de enfrente, en la orilla de la barra.
  static const Tramo postres = (inicio: 0, fin: .12);
  static const Tramo carneCruda = (inicio: .13, fin: .31);
  static const Tramo verduras = (inicio: .32, fin: .73);
  static const Tramo salsas = (inicio: .74, fin: .905);
  static const Tramo basura = (inicio: .915, fin: 1);

  /// Charola de espera, sobre la ventanilla, arriba de los platos.
  static const Tramo charola = (inicio: .47, fin: .745);

  /// La plancha es una parrilla de 2 × 2.
  static const columnasPlancha = 2;

  /// Centro del lugar [i] de [n] repartidos en un tramo.
  static double centro(Tramo tramo, int i, int n) {
    final ancho = (tramo.fin - tramo.inicio) / n;
    return tramo.inicio + ancho * (i + .5);
  }

  static double medio(Tramo tramo) => (tramo.inicio + tramo.fin) / 2;

  static double lugarPlancha(int lugar) =>
      centro(plancha, lugar % columnasPlancha, columnasPlancha);

  static double plato(int plato, int platos) =>
      centro(DisposicionCocina.platos, plato, platos);

  /// Centro del ingrediente que se toca directo (carne cruda, verduras,
  /// salsas y postres).
  static double ingrediente(Ingrediente i, Nivel nivel) {
    if (i == Ingrediente.carne) return medio(carneCruda);
    for (final (tramo, lista) in [
      (verduras, nivel.verduras),
      (salsas, nivel.salsas),
      (postres, nivel.postres),
      (freidora, nivel.freidora),
      (bebidas, nivel.bebidas),
    ]) {
      final k = lista.indexOf(i);
      if (k >= 0) return centro(tramo, k, lista.length);
    }
    return .5;
  }

  /// Centro del lugar [lugar] de la fila de [lugares] clientes.
  static double cliente(int lugar, int lugares) =>
      centro((inicio: .02, fin: .98), lugar, lugares);
}

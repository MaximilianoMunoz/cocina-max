import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingrediente.dart';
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

    /// Escurridor junto a la freidora: papas y aros listos que nadie ha
    /// pedido todavía. Ahí ya no se queman.
    @Default(<Ingrediente>[]) List<Ingrediente> escurridor,

    /// Tabla de madera junto a las aguas: vasos llenos que esperan cliente
    /// (y dejan libre el vitrolero para llenar otro).
    @Default(<Ingrediente>[]) List<Ingrediente> charola,

    /// Tacos: segundos desde que se cortó el trompo (se dora solo; ya
    /// dorado, un toque le sirve carne a un plato y vuelve a empezar).
    @Default(99.0) double trompo,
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

  /// Carne cruda (a la plancha) o queso, verduras y salsas (al plato que
  /// le sirva).
  const factory AccionCocina.ingrediente(Ingrediente ingrediente) =
      AccionIngrediente;

  /// Tirar el plato seleccionado.
  const factory AccionCocina.basura() = AccionBasura;

  /// Si ya es justo lo que pidió su dueño (cada plato es del que lleva más
  /// tiempo esperando y le sirve), se le entrega; si no, el plato se
  /// selecciona.
  const factory AccionCocina.plato(int plato) = AccionPlato;

  /// Le entrega al cliente el plato que tiene su hamburguesa.
  const factory AccionCocina.cliente(int clienteId) = AccionCliente;

  /// Lo que está en ese lugar del escurridor, al cliente que lo pidió.
  const factory AccionCocina.escurridor(int lugar) = AccionEscurridor;

  /// El vaso de ese lugar de la charola de aguas, al cliente que lo pidió.
  const factory AccionCocina.charola(int lugar) = AccionCharola;

  /// Pegarle a la piñata: si está llena, empieza la Hora de fiesta.
  const factory AccionCocina.pinata() = AccionPinata;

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

    /// Qué pieza se ve en la cocina (1 a 3): comal, plancha de fonda o de
    /// lujo; cazo, freidora de acero o doble; jarras, vitroleros o
    /// despachador.
    @Default(1) int piezaPlancha,
    @Default(1) int piezaFreidora,
    @Default(1) int piezaAguas,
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
  escurridorLleno,
  charolaLlena,

  /// Nadie en la fila pidió eso (o ya se lo entregaron).
  nadieLoPidio,

  /// Se tocó la basura sin tener un plato seleccionado.
  eligePlato,

  /// Se tocó un plato que ya le serviría a otro, pero es del que lleva más
  /// tiempo esperando y le falta [EventoPartida.cosa].
  leFalta,
  powerUp,

  /// Algo pasó de un lugar a otro (la pantalla lo hace volar).
  movimiento,

  /// Se ganó una estrella a media partida ([EventoPartida.valor] = cuál).
  estrella,

  /// Se tocó el trompo antes de que se dorara otra vez.
  trompoCrudo,

  /// Se sacó de la plancha justo a tiempo ([EventoPartida.valor] = la
  /// propina extra).
  enSuPunto,

  /// Una entrega prendió picos de la piñata ([EventoPartida.valor] =
  /// cuántos): vuelan del cliente a la piñata.
  picos,

  /// La piñata quedó llena: ya se le puede pegar.
  pinataLlena,

  /// Se rompió la piñata: empieza la Hora de fiesta.
  fiesta,
}

/// Un lugar de la escena, sin pixeles: la pantalla decide dónde se dibuja.
@freezed
sealed class Ubicacion with _$Ubicacion {
  /// De donde se toma un ingrediente con un toque: carne cruda, tazones y
  /// salsas.
  const factory Ubicacion.fuente(Ingrediente ingrediente) = EnFuente;
  const factory Ubicacion.plancha(int lugar) = EnPlancha;
  const factory Ubicacion.plato(int plato) = EnPlato;
  const factory Ubicacion.freidora(int lugar) = EnFreidora;
  const factory Ubicacion.bebida(int lugar) = EnBebida;
  const factory Ubicacion.escurridor(int lugar) = EnEscurridor;
  const factory Ubicacion.charola(int lugar) = EnCharola;

  /// Frente al lugar [lugar] de la fila de clientes.
  const factory Ubicacion.cliente(int lugar) = EnCliente;
  const factory Ubicacion.basura() = EnBasura;

  /// La piñata que cuelga junto a las aguas.
  const factory Ubicacion.pinata() = EnPinata;

  /// El centro de la cocina (power-ups).
  const factory Ubicacion.cocina() = EnCocina;

  factory Ubicacion.fromJson(Map<String, dynamic> json) =>
      _$UbicacionFromJson(json);
}

/// Algo que la pantalla muestra flotando un momento ("+$25", "¡Se quemó!").
@freezed
abstract class EventoPartida with _$EventoPartida {
  const factory EventoPartida({
    required int id,
    required TipoEvento tipo,

    /// Dónde ocurrió (en un movimiento, de dónde salió).
    required Ubicacion donde,

    /// Movimiento: a dónde llegó.
    Ubicacion? hacia,

    /// Movimiento: qué se movió ([punto] = qué tan cocido), o la hamburguesa
    /// entera en [pila] (de arriba hacia abajo).
    Ingrediente? cosa,
    double? punto,
    @Default(<Ingrediente>[]) List<Ingrediente> pila,
    @Default(0) int valor,
    @Default(0.0) double edad,
  }) = _EventoPartida;

  factory EventoPartida.fromJson(Map<String, dynamic> json) =>
      _$EventoPartidaFromJson(json);
}

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/arte_comun.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_cocina.dart';
import '../../../../shared/presentation/arte/svg_equipo.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../../shared/presentation/arte/svg_pastor.dart';
import '../../domain/cocina.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../textos_partida.dart';

// ---------------------------------------------------------------------------
// Piezas comunes
// ---------------------------------------------------------------------------

/// Zona de toque de al menos 48 × 48 que se hunde un poco al tocarla. Lo
/// que hace pasa al bajar el dedo, sin esperar a que se levante: así la
/// cocina responde al instante (2026-12-15).
class Tocable extends StatefulWidget {
  const Tocable({
    super.key,
    required this.etiqueta,
    required this.alTocar,
    required this.child,
  });

  final String etiqueta;
  final VoidCallback alTocar;
  final Widget child;

  @override
  State<Tocable> createState() => _TocableState();
}

class _TocableState extends State<Tocable> {
  // Estado visual del gesto, no de la app: no va en un provider.
  bool _hundido = false;

  void _hundir(bool valor) {
    if (_hundido != valor) setState(() => _hundido = valor);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.etiqueta,
      onTap: widget.alTocar,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTapDown: (_) {
          _hundir(true);
          widget.alTocar();
        },
        onTapUp: (_) => _hundir(false),
        onTapCancel: () => _hundir(false),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: AnimatedScale(
            scale: _hundido ? .92 : 1,
            duration: const Duration(milliseconds: 90),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Aro alrededor de lo que está en la plancha: se cierra en verde mientras
/// se dora, es dorado mientras está en su punto, verde completo cuando está
/// listo y se vacía en naranja cuando se está quemando.
class AroDeCoccion extends CustomPainter {
  const AroDeCoccion({
    required this.avance,
    required this.color,
    this.grosor = 5,
  });

  /// De 0 a 1.
  final double avance;
  final Color color;
  final double grosor;

  static const verde = Color(0xFF8EE04A);
  static const dorado = Color(0xFFFFD53D);
  static const naranja = Color(0xFFFF7A1F);

  @override
  void paint(Canvas canvas, Size size) {
    final r = Offset.zero & size;
    final trazo = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawOval(
        r,
        trazo
          ..color = const Color(0x801A0A05)
          ..strokeWidth = grosor * 1.5,
      )
      ..drawArc(
        r,
        -math.pi / 2,
        math.pi * 2 * avance.clamp(0.0, 1.0),
        false,
        trazo
          ..color = color
          ..strokeWidth = grosor,
      );
  }

  @override
  bool shouldRepaint(AroDeCoccion old) =>
      old.avance != avance || old.color != color || old.grosor != grosor;
}

/// Lo que está en la plancha con su aro, el resplandor de "¡En su punto!",
/// vapor mientras se cocina y humo cuando se quema.
class EnLaPlancha extends StatelessWidget {
  const EnLaPlancha({super.key, required this.coccion, required this.tam});

  final Coccion coccion;

  /// Lado del dibujo (64×64) de lo que se cocina.
  final double tam;

  @override
  Widget build(BuildContext context) {
    final estado = ReglasCocina.estado(coccion);
    final justo = ReglasCocina.enSuPunto(coccion);
    final (avance, color) = switch (estado) {
      EstadoCoccion.crudo || EstadoCoccion.cocinando => (
        ReglasCocina.progreso(coccion),
        AroDeCoccion.verde,
      ),
      EstadoCoccion.listo => (
        1.0,
        justo ? AroDeCoccion.dorado : AroDeCoccion.verde,
      ),
      EstadoCoccion.quemandose => (
        ReglasCocina.margenQuemado(coccion),
        AroDeCoccion.naranja,
      ),
      EstadoCoccion.quemado => (0.0, AroDeCoccion.naranja),
    };
    final aro = Size(tam * 1.05, tam * .53);
    return SizedBox.square(
      dimension: tam,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: const Alignment(0, .1),
        children: [
          if (justo)
            Positioned(
              left: -tam * .32,
              right: -tam * .32,
              top: -tam * .02,
              height: tam * 1.1,
              child: SvgPicture.string(svgResplandor, fit: BoxFit.fill),
            ),
          if (estado != EstadoCoccion.quemado)
            CustomPaint(
              size: aro,
              painter: AroDeCoccion(
                avance: avance,
                color: color,
                grosor: tam * (justo ? .078 : .062),
              ),
            ),
          IngredienteIcono(
            ingrediente: coccion.ingrediente,
            punto: ReglasCocina.punto(coccion),
            tam: tam,
          ),
          if (estado == EstadoCoccion.cocinando)
            Positioned(
              left: tam * .27,
              top: -tam * .16,
              child: Vapor(tam: tam * .46),
            ),
          if (estado == EstadoCoccion.quemandose ||
              estado == EstadoCoccion.quemado)
            Positioned(
              left: tam * .3,
              top: tam * .02,
              child: Humo(tam: tam * .4),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fila de atrás
// ---------------------------------------------------------------------------

/// La plancha con el arte de su pieza (comal, de fonda o de lujo) y lo que
/// se cocina encima, cada cosa en su lugar del dibujo. Cada lugar se toca
/// en todo su cuarto de la estación. El 4.º lugar lleva candado hasta tener
/// la plancha de lujo.
class Plancha extends StatelessWidget {
  const Plancha({
    super.key,
    required this.lugares,
    required this.e,
    required this.alTocar,
    this.ocultar = const {},
    this.pieza = 1,
  });

  final List<Coccion?> lugares;
  final double e;
  final void Function(int lugar) alTocar;

  /// Lugares a los que todavía va volando una carne: se dibujan vacíos
  /// hasta que llega.
  final Set<int> ocultar;

  /// 1 comal, 2 plancha de fonda, 3 plancha de lujo.
  final int pieza;

  static final _arte = <(int, double), String>{};

  /// Tamaño (en unidades del dibujo) de lo que se cocina.
  static const _tamCarne = 76.0;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Plancha',
      container: true,
      child: LayoutBuilder(
        builder: (context, caja) {
          // El dibujo toma el ancho que mejor llena su lugar.
          final ancho = anchoPlanchaPara(caja.maxWidth, caja.maxHeight);
          const alto = 150.0;
          final puntos = lugaresPlancha(ancho);
          return FittedBox(
            child: SizedBox(
              width: ancho,
              height: alto,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: SvgPicture.string(
                      _arte.putIfAbsent((
                        pieza,
                        ancho,
                      ), () => svgPlancha(pieza, ancho: ancho)),
                    ),
                  ),
                  for (var i = 0; i < ReglasCocina.lugaresParrilla; i++)
                    Positioned(
                      left: i.isEven ? 0 : ancho / 2,
                      top: i < 2 ? 0 : alto / 2,
                      width: ancho / 2,
                      height: alto / 2,
                      child: _LugarParrilla(
                        lugar: i,
                        centro:
                            puntos[i] -
                            Offset(
                              i.isEven ? 0 : ancho / 2,
                              i < 2 ? 0 : alto / 2,
                            ),
                        tam: _tamCarne * (i < 2 ? .96 : 1),
                        coccion: i < lugares.length && !ocultar.contains(i)
                            ? lugares[i]
                            : null,
                        cerrado: i >= lugares.length,
                        alTocar: alTocar,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LugarParrilla extends StatelessWidget {
  const _LugarParrilla({
    required this.lugar,
    required this.centro,
    required this.tam,
    required this.coccion,
    required this.cerrado,
    required this.alTocar,
  });

  final int lugar;

  /// Dónde va la carne dentro de este cuarto de la plancha.
  final Offset centro;
  final double tam;
  final Coccion? coccion;
  final bool cerrado;
  final void Function(int lugar) alTocar;

  static String _como(Coccion c) => ReglasCocina.enSuPunto(c)
      ? 'en su punto'
      : switch (ReglasCocina.estado(c)) {
          EstadoCoccion.crudo || EstadoCoccion.cocinando => 'dorándose',
          EstadoCoccion.listo => 'lista',
          EstadoCoccion.quemandose => 'quemándose',
          EstadoCoccion.quemado => 'quemada',
        };

  @override
  Widget build(BuildContext context) {
    if (cerrado) {
      return Semantics(
        label:
            'Lugar ${lugar + 1} de la plancha, se abre con la plancha de lujo',
        child: Stack(
          children: [
            Positioned(
              left: centro.dx - 12,
              top: centro.dy - 12,
              child: Icon(
                Icons.lock_rounded,
                size: 24,
                color: CocinaColores.cremaTortilla.withValues(alpha: .5),
              ),
            ),
          ],
        ),
      );
    }
    final c = coccion;
    return Tocable(
      etiqueta: c == null
          ? 'Lugar ${lugar + 1} de la plancha, vacío'
          : '${c.ingrediente.nombre} en el lugar ${lugar + 1}, ${_como(c)}',
      alTocar: () => alTocar(lugar),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (c != null)
            Positioned(
              left: centro.dx - tam / 2,
              top: centro.dy - tam * .55,
              child: Aparece(
                child: EnLaPlancha(coccion: c, tam: tam),
              ),
            ),
        ],
      ),
    );
  }
}

/// Vitroleros de aguas frescas con su vaso abajo, que se llena con el
/// tiempo.
class Bebidas extends StatelessWidget {
  const Bebidas({
    super.key,
    required this.vasos,
    required this.bebidas,
    required this.e,
    required this.alTocar,
    this.pieza = 1,
  });

  final List<Coccion?> vasos;
  final List<Ingrediente> bebidas;
  final double e;
  final void Function(int lugar) alTocar;

  /// 1 jarras de barro, 2 vitroleros, 3 despachador con hielo.
  final int pieza;

  static Color colorDe(Ingrediente bebida) => switch (bebida) {
    Ingrediente.horchata => const Color(0xFFFFF3D6),
    Ingrediente.jamaica => const Color(0xFFD8357A),
    _ => const Color(0xFF7A3E1C),
  };

  static final _arte = <(int, String, double), String>{};

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Aguas frescas',
      container: true,
      child: LayoutBuilder(
        builder: (context, caja) {
          final ancho = anchoAguasPara(caja.maxWidth, caja.maxHeight);
          final aguas = [for (final b in bebidas) b.name];
          final n = bebidas.isEmpty ? 1 : bebidas.length;
          return FittedBox(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              width: ancho,
              height: 150,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: SvgPicture.string(
                      _arte.putIfAbsent((
                        pieza,
                        aguas.join(),
                        ancho,
                      ), () => svgEstacionAguas(pieza, aguas, ancho: ancho)),
                    ),
                  ),
                  for (var i = 0; i < bebidas.length; i++)
                    Positioned(
                      left: ancho / n * i,
                      top: 0,
                      width: ancho / n,
                      height: 150,
                      child: Tocable(
                        etiqueta: bebidas[i].nombre,
                        alTocar: () => alTocar(i),
                        child: _Vaso(
                          bebida: bebidas[i],
                          vaso: i < vasos.length ? vasos[i] : null,
                          centro:
                              vasoDeAguas(ancho, n, i) -
                              Offset(ancho / n * i, 0),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// El vaso bajo su recipiente: se llena solo y, lleno, se palomea.
class _Vaso extends StatelessWidget {
  const _Vaso({required this.bebida, required this.vaso, required this.centro});

  final Ingrediente bebida;
  final Coccion? vaso;
  final Offset centro;

  /// En las unidades del dibujo de la estación (150 de alto).
  static const _tam = 60.0;

  @override
  Widget build(BuildContext context) {
    final v = vaso;
    final lleno = v == null ? 0.0 : ReglasCocina.progreso(v);
    final lista = v != null && ReglasCocina.estado(v) == EstadoCoccion.listo;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: centro.dx - _tam / 2,
          top: centro.dy - _tam / 2,
          child: SizedBox.square(
            dimension: _tam,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Opacity(
                  opacity: v == null ? .45 : 1,
                  child: IngredienteIcono(
                    ingrediente: bebida,
                    llenado: lleno,
                    tam: _tam,
                  ),
                ),
                // El chorrito, de la llave a donde va el agua.
                if (v != null && !lista)
                  Positioned(
                    left: _tam / 2 - 1.5,
                    top: _tam * .3,
                    width: 3,
                    height: _tam * (.57 - .52 * lleno).clamp(.02, 1.0),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Bebidas.colorDe(bebida),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                if (lista)
                  const Positioned(
                    right: -_tam * .12,
                    top: -_tam * .05,
                    child: Palomita(tam: _tam * .38),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Fila de enfrente
// ---------------------------------------------------------------------------

/// Charola metida en la barra: de acero o de madera, con su hueco adentro y
/// sombra suave.
class Bandeja extends StatelessWidget {
  const Bandeja({
    super.key,
    required this.e,
    required this.child,
    this.madera = false,
  });

  final double e;
  final bool madera;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    margin: EdgeInsets.symmetric(vertical: 4 * e),
    padding: EdgeInsets.all(5.5 * e),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: madera
            ? const [Color(0xFFC57E45), Color(0xFFA0602E), Color(0xFF84481D)]
            : const [Color(0xFFF7FBFC), Color(0xFFC6D2D8), Color(0xFF8696A0)],
      ),
      borderRadius: BorderRadius.circular(13 * e),
      border: Border.all(
        color: madera ? const Color(0xFF4E250D) : const Color(0xFF4B5C66),
        width: 1.7 * e,
      ),
      boxShadow: [
        BoxShadow(
          color: const Color(0x591A0A05),
          blurRadius: 7 * e,
          offset: Offset(0, 4 * e),
        ),
      ],
    ),
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, .25, 1],
          colors: madera
              ? const [Color(0xFF5A2C10), Color(0xFF7E4319), Color(0xFF8A4B1E)]
              : const [Color(0xFF6F7F89), Color(0xFFA9B7BF), Color(0xFFC9D4DA)],
        ),
        borderRadius: BorderRadius.circular(9 * e),
      ),
      child: child,
    ),
  );
}

/// Sombra ovalada bajo lo que está apoyado.
class SombraPiso extends StatelessWidget {
  const SombraPiso({super.key, required this.ancho, this.opacidad = .42});

  final double ancho;
  final double opacidad;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Container(
      width: ancho,
      height: ancho * .26,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.elliptical(ancho / 2, ancho * .13),
        ),
        gradient: RadialGradient(
          radius: .5,
          transform: const _Aplastar(.26),
          colors: [
            Color.fromRGBO(26, 10, 5, opacidad),
            const Color(0x001A0A05),
          ],
        ),
      ),
    ),
  );
}

/// Aplasta un degradado redondo para que llene un óvalo.
class _Aplastar extends GradientTransform {
  const _Aplastar(this.alto);

  /// Alto entre ancho del óvalo.
  final double alto;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    // El degradado usa el lado corto: se estira a lo ancho.
    final c = bounds.center;
    return Matrix4.identity()
      ..translateByDouble(c.dx, c.dy, 0, 1)
      ..scaleByDouble(1 / alto, 1, 1, 1)
      ..translateByDouble(-c.dx, -c.dy, 0, 1);
  }
}

/// Charola de acero con carne cruda: un toque la pone en la plancha.
class CarneCruda extends StatelessWidget {
  const CarneCruda({
    super.key,
    required this.e,
    required this.alTocar,
    this.ingrediente = Ingrediente.carne,
  });

  final double e;
  final VoidCallback alTocar;

  /// Lo que se toma de aquí para la plancha: carne, salchichas o
  /// tortillas (del tortillero, al comal).
  final Ingrediente ingrediente;

  static final _tortillero = documento('0 0 64 64', cuerpoTortillero());

  @override
  Widget build(BuildContext context) {
    return Tocable(
      etiqueta: '${ingrediente.nombre}: a la plancha',
      alTocar: alTocar,
      child: Bandeja(
        e: e,
        child: LayoutBuilder(
          builder: (context, caja) {
            final tam = math.min(caja.maxHeight * 1.02, caja.maxWidth * .56);
            return Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  bottom: caja.maxHeight * .1,
                  child: SombraPiso(ancho: caja.maxWidth * .82),
                ),
                if (ingrediente == Ingrediente.tortilla)
                  SvgPicture.string(
                    _tortillero,
                    width: tam * 1.05,
                    height: tam * 1.05,
                  )
                else
                  for (final (dx, dy) in const [
                    (-.36, -.12),
                    (.36, -.12),
                    (0.0, .06),
                  ])
                    Transform.translate(
                      offset: Offset(dx * tam, dy * tam),
                      child: IngredienteIcono(
                        ingrediente: ingrediente,
                        punto: 0,
                        tam: tam,
                      ),
                    ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Bote de basura: tira el plato seleccionado. Cuando hay uno, la tapa se
/// abre y se pone roja.
class Basura extends StatelessWidget {
  const Basura({
    super.key,
    required this.hayPlato,
    required this.e,
    required this.alTocar,
  });

  final bool hayPlato;
  final double e;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Tocable(
      etiqueta: hayPlato
          ? 'Basura: tirar el plato seleccionado'
          : 'Basura (primero toca un plato)',
      alTocar: alTocar,
      child: LayoutBuilder(
        builder: (context, caja) {
          final alto = math.min(caja.maxHeight * .88, caja.maxWidth * 1.42);
          final ancho = alto * 60 / 76;
          return Center(
            child: SizedBox(
              width: ancho,
              height: alto,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(child: SvgPicture.string(svgBote)),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    height: alto * 16 / 76,
                    child: AnimatedRotation(
                      turns: hayPlato ? -.055 : 0,
                      alignment: Alignment.bottomLeft,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutBack,
                      child: SvgPicture.string(svgTapaBote(roja: hayPlato)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Hace crecer a su hijo con un rebote la primera vez que aparece (lo que
/// acaba de caer en la parrilla, en un plato o en una charola).
class Aparece extends StatelessWidget {
  const Aparece({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: .55, end: 1),
    duration: const Duration(milliseconds: 260),
    curve: Curves.easeOutBack,
    builder: (context, escala, child) =>
        Transform.scale(scale: escala, child: child),
    child: child,
  );
}

// ---------------------------------------------------------------------------
// Freidora
// ---------------------------------------------------------------------------

/// La freidora vista de arriba con el arte de su pieza (cazo de cobre, de
/// acero o de lujo) y su tina: lo que se fríe se ve adentro, cada vez más
/// dorado, y el aceite burbujea. Se toca en toda la estación. En cada nivel
/// se fríe una sola cosa (papas o aros).
class Freidora extends StatelessWidget {
  const Freidora({
    super.key,
    required this.canastillas,
    required this.ingredientes,
    required this.e,
    required this.alTocar,
    this.pieza = 1,
  });

  final List<Coccion?> canastillas;
  final List<Ingrediente> ingredientes;
  final double e;
  final void Function(int lugar) alTocar;

  /// 1 cazo de cobre, 2 freidora de acero, 3 freidora de lujo.
  final int pieza;

  static final _arte = <int, String>{};

  @override
  Widget build(BuildContext context) {
    if (ingredientes.isEmpty) return const SizedBox.shrink();
    const tam = tamanoFreidora;
    return Semantics(
      label: 'Freidora',
      container: true,
      // Solo se ve la parte de arriba, del mismo alto que la plancha y las
      // aguas, asentada en la barra.
      child: FittedBox(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: tam.width,
          height: tam.height,
          child: Tocable(
            etiqueta: ingredientes.first.nombre,
            alTocar: () => alTocar(0),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: SvgPicture.string(
                    _arte.putIfAbsent(pieza, () => svgFreidora(pieza)),
                  ),
                ),
                Positioned.fromRect(
                  rect: tinaFreidora(pieza),
                  child: _Tina(
                    coccion: canastillas.firstOrNull,
                    enCazo: pieza <= 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Lo que pasa en la tina: la canastilla (en el cazo, lo que se fríe flota
/// solo), las burbujas mientras se fríe, vapor, humo y el relojito.
class _Tina extends StatelessWidget {
  const _Tina({required this.coccion, required this.enCazo});

  final Coccion? coccion;
  final bool enCazo;

  @override
  Widget build(BuildContext context) {
    final c = coccion;
    final estado = c == null ? null : ReglasCocina.estado(c);
    final friendo =
        estado == EstadoCoccion.cocinando ||
        estado == EstadoCoccion.listo ||
        estado == EstadoCoccion.quemandose;
    return LayoutBuilder(
      builder: (context, caja) {
        final w = caja.maxWidth;
        final h = caja.maxHeight;
        const reloj = 25.0;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (!enCazo || c != null)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutBack,
                left: 0,
                right: 0,
                // Vacía, cuelga un poco más arriba.
                top: c == null ? -h * .12 : 0,
                height: h,
                child: SvgPicture.string(
                  svgCanastilla(
                    c?.ingrediente,
                    c == null ? 0 : ReglasCocina.punto(c),
                    enCazo: enCazo,
                  ),
                  allowDrawingOutsideViewBox: true,
                ),
              ),
            if (friendo)
              Positioned(
                left: w * .08,
                right: w * .08,
                bottom: h * .04,
                height: h * .5,
                child: const IgnorePointer(child: Burbujas()),
              ),
            if (estado == EstadoCoccion.cocinando)
              Positioned(
                left: w * .25,
                top: -h * .3,
                child: Vapor(tam: w * .5),
              ),
            if (estado == EstadoCoccion.quemandose ||
                estado == EstadoCoccion.quemado)
              Positioned(
                left: w * .28,
                top: -h * .1,
                child: Humo(tam: w * .45),
              ),
            if (c != null &&
                estado != EstadoCoccion.crudo &&
                estado != EstadoCoccion.quemado)
              Positioned(
                right: -reloj * .35,
                top: -reloj * .4,
                child: RelojCoccion(
                  estado: estado!,
                  avance: estado == EstadoCoccion.quemandose
                      ? ReglasCocina.margenQuemado(c)
                      : ReglasCocina.progreso(c),
                  tam: reloj,
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Burbujas de aceite que suben y revientan.
class Burbujas extends StatefulWidget {
  const Burbujas({super.key});

  @override
  State<Burbujas> createState() => _BurbujasState();
}

class _BurbujasState extends State<Burbujas>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _PintaBurbujas(_c), size: Size.infinite);
}

class _PintaBurbujas extends CustomPainter {
  _PintaBurbujas(this.t) : super(repaint: t);

  final Animation<double> t;

  @override
  void paint(Canvas canvas, Size size) {
    final brillo = Paint()..color = const Color(0xD9FFF8CF);
    for (var k = 0; k < 7; k++) {
      final fase = (t.value + k * .37) % 1;
      final x = size.width * ((k * .29 + .08) % 1);
      final y = size.height * (1 - fase);
      final r = size.width * (.035 + .02 * (k % 3)) * (1 - fase * .4);
      canvas.drawCircle(Offset(x, y), r, brillo);
    }
  }

  @override
  bool shouldRepaint(_PintaBurbujas old) => false;
}

// ---------------------------------------------------------------------------
// Lugares de espera
// ---------------------------------------------------------------------------

/// Escurridor de acero junto a la freidora: las papas y los aros listos que
/// nadie ha pedido esperan aquí en su cono, sin quemarse.
class Escurridor extends StatelessWidget {
  const Escurridor({
    super.key,
    required this.cosas,
    required this.e,
    required this.alTocar,
    this.ocultar = const {},
  });

  final List<Ingrediente> cosas;
  final double e;
  final void Function(int lugar) alTocar;
  final Set<int> ocultar;

  @override
  Widget build(BuildContext context) => _LugaresDeEspera(
    nombre: 'Escurridor',
    cosas: cosas,
    lugares: ReglasCocina.lugaresEscurridor,
    e: e,
    alTocar: alTocar,
    ocultar: ocultar,
  );
}

/// Tabla de madera junto a las aguas: los vasos llenos esperan aquí en su
/// posavasos.
class CharolaAguas extends StatelessWidget {
  const CharolaAguas({
    super.key,
    required this.cosas,
    required this.e,
    required this.alTocar,
    this.ocultar = const {},
  });

  final List<Ingrediente> cosas;
  final double e;
  final void Function(int lugar) alTocar;
  final Set<int> ocultar;

  @override
  Widget build(BuildContext context) => _LugaresDeEspera(
    nombre: 'Charola de aguas',
    cosas: cosas,
    lugares: ReglasCocina.lugaresCharola,
    e: e,
    alTocar: alTocar,
    ocultar: ocultar,
    madera: true,
  );
}

class _LugaresDeEspera extends StatelessWidget {
  const _LugaresDeEspera({
    required this.nombre,
    required this.cosas,
    required this.lugares,
    required this.e,
    required this.alTocar,
    required this.ocultar,
    this.madera = false,
  });

  final String nombre;
  final List<Ingrediente> cosas;
  final int lugares;
  final double e;
  final void Function(int lugar) alTocar;
  final Set<int> ocultar;
  final bool madera;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: nombre,
      container: true,
      child: Bandeja(
        e: e,
        madera: madera,
        child: Row(
          children: [
            for (var i = 0; i < lugares; i++)
              Expanded(
                child: LayoutBuilder(
                  builder: (context, caja) {
                    final tam = math.min(
                      caja.maxHeight * 1.02,
                      caja.maxWidth * 1.14,
                    );
                    final sombra = Positioned(
                      bottom: caja.maxHeight * .06,
                      child: SombraPiso(
                        ancho: caja.maxWidth * .82,
                        opacidad: madera ? .6 : .4,
                      ),
                    );
                    final cosa = i < cosas.length && !ocultar.contains(i)
                        ? cosas[i]
                        : null;
                    if (cosa == null) {
                      return Stack(
                        alignment: Alignment.center,
                        children: [sombra],
                      );
                    }
                    return Tocable(
                      etiqueta: '${cosa.nombre}, esperando cliente',
                      alTocar: () => alTocar(i),
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          sombra,
                          Aparece(
                            child: IngredienteIcono(
                              ingrediente: cosa,
                              tam: tam,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fila de enfrente
// ---------------------------------------------------------------------------

/// Tazones de talavera (queso y verduras) y botellas de salsa, en una fila
/// debajo de los platos. Un toque lo pone en el plato que le sirva.
class Tazones extends StatelessWidget {
  const Tazones({
    super.key,
    required this.ingredientes,
    required this.e,
    required this.alTocar,
  });

  final List<Ingrediente> ingredientes;
  final double e;
  final void Function(Ingrediente ingrediente) alTocar;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final i in ingredientes)
          Expanded(
            child: Tocable(
              etiqueta: i.nombre,
              alTocar: () => alTocar(i),
              child: LayoutBuilder(
                builder: (context, caja) {
                  final salsa = i.estacion == Estacion.salsas;
                  final tam = salsa
                      ? math.min(caja.maxHeight * .98, caja.maxWidth * 1.15)
                      : math.min(caja.maxHeight * .9, caja.maxWidth * .98);
                  return Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        bottom: caja.maxHeight * .01,
                        child: SombraPiso(ancho: tam * (salsa ? .7 : 1.08)),
                      ),
                      if (!salsa)
                        SvgPicture.string(svgTazon, width: tam, height: tam),
                      IngredienteIcono(
                        ingrediente: i,
                        tam: salsa ? tam : tam * .7,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Decoración
// ---------------------------------------------------------------------------

/// Maceta de talavera con un nopal, para los huecos de la barra.
class Maceta extends StatelessWidget {
  const Maceta({super.key, required this.alto});

  final double alto;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: SvgPicture.string(svgMaceta, width: alto * .7, height: alto),
  );
}

/// El trompo de los tacos con su quemador: se dora solo (relojito) y,
/// dorado (palomita), un toque sirve carne al pastor a un plato.
class Trompo extends StatelessWidget {
  const Trompo({
    super.key,
    required this.dorado,
    required this.e,
    required this.alTocar,
  });

  /// De 0 (recién cortado) a 1 (listo para cortar).
  final double dorado;
  final double e;
  final VoidCallback alTocar;

  static final _cache = <int, String>{};

  @override
  Widget build(BuildContext context) {
    // Pocos dibujos distintos: el dorado va de diez en diez.
    final paso = (dorado * 10).round();
    final svg = _cache.putIfAbsent(
      paso,
      () => svgTrompo(.35 + .65 * paso / 10, giro: paso / 10),
    );
    final listo = dorado >= 1;
    return Tocable(
      etiqueta: listo
          ? 'Trompo: listo para cortar'
          : 'Trompo: todavía se está dorando',
      alTocar: alTocar,
      child: LayoutBuilder(
        builder: (context, caja) {
          final alto = caja.maxHeight;
          final ancho = math.min(caja.maxWidth, alto * 100 / 140);
          final reloj = 26 * e;
          return Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: ancho,
                height: ancho * 140 / 100,
                child: SvgPicture.string(svg),
              ),
              Positioned(
                right: (caja.maxWidth - ancho) / 2,
                top: alto * .12,
                child: listo
                    ? Palomita(tam: reloj)
                    : RelojCoccion(
                        estado: EstadoCoccion.cocinando,
                        avance: dorado,
                        tam: reloj,
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

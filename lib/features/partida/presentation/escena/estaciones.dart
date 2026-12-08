import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/arte_comun.dart';
import '../../../../shared/presentation/arte/svg_equipo.dart';
import '../../../../shared/presentation/arte/svg_pastor.dart';
import '../../domain/cocina.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../textos_partida.dart';

// ---------------------------------------------------------------------------
// Piezas comunes
// ---------------------------------------------------------------------------

/// Zona de toque de al menos 48 × 48 que se hunde un poco al tocarla.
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
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _hundir(true),
        onTapUp: (_) => _hundir(false),
        onTapCancel: () => _hundir(false),
        onTap: widget.alTocar,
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

/// Lo que se está cocinando, con su relojito en la esquina, vapor mientras
/// se cocina y humo cuando se quema.
class EnLaLumbre extends StatelessWidget {
  const EnLaLumbre({super.key, required this.coccion, required this.tam});

  final Coccion coccion;
  final double tam;

  @override
  Widget build(BuildContext context) {
    final estado = ReglasCocina.estado(coccion);
    final avance = estado == EstadoCoccion.quemandose
        ? ReglasCocina.margenQuemado(coccion)
        : ReglasCocina.progreso(coccion);
    final reloj = tam * .34;
    return SizedBox.square(
      dimension: tam,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (estado == EstadoCoccion.listo)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: CocinaColores.verdeAguacate.withValues(alpha: .55),
                      blurRadius: tam * .25,
                    ),
                  ],
                ),
              ),
            ),
          IngredienteIcono(
            ingrediente: coccion.ingrediente,
            punto: ReglasCocina.punto(coccion),
            tam: tam,
          ),
          if (estado == EstadoCoccion.cocinando ||
              estado == EstadoCoccion.listo)
            Positioned(
              left: tam * .25,
              top: -tam * .3,
              child: Vapor(tam: tam * .5),
            ),
          if (estado == EstadoCoccion.quemandose ||
              estado == EstadoCoccion.quemado)
            Positioned(
              left: tam * .3,
              top: -tam * .05,
              child: Humo(tam: tam * .4),
            ),
          if (estado != EstadoCoccion.crudo && estado != EstadoCoccion.quemado)
            Positioned(
              right: -reloj * .2,
              top: tam * .02,
              child: RelojCoccion(estado: estado, avance: avance, tam: reloj),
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
/// en todo su cuarto de la estación (aunque la carne se vea más chica). El
/// 4.º lugar lleva candado hasta tener la plancha de lujo.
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
  static const _tamCarne = 62.0;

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
                        tam: _tamCarne * (i < 2 ? .92 : 1),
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

  @override
  Widget build(BuildContext context) {
    if (cerrado) {
      return Semantics(
        label:
            'Lugar ${lugar + 1} de la plancha, se abre con la plancha de lujo',
        child: Stack(
          children: [
            Positioned(
              left: centro.dx - 11,
              top: centro.dy - 11,
              child: Icon(
                Icons.lock_rounded,
                size: 22,
                color: CocinaColores.cremaTortilla.withValues(alpha: .6),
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
          : 'Carne en el lugar ${lugar + 1}',
      alTocar: () => alTocar(lugar),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (c != null)
            Positioned(
              left: centro.dx - tam / 2,
              top: centro.dy - tam * .56,
              child: Aparece(
                child: EnLaLumbre(coccion: c, tam: tam),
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
    Ingrediente.horchata => const Color(0xFFF3E9D2),
    Ingrediente.jamaica => const Color(0xFFB0245A),
    _ => const Color(0xFF6A3418),
  };

  static String hexDe(Ingrediente bebida) => switch (bebida) {
    Ingrediente.horchata => '#F3E9D2',
    Ingrediente.jamaica => '#B0245A',
    _ => '#6A3418',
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
          final colores = [for (final b in bebidas) hexDe(b)];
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
                        colores.join(),
                        ancho,
                      ), () => svgEstacionAguas(pieza, colores, ancho: ancho)),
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

  static const _tam = 46.0;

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
      child: LayoutBuilder(
        builder: (context, caja) {
          final tam = (caja.maxHeight * .8).clamp(0.0, caja.maxWidth * .4);
          return Container(
            margin: EdgeInsets.symmetric(vertical: 4 * e),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFE3EAEE), Color(0xFFAEBBC2)],
              ),
              borderRadius: BorderRadius.circular(12 * e),
              border: Border.all(color: CocinaColores.tintaMole, width: 3),
              boxShadow: const [
                BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (ingrediente == Ingrediente.tortilla)
                  SvgPicture.string(
                    _tortillero,
                    width: tam * 1.3,
                    height: tam * 1.3,
                  )
                else
                  for (final dx in const [-.5, .5, 0.0])
                    Transform.translate(
                      offset: Offset(dx * tam * .9, -dx.abs() * tam * .1),
                      child: IngredienteIcono(
                        ingrediente: ingrediente,
                        punto: 0,
                        tam: tam,
                      ),
                    ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Bote de basura: tira el plato seleccionado. Late cuando hay uno.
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
    final bote = LayoutBuilder(
      builder: (context, caja) {
        final ancho = (caja.maxWidth * .8).clamp(0.0, caja.maxHeight * .7);
        return Center(
          child: SizedBox(
            width: ancho,
            height: ancho * 1.25,
            child: Column(
              children: [
                Container(
                  height: ancho * .26,
                  decoration: BoxDecoration(
                    color: hayPlato
                        ? CocinaColores.rojoJitomate
                        : CocinaColores.verdeAguacate,
                    borderRadius: BorderRadius.circular(6 * e),
                    border: Border.all(
                      color: CocinaColores.tintaMole,
                      width: 2.5,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: ancho * .06),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFAEBBC2), Color(0xFF7E8A91)],
                      ),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(8 * e),
                      ),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 2.5,
                      ),
                    ),
                    child: Icon(
                      Icons.delete_rounded,
                      size: ancho * .5,
                      color: CocinaColores.tintaMole.withValues(alpha: .55),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    return Tocable(
      etiqueta: hayPlato
          ? 'Basura: tirar el plato seleccionado'
          : 'Basura (primero toca un plato)',
      alTocar: alTocar,
      child: Parpadeo(activo: hayPlato, child: bote),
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

/// Freidora de acero: una tina de aceite por cada cosa que se fríe, con su
/// canastilla de alambre. Las papas o los aros se ven adentro, cada vez más
/// dorados, y el aceite burbujea mientras se fríen.
/// La freidora con el arte de su pieza (cazo de cobre, de acero o doble),
/// una tina por cada cosa que se fríe en el nivel. Cada tina se toca en
/// toda su mitad de la estación.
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

  /// 1 cazo de cobre, 2 freidora de acero, 3 freidora doble.
  final int pieza;

  static final _arte = <(int, int), String>{};

  @override
  Widget build(BuildContext context) {
    final n = ingredientes.length.clamp(1, 2);
    final tam = tamanoFreidoraArriba(n);
    final ancho = tam.width;
    return Semantics(
      label: 'Freidora',
      container: true,
      // Solo se ve la parte de arriba (las tinas), asentada en la barra.
      child: FittedBox(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: ancho,
          height: tam.height,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: SvgPicture.string(
                  _arte.putIfAbsent((
                    pieza,
                    n,
                  ), () => svgFreidoraArriba(pieza, tinas: n)),
                ),
              ),
              for (var i = 0; i < ingredientes.length && i < 2; i++)
                Positioned(
                  left: ancho / n * i,
                  top: 0,
                  width: ancho / n,
                  height: tam.height,
                  child: Tocable(
                    etiqueta: ingredientes[i].nombre,
                    alTocar: () => alTocar(i),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fromRect(
                          rect: tinaArriba(
                            pieza,
                            n,
                            i,
                          ).shift(Offset(-ancho / n * i, 0)),
                          child: _Tina(
                            coccion: i < canastillas.length
                                ? canastillas[i]
                                : null,
                            ingrediente: ingredientes[i],
                            enCazo: pieza <= 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Lo que pasa en una tina: la canastilla (en el cazo, lo que se fríe
/// flota solo), las burbujas mientras se fríe, vapor, humo y el relojito.
class _Tina extends StatelessWidget {
  const _Tina({
    required this.coccion,
    required this.ingrediente,
    required this.enCazo,
  });

  final Coccion? coccion;
  final Ingrediente ingrediente;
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
        const reloj = 22.0;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (friendo)
              Positioned(
                left: w * .1,
                right: w * .1,
                bottom: 0,
                height: h * .45,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: const Burbujas(),
                ),
              ),
            if (!enCazo || c != null)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutBack,
                left: w * .02,
                right: w * .02,
                top: c == null ? -h * .3 : h * .02,
                height: h * .95,
                child: CustomPaint(
                  painter: _Canastilla(
                    ingrediente: ingrediente,
                    punto: c == null ? null : ReglasCocina.punto(c),
                    e: 1,
                    soloLoQueSeFrie: enCazo,
                  ),
                ),
              ),
            if (estado == EstadoCoccion.listo ||
                estado == EstadoCoccion.cocinando)
              Positioned(
                left: w * .2,
                top: -h * .5,
                child: Vapor(tam: w * .6),
              ),
            if (estado == EstadoCoccion.quemandose ||
                estado == EstadoCoccion.quemado)
              Positioned(
                left: w * .25,
                top: -h * .4,
                child: Humo(tam: w * .5),
              ),
            if (c != null &&
                estado != EstadoCoccion.crudo &&
                estado != EstadoCoccion.quemado)
              Positioned(
                right: -reloj * .3,
                top: -reloj * .2,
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

/// Canastilla de alambre con mango; adentro, papas (palitos) o aros, del
/// color de su punto (sin [punto], vacía).
class _Canastilla extends CustomPainter {
  _Canastilla({
    required this.ingrediente,
    required this.punto,
    required this.e,
    this.soloLoQueSeFrie = false,
  });

  final Ingrediente ingrediente;
  final double? punto;
  final double e;

  /// En el cazo no hay canastilla: solo flota lo que se fríe.
  final bool soloLoQueSeFrie;

  static Color colorFrito(double punto) {
    const crudo = Color(0xFFF7E9BC);
    const listo = Color(0xFFFFC229);
    const quemado = Color(0xFF4A3020);
    return punto <= 1
        ? Color.lerp(crudo, listo, punto)!
        : Color.lerp(listo, quemado, punto - 1)!;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final tinta = Paint()
      ..color = CocinaColores.tintaMole
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeJoin = StrokeJoin.round;
    final cesta = Rect.fromLTWH(
      size.width * .06,
      size.height * .3,
      size.width * .88,
      size.height * .66,
    );
    // Mango.
    if (!soloLoQueSeFrie) {
      canvas.drawLine(
        Offset(size.width * .5, size.height * .3),
        Offset(size.width * .5, 0),
        Paint()
          ..color = CocinaColores.tintaMole
          ..strokeWidth = 4 * e
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawLine(
        Offset(size.width * .5, size.height * .02),
        Offset(size.width * .5, size.height * .14),
        Paint()
          ..color = CocinaColores.rojoJitomate
          ..strokeWidth = 7 * e
          ..strokeCap = StrokeCap.round,
      );
    }

    // Lo que se fríe.
    final p = punto;
    if (p != null) {
      final color = colorFrito(p);
      final relleno = Paint()..color = color;
      canvas.save();
      canvas.clipRRect(RRect.fromRectAndRadius(cesta, Radius.circular(6 * e)));
      if (ingrediente == Ingrediente.aros) {
        final r = cesta.width * .2;
        for (final (dx, dy) in [(.3, .45), (.68, .42), (.5, .75)]) {
          final c = Offset(
            cesta.left + cesta.width * dx,
            cesta.top + cesta.height * dy,
          );
          canvas.drawCircle(
            c,
            r,
            Paint()
              ..color = CocinaColores.tintaMole
              ..style = PaintingStyle.stroke
              ..strokeWidth = r * .75,
          );
          canvas.drawCircle(
            c,
            r,
            Paint()
              ..color = color
              ..style = PaintingStyle.stroke
              ..strokeWidth = r * .45,
          );
        }
      } else {
        final ancho = cesta.width * .13;
        const palitos = [
          (.16, -.35, .9),
          (.32, .25, .95),
          (.46, -.15, 1.0),
          (.6, .35, .9),
          (.74, -.25, .95),
          (.86, .2, .85),
          (.24, .1, .7),
          (.68, -.05, .75),
        ];
        for (final (x, giro, largo) in palitos) {
          final centro = Offset(
            cesta.left + cesta.width * x,
            cesta.top + cesta.height * .55,
          );
          canvas.save();
          canvas.translate(centro.dx, centro.dy);
          canvas.rotate(giro);
          final palo = RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: ancho,
              height: cesta.height * largo,
            ),
            Radius.circular(ancho * .3),
          );
          canvas.drawRRect(palo, relleno);
          canvas.drawRRect(palo, tinta..strokeWidth = 1.6);
          canvas.restore();
        }
      }
      canvas.restore();
    }

    if (soloLoQueSeFrie) return;

    // La rejilla de alambre.
    final alambre = Paint()
      ..color = const Color(0xFF5C6B72)
      ..strokeWidth = 1.4;
    for (var x = cesta.left; x <= cesta.right; x += cesta.width / 6) {
      canvas.drawLine(Offset(x, cesta.top), Offset(x, cesta.bottom), alambre);
    }
    for (var y = cesta.top; y <= cesta.bottom; y += cesta.height / 4) {
      canvas.drawLine(Offset(cesta.left, y), Offset(cesta.right, y), alambre);
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(cesta, Radius.circular(6 * e)),
      tinta..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(_Canastilla old) =>
      old.punto != punto ||
      old.ingrediente != ingrediente ||
      old.e != e ||
      old.soloLoQueSeFrie != soloLoQueSeFrie;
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
    final borde = Paint()
      ..color = const Color(0xFF8A5A1A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final brillo = Paint()..color = const Color(0xFFFFE7A3);
    for (var k = 0; k < 7; k++) {
      final fase = (t.value + k * .37) % 1;
      final x = size.width * ((k * .29 + .08) % 1);
      final y = size.height * (1 - fase);
      final r = size.width * (.035 + .02 * (k % 3)) * (1 - fase * .4);
      canvas.drawCircle(Offset(x, y), r, brillo);
      canvas.drawCircle(Offset(x, y), r, borde);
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
    fondo: const [Color(0xFFE3EAEE), Color(0xFFAEBBC2)],
    hueco: const Color(0xFF8E9AA0),
    redondo: false,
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
    fondo: const [Color(0xFFD08A4E), CocinaColores.maderaCajeta],
    hueco: const Color(0xFF8E4A1F),
    redondo: true,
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
    required this.fondo,
    required this.hueco,
    required this.redondo,
  });

  final String nombre;
  final List<Ingrediente> cosas;
  final int lugares;
  final double e;
  final void Function(int lugar) alTocar;
  final Set<int> ocultar;
  final List<Color> fondo;
  final Color hueco;
  final bool redondo;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: nombre,
      container: true,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4 * e),
        padding: EdgeInsets.all(4 * e),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: fondo,
          ),
          borderRadius: BorderRadius.circular(14 * e),
          border: Border.all(color: CocinaColores.tintaMole, width: 3),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
          ],
        ),
        child: Row(
          children: [
            for (var i = 0; i < lugares; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(2 * e),
                  child: LayoutBuilder(
                    builder: (context, caja) {
                      final tam = (caja.maxHeight * .92).clamp(
                        0.0,
                        caja.maxWidth * 1.05,
                      );
                      final lugar = Container(
                        decoration: BoxDecoration(
                          color: hueco.withValues(alpha: .5),
                          shape: redondo ? BoxShape.circle : BoxShape.rectangle,
                          borderRadius: redondo
                              ? null
                              : BorderRadius.circular(8 * e),
                        ),
                      );
                      final cosa = i < cosas.length && !ocultar.contains(i)
                          ? cosas[i]
                          : null;
                      if (cosa == null) return lugar;
                      return Tocable(
                        etiqueta: '${cosa.nombre}, esperando cliente',
                        alTocar: () => alTocar(i),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Positioned.fill(child: lugar),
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
                  if (i.estacion == Estacion.salsas) {
                    final tam = (caja.maxHeight * .95).clamp(
                      0.0,
                      caja.maxWidth * 1.1,
                    );
                    return Center(
                      child: IngredienteIcono(ingrediente: i, tam: tam),
                    );
                  }
                  final tam = (caja.maxWidth * .9).clamp(
                    0.0,
                    caja.maxHeight * .84,
                  );
                  return Center(
                    child: Container(
                      width: tam,
                      height: tam,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CocinaColores.cremaTortilla,
                        border: Border.all(
                          color: CocinaColores.turquesaTalavera,
                          width: tam * .09,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: CocinaColores.tintaMole,
                            spreadRadius: 2,
                          ),
                          BoxShadow(
                            color: CocinaColores.tintaMole,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: IngredienteIcono(ingrediente: i, tam: tam * .74),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

/// Postres listos para darse: un toque y se lo lleva quien lo pidió.
class Postres extends StatelessWidget {
  const Postres({
    super.key,
    required this.postres,
    required this.e,
    required this.alTocar,
  });

  final List<Ingrediente> postres;
  final double e;
  final void Function(Ingrediente postre) alTocar;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final p in postres)
          Expanded(
            child: Tocable(
              etiqueta: p.nombre,
              alTocar: () => alTocar(p),
              child: LayoutBuilder(
                builder: (context, caja) {
                  final tam = (caja.maxWidth * .95).clamp(
                    0.0,
                    caja.maxHeight * .9,
                  );
                  return Center(
                    child: IngredienteIcono(ingrediente: p, tam: tam),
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
    child: CustomPaint(size: Size(alto * .7, alto), painter: _Maceta()),
  );
}

class _Maceta extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final tinta = Paint()
      ..color = CocinaColores.tintaMole
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeJoin = StrokeJoin.round;
    final verde = Paint()..color = CocinaColores.verdeAguacate;
    // Pencas del nopal.
    for (final (cx, cy, rx, ry) in [
      (.5, .38, .2, .24),
      (.28, .2, .13, .16),
      (.72, .16, .12, .15),
    ]) {
      final r = Rect.fromCenter(
        center: Offset(s.width * cx, s.height * cy),
        width: s.width * rx * 2,
        height: s.height * ry * 2,
      );
      canvas.drawOval(r, verde);
      canvas.drawOval(r, tinta);
    }
    final espina = Paint()
      ..color = CocinaColores.cremaTortilla
      ..strokeWidth = 1.5;
    for (final (x, y) in [(.45, .32), (.56, .42), (.3, .18), (.7, .14)]) {
      canvas.drawLine(
        Offset(s.width * x, s.height * y),
        Offset(s.width * x + 3, s.height * y - 3),
        espina,
      );
    }
    // Flor de nopal.
    canvas.drawCircle(
      Offset(s.width * .72, s.height * .03),
      s.width * .07,
      Paint()..color = CocinaColores.rosaMexicano,
    );
    // Maceta de talavera.
    final maceta = Path()
      ..moveTo(s.width * .12, s.height * .58)
      ..lineTo(s.width * .88, s.height * .58)
      ..lineTo(s.width * .76, s.height)
      ..lineTo(s.width * .24, s.height)
      ..close();
    canvas.drawPath(maceta, Paint()..color = CocinaColores.cremaTortilla);
    canvas.drawCircle(
      Offset(s.width * .5, s.height * .78),
      s.width * .1,
      Paint()..color = CocinaColores.turquesaTalavera,
    );
    canvas.drawPath(maceta, tinta);
    canvas.drawRect(
      Rect.fromLTWH(
        s.width * .08,
        s.height * .55,
        s.width * .84,
        s.height * .08,
      ),
      Paint()..color = CocinaColores.turquesaTalavera,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        s.width * .08,
        s.height * .55,
        s.width * .84,
        s.height * .08,
      ),
      tinta,
    );
  }

  @override
  bool shouldRepaint(_Maceta old) => false;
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

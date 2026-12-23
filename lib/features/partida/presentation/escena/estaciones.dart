import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../shared/presentation/arte/cocina/svg_aguas.dart';
import '../../../../shared/presentation/arte/cocina/svg_freidora.dart';
import '../../../../shared/presentation/arte/cocina/svg_trastes.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_cocina.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../../shared/presentation/arte/svg_pastor.dart';
import '../../domain/cocina.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../textos_partida.dart';
import 'animaciones.dart';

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
/// la grasita que brinca y el vapor mientras se dora, y humo cuando se
/// quema. A media cocción da la vuelta.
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
    final dorandose =
        estado == EstadoCoccion.crudo || estado == EstadoCoccion.cocinando;
    final aro = Size(tam * 1.06, tam * .56);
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
                grosor: tam * (justo ? .085 : .07),
              ),
            ),
          Volteo(
            volteada: !dorandose || ReglasCocina.progreso(coccion) >= .5,
            alto: tam * .34,
            child: IngredienteIcono(
              ingrediente: coccion.ingrediente,
              punto: ReglasCocina.punto(coccion),
              tam: tam,
            ),
          ),
          if (dorandose || estado == EstadoCoccion.listo)
            const Positioned.fill(
              child: EnMovimiento(
                dura: Duration(milliseconds: 900),
                pintor: PintorChisporroteo.new,
              ),
            ),
          if (dorandose || estado == EstadoCoccion.listo)
            Positioned(
              left: tam * .14,
              top: -tam * .36,
              width: tam * .72,
              height: tam * .72,
              child: const EnMovimiento(
                dura: Duration(milliseconds: 1900),
                pintor: PintorVapor.new,
              ),
            ),
          if (estado == EstadoCoccion.quemandose ||
              estado == EstadoCoccion.quemado)
            Positioned(
              left: tam * .08,
              top: -tam * .42,
              width: tam * .84,
              height: tam * .84,
              child: EnMovimiento(
                dura: const Duration(milliseconds: 1500),
                pintor: (t) => PintorVapor(t, color: const Color(0xFF4A4340)),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Plancha
// ---------------------------------------------------------------------------

/// Un lugar de la plancha: se toca en todo su cuarto de la estación. El 4.º
/// lleva su tapa con candado hasta tener la plancha de lujo.
class LugarPlancha extends StatelessWidget {
  const LugarPlancha({
    super.key,
    required this.lugar,
    required this.coccion,
    required this.cerrado,
    required this.tam,
    required this.alTocar,
  });

  final int lugar;
  final Coccion? coccion;
  final bool cerrado;

  /// Lado del dibujo de lo que se cocina.
  final double tam;
  final VoidCallback alTocar;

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
        child: const SizedBox.expand(),
      );
    }
    final c = coccion;
    return Tocable(
      etiqueta: c == null
          ? 'Lugar ${lugar + 1} de la plancha, vacío'
          : '${c.ingrediente.nombre} en el lugar ${lugar + 1}, ${_como(c)}',
      alTocar: alTocar,
      child: SizedBox.expand(
        child: c == null
            ? null
            : OverflowBox(
                maxWidth: double.infinity,
                maxHeight: double.infinity,
                child: Aparece(
                  child: EnLaPlancha(coccion: c, tam: tam),
                ),
              ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Aguas frescas
// ---------------------------------------------------------------------------

/// El vaso enfrente de su recipiente: se llena solo con el chorro de la
/// llave y, lleno, se palomea. Se toca en toda su mitad de la estación.
class VasoDeAgua extends StatelessWidget {
  const VasoDeAgua({
    super.key,
    required this.bebida,
    required this.vaso,
    required this.centro,
    required this.llave,
    required this.alTocar,
  });

  final Ingrediente bebida;
  final Coccion? vaso;

  /// Centro del vaso y punta de la llave, dentro de esta zona.
  final Offset centro;
  final Offset llave;
  final VoidCallback alTocar;

  static const _tam = tamVasoMesa;

  static Color colorDe(Ingrediente bebida) => switch (bebida) {
    Ingrediente.horchata => const Color(0xFFFFF3D6),
    Ingrediente.jamaica => const Color(0xFFD8357A),
    _ => const Color(0xFF7A3E1C),
  };

  @override
  Widget build(BuildContext context) {
    final v = vaso;
    final lleno = v == null ? 0.0 : ReglasCocina.progreso(v);
    final lista = v != null && ReglasCocina.estado(v) == EstadoCoccion.listo;
    // Dónde va la superficie del agua adentro del vaso.
    final nivel = centro.dy - _tam / 2 + _tam * (.92 - .58 * lleno);
    return Tocable(
      etiqueta: bebida.nombre,
      alTocar: alTocar,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: centro.dx - _tam / 2,
            top: centro.dy - _tam / 2,
            width: _tam,
            height: _tam,
            child: Opacity(
              opacity: v == null ? .5 : 1,
              child: IngredienteIcono(
                ingrediente: bebida,
                llenado: lleno,
                tam: _tam,
              ),
            ),
          ),
          if (v != null && !lista)
            Positioned(
              left: llave.dx - 10,
              top: llave.dy,
              width: 20,
              height: math.max(2, nivel - llave.dy),
              child: EnMovimiento(
                dura: const Duration(milliseconds: 700),
                pintor: (t) => PintorChorro(t, colorDe(bebida)),
              ),
            ),
          if (lista)
            Positioned(
              left: centro.dx + _tam * .16,
              top: centro.dy - _tam * .5,
              child: const Aparece(child: Palomita(tam: _tam * .38)),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Repisa de enfrente
// ---------------------------------------------------------------------------

/// Carne, salchichas o tortillas en su charola: un toque pone una en la
/// plancha.
class Crudo extends StatelessWidget {
  const Crudo({
    super.key,
    required this.svg,
    required this.ingrediente,
    required this.alTocar,
  });

  final String svg;
  final Ingrediente ingrediente;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) => Tocable(
    etiqueta: '${ingrediente.nombre}: a la plancha',
    alTocar: alTocar,
    child: SvgPicture.string(svg),
  );
}

/// Un ingrediente en su traste (cazuela, molcajete o botella). Un toque lo
/// pone en el plato que le sirva.
class Traste extends StatelessWidget {
  const Traste({super.key, required this.ingrediente, required this.alTocar});

  final Ingrediente ingrediente;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) => Tocable(
    etiqueta: ingrediente.nombre,
    alTocar: alTocar,
    child: SvgPicture.string(svgTraste(ingrediente)),
  );
}

/// Un lugar del escurridor o de la charola de aguas: lo que está listo y
/// nadie ha pedido espera aquí, sin quemarse.
class LugarDeEspera extends StatelessWidget {
  const LugarDeEspera({
    super.key,
    required this.cosa,
    required this.tam,
    required this.alTocar,
  });

  final Ingrediente? cosa;
  final double tam;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final c = cosa;
    if (c == null) return const SizedBox.shrink();
    return Tocable(
      etiqueta: '${c.nombre}, esperando cliente',
      alTocar: alTocar,
      child: Center(
        child: OverflowBox(
          maxWidth: double.infinity,
          maxHeight: double.infinity,
          child: Aparece(
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  bottom: tam * .02,
                  child: SombraPiso(ancho: tam * .8),
                ),
                IngredienteIcono(ingrediente: c, tam: tam),
              ],
            ),
          ),
        ),
      ),
    );
  }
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

/// Bote de basura: tira el plato seleccionado. Cuando hay uno, la tapa se
/// abre y se pone roja.
class Basura extends StatelessWidget {
  const Basura({super.key, required this.hayPlato, required this.alTocar});

  final bool hayPlato;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Tocable(
      etiqueta: hayPlato
          ? 'Basura: tirar el plato seleccionado'
          : 'Basura (primero toca un plato)',
      alTocar: alTocar,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: SvgPicture.string(svgBoteMesa)),
          Positioned.fill(
            child: AnimatedRotation(
              turns: hayPlato ? -.06 : 0,
              alignment: const Alignment(-.8, -.45),
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              child: SvgPicture.string(svgTapaBoteMesa(roja: hayPlato)),
            ),
          ),
        ],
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

/// Lo que se fríe: la canastilla baja al aceite, se mece mientras hierve y
/// sube cuando se llevan lo que traía (en el cazo no hay canastilla: flota
/// solo). Se toca en toda la estación. En cada nivel se fríe una sola cosa
/// (papas o aros).
class Freidora extends StatelessWidget {
  const Freidora({
    super.key,
    required this.coccion,
    required this.ingrediente,
    required this.dibujo,
    required this.tina,
    required this.inclina,
    required this.enCazo,
    required this.alTocar,
  });

  final Coccion? coccion;
  final Ingrediente ingrediente;

  /// El dibujo de la canastilla con lo que lleva, en ese punto.
  final String Function(Ingrediente? cosa, double punto) dibujo;

  /// Tamaño de la tina; su centro es el de esta zona.
  final Size tina;

  /// Cuánto se corre lo de atrás de la tina respecto a lo de enfrente.
  final double inclina;
  final bool enCazo;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final c = coccion;
    final estado = c == null ? null : ReglasCocina.estado(c);
    final friendo = c != null && estado != EstadoCoccion.quemado;
    final humea =
        estado == EstadoCoccion.quemandose || estado == EstadoCoccion.quemado;
    const caja = cajaCanastilla;
    return Tocable(
      etiqueta: ingrediente.nombre,
      alTocar: alTocar,
      child: LayoutBuilder(
        builder: (context, zona) {
          final cx = zona.maxWidth / 2;
          final cy = zona.maxHeight / 2;
          final canastilla = SvgPicture.string(
            dibujo(c?.ingrediente, c == null ? 0 : ReglasCocina.punto(c)),
          );
          return Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutBack,
                left: cx + caja.x,
                // Vacía espera arriba del aceite; con algo, se hunde.
                top: cy + caja.y + (c == null && !enCazo ? -8 : 2),
                width: caja.ancho,
                height: caja.alto,
                child: friendo ? _Mece(child: canastilla) : canastilla,
              ),
              if (friendo)
                Positioned(
                  left: cx - tina.width / 2,
                  top: cy - tina.height / 2 + 2,
                  width: tina.width,
                  height: tina.height,
                  child: EnMovimiento(
                    dura: const Duration(milliseconds: 1300),
                    pintor: (t) =>
                        PintorHervor(t, inclina: inclina, redondo: enCazo),
                  ),
                ),
              if (c != null)
                Positioned(
                  left: cx - tina.width * .42 + inclina * .3,
                  top: cy - tina.height * .95,
                  width: tina.width * .84,
                  height: tina.height * .9,
                  child: EnMovimiento(
                    dura: const Duration(milliseconds: 1800),
                    pintor: (t) => PintorVapor(
                      t,
                      color: humea
                          ? const Color(0xFF4A4340)
                          : const Color(0xFFFFFFFF),
                    ),
                  ),
                ),
              if (c != null &&
                  estado != EstadoCoccion.crudo &&
                  estado != EstadoCoccion.quemado)
                Positioned(
                  left: cx + tina.width / 2 + inclina / 2 - 20,
                  top: cy - tina.height / 2 - 8,
                  child: RelojCoccion(
                    estado: estado!,
                    avance: estado == EstadoCoccion.quemandose
                        ? ReglasCocina.margenQuemado(c)
                        : ReglasCocina.progreso(c),
                    tam: 27,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Vaivén de lo que flota en el aceite.
class _Mece extends StatefulWidget {
  const _Mece({required this.child});

  final Widget child;

  @override
  State<_Mece> createState() => _MeceState();
}

class _MeceState extends State<_Mece> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, child) {
      final a = _c.value * math.pi * 2;
      return Transform.translate(
        offset: Offset(math.sin(a) * .7, math.sin(a * 2) * .9),
        child: child,
      );
    },
    child: widget.child,
  );
}

// ---------------------------------------------------------------------------
// Decoración y trompo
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
  const Trompo({super.key, required this.dorado, required this.alTocar});

  /// De 0 (recién cortado) a 1 (listo para cortar).
  final double dorado;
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
          const reloj = 27.0;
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
                    ? const Palomita(tam: reloj)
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

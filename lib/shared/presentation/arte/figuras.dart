import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/colores.dart';
import '../../../features/jugador/domain/apariencia_chef.dart';
import '../../../features/partida/domain/cliente_en_fila.dart';
import '../../../features/partida/domain/cocina.dart';
import '../../../features/partida/domain/ingrediente.dart';
import '../../../features/partida/domain/pedido.dart';
import 'svg_chef.dart';
import 'svg_cliente.dart';
import 'svg_ingrediente.dart';

/// Cliente del design system (proporción 3:4).
class ClienteFigura extends StatelessWidget {
  const ClienteFigura({
    super.key,
    required this.tipo,
    required this.expresion,
    this.alto = 120,
  });

  final TipoCliente tipo;
  final ExpresionCliente expresion;
  final double alto;

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    svgCliente(tipo, expresion),
    width: alto * .75,
    height: alto,
  );
}

/// Chef del jugador (proporción 2:3).
class ChefFigura extends StatelessWidget {
  const ChefFigura({
    super.key,
    required this.apariencia,
    this.pose = PoseChef.parado,
    this.jugador,
    this.alto = 120,
  });

  final AparienciaChef apariencia;
  final PoseChef pose;
  final int? jugador;
  final double alto;

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    svgChef(apariencia, pose, jugador: jugador),
    width: alto * 2 / 3,
    height: alto,
  );
}

/// Solo la cara del chef recortada en un círculo (avatares de listas y HUD).
class AvatarChef extends StatelessWidget {
  const AvatarChef({
    super.key,
    required this.apariencia,
    this.tam = 44,
    this.fondo,
  });

  final AparienciaChef apariencia;
  final double tam;
  final Color? fondo;

  @override
  Widget build(BuildContext context) {
    // La cabeza está en (40, 36) de un lienzo de 80×120.
    final alto = tam * 2.4;
    final escala = alto / 120;
    return Container(
      width: tam,
      height: tam,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: fondo ?? Color(apariencia.mandil),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: OverflowBox(
        maxWidth: double.infinity,
        maxHeight: double.infinity,
        alignment: Alignment.topLeft,
        child: Transform.translate(
          offset: Offset(tam / 2 - 40 * escala, tam / 2 - 34 * escala),
          child: ChefFigura(apariencia: apariencia, alto: alto),
        ),
      ),
    );
  }
}

/// Ingrediente del design system. [punto] pinta lo que se asa o se fríe
/// más o menos cocido (0 crudo, 1 en su punto, 2 quemado); [llenado] es lo
/// lleno del vaso en las bebidas.
class IngredienteIcono extends StatelessWidget {
  const IngredienteIcono({
    super.key,
    required this.ingrediente,
    this.punto,
    this.llenado = 1,
    this.tam = 48,
  });

  final Ingrediente ingrediente;
  final double? punto;
  final double llenado;
  final double tam;

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    svgIngrediente(ingrediente, punto: punto, llenado: llenado),
    width: tam,
    height: tam,
  );
}

/// Relojito de cocción que va en la esquina de lo que está en la lumbre:
/// se llena de verde mientras se cocina, enseña la palomita cuando está
/// listo y se vacía en naranja (parpadeando) cuando se está quemando.
class RelojCoccion extends StatelessWidget {
  const RelojCoccion({
    super.key,
    required this.estado,
    required this.avance,
    this.tam = 22,
  });

  final EstadoCoccion estado;

  /// Cocinándose: lo que lleva (0 a 1). Quemándose: lo que le queda.
  final double avance;
  final double tam;

  @override
  Widget build(BuildContext context) {
    if (estado == EstadoCoccion.listo) return Palomita(tam: tam);
    final quemandose = estado == EstadoCoccion.quemandose;
    final color = quemandose
        ? CocinaColores.naranjaPapaya
        : CocinaColores.verdeAguacate;
    final reloj = Container(
      width: tam,
      height: tam,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: CocinaColores.cremaTortilla,
        border: Border.all(color: CocinaColores.tintaMole, width: tam * .1),
      ),
      child: CustomPaint(
        painter: _Rebanada(color: color, avance: avance),
        child: Icon(
          quemandose ? Icons.priority_high_rounded : Icons.schedule_rounded,
          size: tam * .62,
          color: CocinaColores.tintaMole,
        ),
      ),
    );
    return Parpadeo(activo: quemandose, child: reloj);
  }
}

class _Rebanada extends CustomPainter {
  _Rebanada({required this.color, required this.avance});

  final Color color;
  final double avance;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawArc(
      Offset.zero & size,
      -math.pi / 2,
      math.pi * 2 * avance.clamp(0.0, 1.0),
      true,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_Rebanada old) =>
      old.color != color || old.avance != avance;
}

/// Hilitos de vapor que suben de lo que se está cocinando.
class Vapor extends StatefulWidget {
  const Vapor({super.key, this.tam = 30, this.color = Colors.white});

  final double tam;
  final Color color;

  @override
  State<Vapor> createState() => _VaporState();
}

class _VaporState extends State<Vapor> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(
      size: Size(widget.tam, widget.tam),
      painter: _Hilos(_c, widget.color),
    ),
  );
}

class _Hilos extends CustomPainter {
  _Hilos(this.t, this.color) : super(repaint: t);

  final Animation<double> t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    for (var k = 0; k < 3; k++) {
      final fase = (t.value + k / 3) % 1;
      final x0 = size.width * (.2 + .3 * k);
      final y0 = size.height * (1 - fase);
      final path = Path()..moveTo(x0, y0);
      for (var s = 1; s <= 6; s++) {
        final y = y0 - size.height * .08 * s;
        final x = x0 + math.sin((fase * 6 + s) * 1.3) * size.width * .06;
        path.lineTo(x, y);
      }
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.width * .07
          ..strokeCap = StrokeCap.round
          ..color = color.withValues(alpha: .55 * math.sin(fase * math.pi)),
      );
    }
  }

  @override
  bool shouldRepaint(_Hilos old) => false;
}

class Palomita extends StatelessWidget {
  const Palomita({super.key, this.tam = 16});

  final double tam;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tam,
      height: tam,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: CocinaColores.verdeAguacate,
        border: Border.all(color: CocinaColores.tintaMole, width: tam * .12),
      ),
      child: Icon(Icons.check_rounded, size: tam * .7, color: Colors.white),
    );
  }
}

/// Hace parpadear a su hijo mientras [activo].
class Parpadeo extends StatefulWidget {
  const Parpadeo({super.key, required this.activo, required this.child});

  final bool activo;
  final Widget child;

  @override
  State<Parpadeo> createState() => _ParpadeoState();
}

class _ParpadeoState extends State<Parpadeo>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
  );

  @override
  void initState() {
    super.initState();
    if (widget.activo) _c.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(Parpadeo old) {
    super.didUpdateWidget(old);
    if (widget.activo && !_c.isAnimating) {
      _c.repeat(reverse: true);
    } else if (!widget.activo && _c.isAnimating) {
      _c
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: Tween(begin: 1.0, end: .2).animate(_c),
    child: widget.child,
  );
}

/// Bolitas de humo gris que suben y bajan.
class Humo extends StatefulWidget {
  const Humo({super.key, this.tam = 30});

  final double tam;

  @override
  State<Humo> createState() => _HumoState();
}

class _HumoState extends State<Humo> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tam;
    Widget bolita(double d) => Container(
      width: d,
      height: d,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF8F8A86),
        border: Border.all(color: CocinaColores.tintaMole, width: 1.5),
      ),
    );
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, -_c.value * t * .15),
          child: child,
        ),
        child: SizedBox(
          width: t,
          height: t * .6,
          child: Stack(
            children: [
              Positioned(left: 0, top: t * .2, child: bolita(t * .36)),
              Positioned(left: t * .3, top: 0, child: bolita(t * .44)),
              Positioned(left: t * .64, top: t * .22, child: bolita(t * .32)),
            ],
          ),
        ),
      ),
    );
  }
}

typedef _Capa = ({double ancho, double alto, Color color, BorderRadius radio});

/// Hamburguesa apilada capa por capa (de arriba hacia abajo).
class HamburguesaApilada extends StatelessWidget {
  const HamburguesaApilada({super.key, required this.capas, this.ancho = 60});

  final List<Ingrediente> capas;
  final double ancho;

  static _Capa _capa(Ingrediente i, double w) {
    BorderRadius r(double v) => BorderRadius.circular(v);
    return switch (i) {
      Ingrediente.panArriba => (
        ancho: w,
        alto: w * .42,
        color: const Color(0xFFF0A443),
        radio: BorderRadius.vertical(
          top: Radius.elliptical(w / 2, w * .38),
          bottom: Radius.circular(w * .06),
        ),
      ),
      Ingrediente.panAbajo => (
        ancho: w * .96,
        alto: w * .2,
        color: const Color(0xFFE79A3C),
        radio: BorderRadius.vertical(
          top: Radius.circular(w * .04),
          bottom: Radius.elliptical(w * .4, w * .14),
        ),
      ),
      Ingrediente.carne => (
        ancho: w * 1.02,
        alto: w * .2,
        color: const Color(0xFF6F341A),
        radio: r(w * .1),
      ),
      Ingrediente.queso => (
        ancho: w * 1.08,
        alto: w * .08,
        color: CocinaColores.amarilloMostaza,
        radio: r(2),
      ),
      Ingrediente.lechuga => (
        ancho: w * 1.06,
        alto: w * .11,
        color: CocinaColores.verdeAguacate,
        radio: r(w * .05),
      ),
      Ingrediente.jitomate => (
        ancho: w * .9,
        alto: w * .1,
        color: CocinaColores.rojoJitomate,
        radio: r(4),
      ),
      Ingrediente.cebolla => (
        ancho: w * .88,
        alto: w * .08,
        color: const Color(0xFFF4E4F7),
        radio: r(4),
      ),
      Ingrediente.jalapeno => (
        ancho: w * .86,
        alto: w * .08,
        color: const Color(0xFF3E8E2F),
        radio: r(4),
      ),
      Ingrediente.aguacate => (
        ancho: w * .92,
        alto: w * .09,
        color: const Color(0xFFB6DB6A),
        radio: r(4),
      ),
      Ingrediente.catsup => (
        ancho: w * .82,
        alto: w * .06,
        color: const Color(0xFFC8231B),
        radio: r(4),
      ),
      Ingrediente.mostaza => (
        ancho: w * .82,
        alto: w * .06,
        color: const Color(0xFFF2B807),
        radio: r(4),
      ),
      Ingrediente.chipotle => (
        ancho: w * .82,
        alto: w * .06,
        color: const Color(0xFF9A3B12),
        radio: r(4),
      ),
      _ => (ancho: w * .8, alto: w * .06, color: Colors.grey, radio: r(4)),
    };
  }

  @override
  Widget build(BuildContext context) {
    final borde = ancho >= 50 ? 2.5 : 1.8;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var k = 0; k < capas.length; k++)
          Builder(
            builder: (context) {
              final c = _capa(capas[k], ancho);
              return Transform.translate(
                offset: Offset(0, -borde * k),
                child: Container(
                  width: c.ancho,
                  height: math.max(borde * 2 + 2, c.alto),
                  decoration: BoxDecoration(
                    color: c.color,
                    borderRadius: c.radio,
                    border: Border.all(
                      color: CocinaColores.tintaMole,
                      width: borde,
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

/// Burbuja del pedido con la barra de paciencia a un lado. Lo que ya se le
/// entregó se ve tenue y palomeado.
class BurbujaPedido extends StatelessWidget {
  const BurbujaPedido({
    super.key,
    required this.pedido,
    required this.paciencia,
    this.alto = 96,
    this.hamburguesaServida = false,
    this.extrasServidos = const [],
  });

  final Pedido pedido;
  final double paciencia;
  final double alto;
  final bool hamburguesaServida;
  final List<Ingrediente> extrasServidos;

  @override
  Widget build(BuildContext context) {
    final e = alto / 96;
    final porEntregar = [...extrasServidos];
    return SizedBox(
      height: alto,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6 * e, vertical: 4 * e),
            decoration: BoxDecoration(
              color: CocinaColores.cremaTortilla,
              borderRadius: BorderRadius.circular(16 * e),
              border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
              boxShadow: const [
                BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Servido(
                  servido: hamburguesaServida,
                  tam: 20 * e,
                  child: HamburguesaApilada(capas: pedido.capas, ancho: 42 * e),
                ),
                if (pedido.extras.isNotEmpty) ...[
                  SizedBox(width: 3 * e),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final x in pedido.extras)
                        _Servido(
                          servido: porEntregar.remove(x),
                          tam: 15 * e,
                          child: IngredienteIcono(ingrediente: x, tam: 26 * e),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: 3 * e),
          BarraVertical(fraccion: paciencia, alto: alto * .92),
        ],
      ),
    );
  }
}

/// Parte del pedido: tenue y con palomita cuando ya se entregó.
class _Servido extends StatelessWidget {
  const _Servido({
    required this.servido,
    required this.tam,
    required this.child,
  });

  final bool servido;
  final double tam;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!servido) return child;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        Opacity(opacity: .35, child: child),
        Palomita(tam: tam),
      ],
    );
  }
}

/// Barra de paciencia: verde → mostaza → papaya → jitomate.
class BarraVertical extends StatelessWidget {
  const BarraVertical({super.key, required this.fraccion, this.alto = 88});

  final double fraccion;
  final double alto;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Paciencia ${(fraccion * 100).round()} %',
      child: Container(
        width: 11,
        height: alto,
        decoration: BoxDecoration(
          color: const Color(0xFF5C3A2A),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: CocinaColores.tintaMole, width: 2),
        ),
        alignment: Alignment.bottomCenter,
        child: FractionallySizedBox(
          heightFactor: fraccion.clamp(0.0, 1.0),
          widthFactor: 1,
          child: ColoredBox(color: CocinaColores.paciencia(fraccion)),
        ),
      ),
    );
  }
}

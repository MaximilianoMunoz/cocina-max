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
import '../widgets/texto_contorno.dart';
import 'svg_cliente.dart';
import 'svg_hamburguesa.dart';
import 'svg_hotdog.dart';
import 'svg_iconos.dart';
import 'svg_pastor.dart';
import 'svg_ingrediente.dart';

/// Cliente de cuerpo entero, para los menús ([alto] manda).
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
    svgClienteDePie(tipo, expresion),
    width: alto * 132 / 150,
    height: alto,
  );
}

/// Cliente asomado a la ventanilla: el cuerpo queda detrás de la barra (se
/// recorta en su orilla) y las manos van encima. La orilla de la barra
/// queda en [barraCliente] × [escala] desde arriba.
class ClienteAsomado extends StatelessWidget {
  const ClienteAsomado({
    super.key,
    required this.tipo,
    required this.expresion,
    required this.escala,
  });

  final TipoCliente tipo;
  final ExpresionCliente expresion;

  /// Pixeles por unidad del dibujo.
  final double escala;

  @override
  Widget build(BuildContext context) {
    final manos = svgManosCliente(tipo, expresion);
    final w = anchoCliente * escala;
    final h = altoCliente * escala;
    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          ClipRect(
            clipper: const _HastaLaBarra(),
            child: SvgPicture.string(
              svgCliente(tipo, expresion),
              width: w,
              height: h,
            ),
          ),
          if (manos != null) SvgPicture.string(manos, width: w, height: h),
        ],
      ),
    );
  }
}

class _HastaLaBarra extends CustomClipper<Rect> {
  const _HastaLaBarra();

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width, size.height * barraCliente / altoCliente);

  @override
  bool shouldReclip(_HastaLaBarra old) => false;
}

/// Chef del jugador de pie ([alto] manda; pisa a [pisoChef] de su alto).
class ChefFigura extends StatelessWidget {
  const ChefFigura({
    super.key,
    required this.apariencia,
    this.pose = PoseChef.saluda,
    this.jugador,
    this.alto = 120,
  });

  /// Dónde quedan sus pies, de arriba abajo (0 a 1).
  static const pisoChef = 170 / altoChef;

  final AparienciaChef apariencia;
  final PoseChef pose;
  final int? jugador;
  final double alto;

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    svgChef(apariencia, pose, jugador: jugador),
    width: alto * anchoChef / altoChef,
    height: alto,
  );
}

/// La cara del chef en un círculo con orilla dorada (avatares de listas y
/// HUD). [enLinea] le pone el punto verde.
class AvatarChef extends StatelessWidget {
  const AvatarChef({
    super.key,
    required this.apariencia,
    this.tam = 44,
    this.fondo,
    this.enLinea = false,
  });

  final AparienciaChef apariencia;
  final double tam;
  final Color? fondo;
  final bool enLinea;

  @override
  Widget build(BuildContext context) {
    final base = fondo ?? Color(apariencia.mandil);
    final cara = Container(
      width: tam,
      height: tam,
      padding: EdgeInsets.all(tam * .05),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: CocinaColores.orillaDorada,
        boxShadow: [
          BoxShadow(
            color: Color(0x591A0A05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-.2, -.4),
            radius: .9,
            colors: [Color.lerp(base, Colors.white, .45)!, base],
          ),
        ),
        child: ClipOval(child: SvgPicture.string(svgRetratoChef(apariencia))),
      ),
    );
    if (!enLinea) return cara;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        cara,
        Positioned(
          right: -1,
          bottom: -1,
          child: Container(
            width: tam * .3,
            height: tam * .3,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF5DB52E),
              border: Border.all(color: Colors.white, width: tam * .045),
            ),
          ),
        ),
      ],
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

/// Relojito de cocción que va en la esquina de lo que se fríe o se dora
/// solo: el aro se llena de verde, enseña la palomita cuando está listo y se
/// vacía en naranja cuando se está quemando (sin parpadear: al usuario no
/// le gusta).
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
    return Container(
      width: tam,
      height: tam,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: CocinaColores.cremaTortilla,
        border: Border.all(color: Colors.white, width: tam * .1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x661A0A05),
            blurRadius: 3,
            offset: Offset(0, 1.5),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _Rebanada(
          color: quemandose
              ? CocinaColores.naranjaPapaya
              : CocinaColores.verdeAguacate,
          avance: avance,
        ),
        child: Center(
          child: IconoJuego(
            quemandose ? Icono.alerta : Icono.manecillas,
            tam: tam * .56,
          ),
        ),
      ),
    );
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
        color: const Color(0xFF5DB52E),
        border: Border.all(color: Colors.white, width: tam * .11),
        boxShadow: const [
          BoxShadow(
            color: Color(0x661A0A05),
            blurRadius: 3,
            offset: Offset(0, 1.5),
          ),
        ],
      ),
      child: Center(child: IconoJuego(Icono.palomita, tam: tam * .52)),
    );
  }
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
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xD9756E6A),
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

/// Hamburguesa armada (capas de arriba hacia abajo), [ancho] de ancho: cada
/// ingrediente con su forma (ver `svgHamburguesa`).
class HamburguesaApilada extends StatelessWidget {
  const HamburguesaApilada({super.key, required this.capas, this.ancho = 60});

  final List<Ingrediente> capas;
  final double ancho;

  @override
  Widget build(BuildContext context) {
    final dibujo = svgHamburguesa(capas);
    final alto = ancho * dibujo.alto / 100;
    return SvgPicture.string(dibujo.svg, width: ancho, height: alto);
  }
}

/// El platillo según el menú, para platos, burbujas y lo que vuela:
/// hamburguesa ([capas] de arriba abajo, con panes), hot dog o tacos ([capas]
/// = lo que va en el plato). [ancho] manda; el alto sale del dibujo.
class ComidaApilada extends StatelessWidget {
  const ComidaApilada({
    super.key,
    required this.menu,
    required this.capas,
    this.ancho = 60,
  });

  final Menu menu;
  final List<Ingrediente> capas;
  final double ancho;

  static final _cache = <String, String>{};

  static const _hotDog = {
    Ingrediente.cebolla: ToppingHotDog.cebolla,
    Ingrediente.jitomate: ToppingHotDog.jitomate,
    Ingrediente.jalapeno: ToppingHotDog.jalapeno,
    Ingrediente.mostaza: ToppingHotDog.mostaza,
    Ingrediente.catsup: ToppingHotDog.catsup,
    Ingrediente.mayonesa: ToppingHotDog.mayonesa,
  };

  static const _taco = {
    Ingrediente.pina: ToppingTaco.pina,
    Ingrediente.cebolla: ToppingTaco.cebolla,
    Ingrediente.cilantro: ToppingTaco.cilantro,
    Ingrediente.salsaVerde: ToppingTaco.salsaVerde,
    Ingrediente.salsaRoja: ToppingTaco.salsaRoja,
  };

  @override
  Widget build(BuildContext context) {
    if (menu == Menu.hamburguesas) {
      return HamburguesaApilada(capas: capas, ancho: ancho);
    }
    final llave = '${menu.name}${capas.map((i) => i.index).join(',')}';
    final svg = _cache.putIfAbsent(llave, () {
      if (menu == Menu.hotDogs) {
        return svgHotDog(
          salchicha: capas.contains(Ingrediente.salchicha),
          toppings: {for (final i in capas) ?_hotDog[i]},
        );
      }
      return svgTacosEnPlato(
        tortillas: capas.contains(Ingrediente.tortilla),
        carne: capas.contains(Ingrediente.carnePastor),
        toppings: {for (final i in capas) ?_taco[i]},
      );
    });
    final proporcion = menu == Menu.hotDogs
        ? proporcionHotDog
        : proporcionTacos;
    return SvgPicture.string(svg, width: ancho, height: ancho * proporcion);
  }
}

/// Con qué va un platillo de [menu] con [relleno], sin repetir y con
/// cuántas veces, en el orden en que se puso. La base (la carne, la
/// salchicha, las tortillas y el pastor) solo aparece si va doble: todos la
/// llevan. Lo usan la burbuja del pedido y los platos de armado, para que
/// se comparen igual.
List<(Ingrediente, int)> conQueVa(Menu menu, List<Ingrediente> relleno) {
  final cuantos = <Ingrediente, int>{};
  for (final i in relleno) {
    cuantos[i] = (cuantos[i] ?? 0) + 1;
  }
  return [
    for (final MapEntry(key: i, value: n) in cuantos.entries)
      if (!menu.base.contains(i) || n > 1) (i, n),
  ];
}

/// Un ingrediente en su ficha redonda blanca, con "×n" si va más de una
/// vez (lo que lleva un plato de armado).
class FichaIngrediente extends StatelessWidget {
  const FichaIngrediente({
    super.key,
    required this.ingrediente,
    this.veces = 1,
    this.tam = 22,
  });

  final Ingrediente ingrediente;
  final int veces;
  final double tam;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: tam,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: tam,
            height: tam,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0x801A0A05),
                  blurRadius: 2,
                  offset: Offset(0, tam * .07),
                ),
              ],
            ),
            child: IngredienteIcono(ingrediente: ingrediente, tam: tam * .84),
          ),
          if (veces > 1)
            Positioned(
              right: -tam * .3,
              bottom: -tam * .22,
              child: TextoContorno(
                '×$veces',
                tamano: tam * .5,
                color: CocinaColores.cremaTortilla,
              ),
            ),
        ],
      ),
    );
  }
}

/// Burbuja del pedido: la comida armada y a un lado, en grande, con qué va
/// ("×2" si va doble); los extras (papas, agua) como etiquetas redondas en
/// la orilla, y abajo la paciencia. Lo que ya se le entregó se ve tenue y
/// palomeado.
class BurbujaPedido extends StatelessWidget {
  const BurbujaPedido({
    super.key,
    required this.pedido,
    required this.paciencia,
    this.alto = 74,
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
    final e = alto / 74;
    final porEntregar = [...extrasServidos];
    final lleva = conQueVa(pedido.menu, pedido.relleno);
    final extras = pedido.extras;
    // Una o dos cosas, una arriba de otra; con tres o cuatro, más chicas y
    // en dos columnas.
    final icono = switch (lleva.length) {
      0 || 1 => 32.0,
      2 => 26.0,
      _ => 23.0,
    };
    final columnas = lleva.length > 2 ? 2 : 1;
    // Los tacos van en fila: necesitan más ancho para verse igual de grandes.
    final masAncho = pedido.menu == Menu.tacos ? 14 : 0;
    final anchoComida =
        ((lleva.isEmpty ? 58 : (columnas == 2 ? 48 : 52)) + masAncho) * e;
    final etiqueta = 33 * e;
    final contenido = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: anchoComida,
          height: 50 * e,
          child: FittedBox(
            alignment: Alignment.bottomCenter,
            child: ComidaApilada(
              menu: pedido.menu,
              capas: pedido.capas,
              ancho: 60,
            ),
          ),
        ),
        if (lleva.isNotEmpty) ...[
          SizedBox(width: 3 * e),
          SizedBox(
            width: (icono * columnas + 1) * e,
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                for (final (i, veces) in lleva)
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      IngredienteIcono(ingrediente: i, tam: icono * e),
                      if (veces > 1)
                        Positioned(
                          right: -2 * e,
                          bottom: -3 * e,
                          child: TextoContorno(
                            '×$veces',
                            tamano: 13 * e,
                            color: CocinaColores.cremaTortilla,
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ],
    );
    return SizedBox(
      height: alto,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            painter: _Globo(e),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                6 * e,
                4 * e,
                extras.isEmpty ? 6 * e : 15 * e,
                0,
              ),
              child: IntrinsicWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 55 * e,
                      child: Center(
                        child: _Servido(
                          servido: hamburguesaServida,
                          tam: 25 * e,
                          child: contenido,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(2 * e, 2 * e, 0, 6 * e),
                      child: BarraPaciencia(fraccion: paciencia, alto: 7 * e),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Los extras: etiquetas en la orilla derecha.
          if (extras.isNotEmpty)
            Positioned(
              right: -etiqueta * .56,
              top: -3 * e,
              bottom: 3 * e,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final x in extras)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 1 * e),
                      child: _Servido(
                        servido: porEntregar.remove(x),
                        tam: 15 * e,
                        alPie: true,
                        child: Container(
                          width: etiqueta,
                          height: etiqueta,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x591A0A05),
                                blurRadius: 3,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IngredienteIcono(
                            ingrediente: x,
                            tam: etiqueta * .84,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// El globo blanco del pedido, con su pico hacia el cliente y una sombra
/// suave.
class _Globo extends CustomPainter {
  const _Globo(this.e);

  final double e;

  @override
  void paint(Canvas canvas, Size size) {
    final caja = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(15 * e),
    );
    final globo = Path.combine(
      PathOperation.union,
      Path()..addRRect(caja),
      Path()
        ..moveTo(3 * e, 38 * e)
        ..lineTo(-10 * e, 49 * e)
        ..lineTo(5 * e, 55 * e)
        ..close(),
    );
    canvas
      ..drawPath(
        globo.shift(Offset(0, 4 * e)),
        Paint()..color = const Color(0x40200A04),
      )
      ..drawPath(
        globo,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFFFF1D8)],
          ).createShader(Offset.zero & size),
      );
  }

  @override
  bool shouldRepaint(_Globo old) => old.e != e;
}

/// Barra de paciencia acostada (abajo de la burbuja): verde → mostaza →
/// papaya → jitomate.
class BarraPaciencia extends StatelessWidget {
  const BarraPaciencia({super.key, required this.fraccion, this.alto = 7});

  final double fraccion;
  final double alto;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Paciencia ${(fraccion * 100).round()} %',
      child: Container(
        height: alto,
        decoration: BoxDecoration(
          color: const Color(0xFFE4D3B4),
          borderRadius: BorderRadius.circular(alto),
        ),
        alignment: Alignment.centerLeft,
        // Animada: cuando el cliente recibe parte de su pedido y se le
        // repone paciencia, la barra crece en lugar de brincar.
        child: AnimatedFractionallySizedBox(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          alignment: Alignment.centerLeft,
          widthFactor: fraccion.clamp(0.0, 1.0),
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: CocinaColores.paciencia(fraccion),
              borderRadius: BorderRadius.circular(alto),
            ),
          ),
        ),
      ),
    );
  }
}

/// Parte del pedido: tenue y con palomita cuando ya se entregó ([alPie]: la
/// palomita en la esquina de abajo).
class _Servido extends StatelessWidget {
  const _Servido({
    required this.servido,
    required this.tam,
    required this.child,
    this.alPie = false,
  });

  final bool servido;
  final double tam;
  final Widget child;
  final bool alPie;

  @override
  Widget build(BuildContext context) {
    if (!servido) return child;
    return Stack(
      clipBehavior: Clip.none,
      alignment: alPie ? Alignment.bottomRight : Alignment.center,
      children: [
        Opacity(opacity: .4, child: child),
        Palomita(tam: tam),
      ],
    );
  }
}

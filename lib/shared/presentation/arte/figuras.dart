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
import 'arte_comun.dart';
import 'svg_hamburguesa.dart';
import 'svg_hotdog.dart';
import 'svg_pastor.dart';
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
        // Solo la parte del dibujo donde está el hot dog.
        final cuerpo = cuerpoHotDog(
          salchicha: capas.contains(Ingrediente.salchicha) ? 1 : null,
          toppings: {for (final i in capas) ?_hotDog[i]},
        );
        return documento('0 12 64 42', cuerpo);
      }
      return svgTacosEnPlato(
        tortillas: capas.contains(Ingrediente.tortilla),
        carne: capas.contains(Ingrediente.carnePastor),
        toppings: {for (final i in capas) ?_taco[i]},
      );
    });
    final proporcion = menu == Menu.hotDogs ? 42 / 64 : 64 / 120;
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
              border: Border.all(
                color: CocinaColores.tintaMole,
                width: math.max(1.5, tam * .08),
              ),
              boxShadow: [
                BoxShadow(
                  color: CocinaColores.tintaMole,
                  offset: Offset(0, tam * .06),
                ),
              ],
            ),
            child: IngredienteIcono(ingrediente: ingrediente, tam: tam * .86),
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

/// Burbuja del pedido: la hamburguesa (con todas sus capas) y a un lado,
/// en grande, con qué va ("×2" si va doble); los extras (papas, agua,
/// postre) como etiquetas redondas en la orilla, y abajo la paciencia. Lo
/// que ya se le entregó se ve tenue y palomeado.
class BurbujaPedido extends StatelessWidget {
  const BurbujaPedido({
    super.key,
    required this.pedido,
    required this.paciencia,
    this.alto = 86,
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
    final e = alto / 86;
    final porEntregar = [...extrasServidos];
    final lleva = conQueVa(pedido.menu, pedido.relleno);
    final contenido = alto - 27 * e - 5;
    // Con una o dos cosas, más grandes; con tres o cuatro, de dos en dos.
    final icono = (lleva.length <= 2 ? 30 : 25) * e;
    // Con tres extras (bebida, frito y postre) un poco más chicas, para
    // que quepan en el alto de la burbuja.
    final etiqueta = (pedido.extras.length >= 3 ? 24 : 28) * e;
    final hamburguesa = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ComidaApilada(
          menu: pedido.menu,
          capas: pedido.capas,
          ancho: (lleva.isEmpty ? 60 : 46) * e,
        ),
        if (lleva.isNotEmpty) ...[
          SizedBox(width: 4 * e),
          SizedBox(
            width: icono * math.min(2, lleva.length) + 3 * e,
            child: Wrap(
              spacing: 3 * e,
              runSpacing: 2 * e,
              children: [
                for (final (i, n) in lleva)
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      IngredienteIcono(ingrediente: i, tam: icono),
                      if (n > 1)
                        Positioned(
                          right: -4 * e,
                          bottom: -3 * e,
                          child: TextoContorno(
                            '×$n',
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
    final extras = pedido.extras;
    return SizedBox(
      height: alto,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: alto,
            padding: EdgeInsets.fromLTRB(
              7 * e,
              6 * e,
              extras.isEmpty ? 7 * e : etiqueta * .55 + 4 * e,
              6 * e,
            ),
            decoration: BoxDecoration(
              color: CocinaColores.cremaTortilla,
              borderRadius: BorderRadius.circular(16 * e),
              border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
              boxShadow: const [
                BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
              ],
            ),
            child: IntrinsicWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: contenido,
                    child: Center(
                      child: _Servido(
                        servido: hamburguesaServida,
                        tam: 26 * e,
                        child: hamburguesa,
                      ),
                    ),
                  ),
                  SizedBox(height: 4 * e),
                  BarraPaciencia(fraccion: paciencia, alto: 7 * e),
                ],
              ),
            ),
          ),
          // Los extras: etiquetas en la orilla derecha.
          if (extras.isNotEmpty)
            Positioned(
              right: -etiqueta * .45,
              top: 0,
              bottom: 8 * e,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final x in extras)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 1 * e),
                      child: _Servido(
                        servido: porEntregar.remove(x),
                        tam: 14 * e,
                        child: Container(
                          width: etiqueta,
                          height: etiqueta,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: CocinaColores.tintaMole,
                              width: 2,
                            ),
                          ),
                          child: IngredienteIcono(
                            ingrediente: x,
                            tam: etiqueta * .82,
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
          color: const Color(0xFF5C3A2A),
          borderRadius: BorderRadius.circular(alto),
          border: Border.all(color: CocinaColores.tintaMole, width: 1.5),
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

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_chef.dart';
import '../../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../../shared/presentation/widgets/confeti.dart';
import '../../../../shared/presentation/widgets/panel_madera.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../../jugador/domain/apariencia_chef.dart';
import '../../domain/estado_partida.dart';
import '../../domain/resultado_partida.dart';
import '../textos_partida.dart';

/// Victoria (fiesta con confeti) o derrota (panel con el motivo) encima de
/// la partida.
class ResultadoPartidaOverlay extends StatelessWidget {
  const ResultadoPartidaOverlay({
    super.key,
    required this.estado,
    required this.alRepetir,
    required this.alSalir,
    this.alSiguiente,
    this.recompensa,
    this.chefs = const [],
    this.extra,
  });

  final EstadoPartida estado;

  /// Algo más bajo lo ganado al ganar (p. ej. "Duplica tus monedas").
  final Widget? extra;
  final VoidCallback? alRepetir;
  final VoidCallback alSalir;
  final VoidCallback? alSiguiente;

  /// Texto de lo que se ganó para el progreso (monedas, estrellas nuevas).
  final String? recompensa;

  /// Los chefs que festejan (el tuyo; en cooperativo, los dos).
  final List<AparienciaChef> chefs;

  @override
  Widget build(BuildContext context) {
    return switch (estado.resultado) {
      PartidaEnCurso() => const SizedBox.shrink(),
      PartidaGanada(:final estrellas) => CelebracionVictoria(
        estado: estado,
        estrellas: estrellas,
        recompensa: recompensa,
        chefs: chefs,
        extra: extra,
        alSalir: alSalir,
        alRepetir: alRepetir,
        alSiguiente: alSiguiente,
      ),
      PartidaPerdida(:final motivo) => PanelDerrota(
        estado: estado,
        motivo: motivo,
        recompensa: recompensa,
        alSalir: alSalir,
        alRepetir: alRepetir,
      ),
    };
  }
}

// ---------------------------------------------------------------------------
// Victoria
// ---------------------------------------------------------------------------

/// "¡Ya quedó!": rayos, confeti, el listón, las estrellas que caen una por
/// una, las monedas que suben y tu chef festejando.
class CelebracionVictoria extends StatefulWidget {
  const CelebracionVictoria({
    super.key,
    required this.estado,
    required this.estrellas,
    required this.chefs,
    required this.alSalir,
    this.alRepetir,
    this.alSiguiente,
    this.recompensa,
    this.extra,
  });

  final EstadoPartida estado;
  final Widget? extra;
  final int estrellas;
  final List<AparienciaChef> chefs;
  final VoidCallback alSalir;
  final VoidCallback? alRepetir;
  final VoidCallback? alSiguiente;
  final String? recompensa;

  @override
  State<CelebracionVictoria> createState() => _CelebracionVictoriaState();
}

class _CelebracionVictoriaState extends State<CelebracionVictoria>
    with TickerProviderStateMixin {
  /// La entrada: listón, estrellas, monedas y botones, en ese orden.
  late final _entrada = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  )..forward();

  /// Lo que no para: rayos girando y el chef brincando.
  late final _fiesta = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _entrada.dispose();
    _fiesta.dispose();
    super.dispose();
  }

  Animation<double> _tramo(
    double inicio,
    double fin, [
    Curve c = Curves.linear,
  ]) => CurvedAnimation(
    parent: _entrada,
    curve: Interval(inicio, fin, curve: c),
  );

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final estado = w.estado;
    final metas = estado.nivel.metas;
    final detalle = w.estrellas < 3
        ? '¡Te faltaron ${formatoMonedas(metas[w.estrellas] - estado.monedas)} para la siguiente estrella!'
        : '¡Tres estrellas! Así se cocina.';
    return LayoutBuilder(
      builder: (context, caja) {
        final e = math.min(caja.maxWidth / 844, caja.maxHeight / 390);
        final chefs = w.chefs.take(2).toList();
        return Stack(
          children: [
            Positioned.fill(
              child: ColoredBox(
                color: CocinaColores.tintaMole.withValues(alpha: .74),
              ),
            ),
            Positioned.fill(
              child: _Rayos(giro: _fiesta, entrada: _tramo(0, .3)),
            ),
            for (var i = 0; i < chefs.length; i++)
              Positioned(
                bottom: -12 * e,
                left: i == 0 ? 30 * e : null,
                right: i == 1 ? 30 * e : null,
                child: _ChefFestejando(
                  apariencia: chefs[i],
                  alto: 250 * e,
                  brinco: _fiesta,
                  entrada: _tramo(.05, .35, Curves.easeOutBack),
                  espejo: i == 1,
                ),
              ),
            Positioned.fill(
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8 * e),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SizedBox(
                        width: 440 * e,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ScaleTransition(
                              scale: _tramo(0, .22, Curves.elasticOut),
                              child: ListonTitulo(
                                texto: '¡Ya quedó!',
                                tamano: 36 * e,
                              ),
                            ),
                            SizedBox(height: 6 * e),
                            FadeTransition(
                              opacity: _tramo(.15, .3),
                              child: Text(
                                '${estado.nivel.colonia} · Nivel ${estado.nivel.numero}',
                                style: CocinaTexto.ui(
                                  tamano: 14 * e,
                                  peso: FontWeight.w700,
                                  color: CocinaColores.cremaTortilla,
                                ),
                              ),
                            ),
                            SizedBox(height: 4 * e),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                for (var i = 0; i < 3; i++)
                                  EstrellaGanada(
                                    llena: i < w.estrellas,
                                    tam: (i == 1 ? 76 : 60) * e,
                                    animacion: _tramo(
                                      .22 + i * .12,
                                      .42 + i * .12,
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 2 * e),
                            FadeTransition(
                              opacity: _tramo(.4, .5),
                              child: Text(
                                detalle,
                                textAlign: TextAlign.center,
                                style: CocinaTexto.ui(
                                  tamano: 13 * e,
                                  peso: FontWeight.w700,
                                  color: CocinaColores.amarilloMostaza,
                                ),
                              ),
                            ),
                            SizedBox(height: 6 * e),
                            _Ganancias(
                              estado: estado,
                              e: e,
                              cuenta: _tramo(.45, .85, Curves.easeOutCubic),
                            ),
                            if (w.recompensa != null) ...[
                              SizedBox(height: 4 * e),
                              FadeTransition(
                                opacity: _tramo(.7, .85),
                                child: Text(
                                  w.recompensa!,
                                  textAlign: TextAlign.center,
                                  style: CocinaTexto.ui(
                                    tamano: 13 * e,
                                    peso: FontWeight.w700,
                                    color: CocinaColores.cremaTortilla,
                                  ),
                                ),
                              ),
                            ],
                            if (w.extra != null) ...[
                              SizedBox(height: 6 * e),
                              FadeTransition(
                                opacity: _tramo(.75, .9),
                                child: w.extra,
                              ),
                            ],
                            SizedBox(height: 10 * e),
                            SlideTransition(
                              position: Tween(
                                begin: const Offset(0, .6),
                                end: Offset.zero,
                              ).animate(_tramo(.75, 1, Curves.easeOutBack)),
                              child: FadeTransition(
                                opacity: _tramo(.75, .9),
                                child: _Botones(
                                  e: e,
                                  alSalir: w.alSalir,
                                  alRepetir: w.alRepetir,
                                  alSiguiente: w.alSiguiente,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const Positioned.fill(child: Confeti()),
          ],
        );
      },
    );
  }
}

/// Monedas que suben de 0 al total, con las propinas, los clientes y el
/// combo máximo abajo.
class _Ganancias extends StatelessWidget {
  const _Ganancias({
    required this.estado,
    required this.e,
    required this.cuenta,
  });

  final EstadoPartida estado;
  final double e;
  final Animation<double> cuenta;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(14 * e, 6 * e, 14 * e, 8 * e),
      decoration: BoxDecoration(
        color: CocinaColores.cremaTortilla,
        borderRadius: BorderRadius.circular(18 * e),
        border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 2.5),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: cuenta,
            builder: (context, _) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.monetization_on_rounded,
                  size: 34 * e,
                  color: CocinaColores.amarilloMostaza,
                  shadows: const [
                    Shadow(color: CocinaColores.tintaMole, blurRadius: 2),
                  ],
                ),
                SizedBox(width: 6 * e),
                TextoContorno(
                  formatoMonedas((estado.monedas * cuenta.value).round()),
                  tamano: 34 * e,
                  color: CocinaColores.amarilloMostaza,
                ),
                if (estado.propinas > 0) ...[
                  SizedBox(width: 10 * e),
                  Opacity(
                    opacity: cuenta.value,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8 * e,
                        vertical: 2 * e,
                      ),
                      decoration: BoxDecoration(
                        color: CocinaColores.verdeAguacate,
                        borderRadius: BorderRadius.circular(12 * e),
                        border: Border.all(
                          color: CocinaColores.tintaMole,
                          width: 2.5,
                        ),
                      ),
                      child: Text(
                        'Propinas +${formatoMonedas(estado.propinas)}',
                        style: CocinaTexto.ui(
                          tamano: 13 * e,
                          peso: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 4 * e),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Dato(
                icono: Icons.emoji_people_rounded,
                texto: '${estado.clientesAtendidos} clientes felices',
                e: e,
              ),
              SizedBox(width: 14 * e),
              _Dato(
                icono: Icons.bolt_rounded,
                texto: 'Combo máximo x${estado.comboMaximo}',
                e: e,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato({required this.icono, required this.texto, required this.e});

  final IconData icono;
  final String texto;
  final double e;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icono, size: 18 * e, color: CocinaColores.rosaMexicano),
        SizedBox(width: 4 * e),
        Text(
          texto,
          style: CocinaTexto.ui(tamano: 13 * e, peso: FontWeight.w700),
        ),
      ],
    );
  }
}

class _Botones extends StatelessWidget {
  const _Botones({
    required this.e,
    required this.alSalir,
    this.alRepetir,
    this.alSiguiente,
  });

  final double e;
  final VoidCallback alSalir;
  final VoidCallback? alRepetir;
  final VoidCallback? alSiguiente;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BotonCaramelo(
          texto: 'Salir',
          color: CocinaColores.rojoJitomate,
          alto: 48 * e,
          ancho: 104 * e,
          tamanoTexto: 18 * e,
          alPresionar: alSalir,
        ),
        if (alRepetir != null) ...[
          SizedBox(width: 8 * e),
          BotonCaramelo(
            texto: alSiguiente == null ? 'Otra vez' : 'Repetir',
            color: CocinaColores.turquesaTalavera,
            alto: 48 * e,
            ancho: 124 * e,
            tamanoTexto: 18 * e,
            alPresionar: alRepetir,
          ),
        ],
        if (alSiguiente != null) ...[
          SizedBox(width: 8 * e),
          BotonCaramelo(
            texto: 'Siguiente',
            alto: 54 * e,
            ancho: 168 * e,
            tamanoTexto: 22 * e,
            alPresionar: alSiguiente,
          ),
        ],
      ],
    );
  }
}

/// Listón rojo con las puntas dobladas, como los de los rótulos.
class ListonTitulo extends StatelessWidget {
  const ListonTitulo({
    super.key,
    required this.texto,
    this.tamano = 36,
    this.color = CocinaColores.rojoJitomate,
  });

  final String texto;
  final double tamano;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final alto = tamano * 1.6;
    final punta = alto * .9;
    final oscuro = Color.lerp(color, CocinaColores.tintaMole, .35)!;
    Widget cola({required bool izquierda}) => Transform.translate(
      offset: Offset(izquierda ? punta * .35 : -punta * .35, alto * .22),
      child: ClipPath(
        clipper: _ColaListon(izquierda: izquierda),
        child: Container(
          width: punta,
          height: alto * .82,
          decoration: BoxDecoration(
            color: oscuro,
            border: Border.all(color: CocinaColores.tintaMole, width: 3),
          ),
        ),
      ),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        cola(izquierda: true),
        Container(
          height: alto,
          padding: EdgeInsets.symmetric(horizontal: tamano * .7),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.lerp(color, Colors.white, .18)!, color],
            ),
            borderRadius: BorderRadius.circular(alto * .18),
            border: Border.all(color: CocinaColores.tintaMole, width: 3),
            boxShadow: const [
              BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 4)),
            ],
          ),
          child: TextoContorno(
            texto,
            tamano: tamano,
            color: CocinaColores.amarilloMostaza,
          ),
        ),
        cola(izquierda: false),
      ],
    );
  }
}

class _ColaListon extends CustomClipper<Path> {
  const _ColaListon({required this.izquierda});

  final bool izquierda;

  @override
  Path getClip(Size s) {
    final muesca = s.width * .35;
    return izquierda
        ? (Path()
            ..moveTo(0, 0)
            ..lineTo(s.width, 0)
            ..lineTo(s.width, s.height)
            ..lineTo(0, s.height)
            ..lineTo(muesca, s.height / 2)
            ..close())
        : (Path()
            ..moveTo(0, 0)
            ..lineTo(s.width, 0)
            ..lineTo(s.width - muesca, s.height / 2)
            ..lineTo(s.width, s.height)
            ..lineTo(0, s.height)
            ..close());
  }

  @override
  bool shouldReclip(_ColaListon old) => old.izquierda != izquierda;
}

/// Una estrella que cae, rebota y suelta un destello. Si no se ganó, se
/// queda apagada.
class EstrellaGanada extends StatelessWidget {
  const EstrellaGanada({
    super.key,
    required this.llena,
    required this.tam,
    required this.animacion,
  });

  final bool llena;
  final double tam;
  final Animation<double> animacion;

  @override
  Widget build(BuildContext context) {
    final estrella = SizedBox(
      width: tam * 1.1,
      height: tam,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Icon(
            Icons.star_rounded,
            size: tam * 1.08,
            color: CocinaColores.tintaMole,
          ),
          Icon(
            Icons.star_rounded,
            size: tam * .86,
            color: llena
                ? CocinaColores.amarilloMostaza
                : const Color(0xFF6B4A3A),
          ),
          if (llena)
            Positioned(
              left: tam * .38,
              top: tam * .3,
              child: Container(
                width: tam * .14,
                height: tam * .1,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .7),
                  borderRadius: BorderRadius.circular(tam),
                ),
              ),
            ),
        ],
      ),
    );
    return AnimatedBuilder(
      animation: animacion,
      builder: (context, child) {
        final t = animacion.value;
        final caida = Curves.bounceOut.transform(t);
        final destello = llena && t > .55 ? ((t - .55) / .45) : 0.0;
        return SizedBox(
          width: tam * 1.1,
          height: tam,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              if (destello > 0 && destello < 1)
                Container(
                  width: tam * (1 + destello * 1.2),
                  height: tam * (1 + destello * 1.2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: CocinaColores.amarilloMostaza.withValues(
                        alpha: 1 - destello,
                      ),
                      width: 4,
                    ),
                  ),
                ),
              Opacity(
                opacity: (t * 4).clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, -tam * 1.4 * (1 - caida)),
                  child: Transform.scale(
                    scale: 1 + .5 * (1 - caida),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        );
      },
      child: estrella,
    );
  }
}

/// Rayos de sol que se mecen detrás del listón.
class _Rayos extends StatelessWidget {
  const _Rayos({required this.giro, required this.entrada});

  final Animation<double> giro;
  final Animation<double> entrada;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: FadeTransition(
      opacity: entrada,
      child: CustomPaint(painter: _PintaRayos(giro)),
    ),
  );
}

class _PintaRayos extends CustomPainter {
  _PintaRayos(this.giro) : super(repaint: giro);

  final Animation<double> giro;

  @override
  void paint(Canvas canvas, Size size) {
    final centro = Offset(size.width / 2, size.height * .3);
    final radio = size.longestSide;
    // Se mecen despacito al ritmo del brinco del chef.
    final angulo = (giro.value - .5) * .12;
    const rayos = 14;
    final pintura = Paint()
      ..color = CocinaColores.amarilloMostaza.withValues(alpha: .13);
    canvas
      ..save()
      ..translate(centro.dx, centro.dy)
      ..rotate(angulo);
    for (var i = 0; i < rayos; i++) {
      final a = i * 2 * math.pi / rayos;
      final path = Path()
        ..moveTo(0, 0)
        ..lineTo(math.cos(a - .1) * radio, math.sin(a - .1) * radio)
        ..lineTo(math.cos(a + .1) * radio, math.sin(a + .1) * radio)
        ..close();
      canvas.drawPath(path, pintura);
    }
    canvas.restore();
    canvas.drawCircle(
      centro,
      size.height * .32,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                CocinaColores.amarilloMostaza.withValues(alpha: .3),
                CocinaColores.amarilloMostaza.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromCircle(center: centro, radius: size.height * .32),
            ),
    );
  }

  @override
  bool shouldRepaint(_PintaRayos old) => false;
}

/// El chef con los puños arriba, brincando.
class _ChefFestejando extends StatelessWidget {
  const _ChefFestejando({
    required this.apariencia,
    required this.alto,
    required this.brinco,
    required this.entrada,
    this.espejo = false,
  });

  final AparienciaChef apariencia;
  final double alto;
  final Animation<double> brinco;
  final Animation<double> entrada;
  final bool espejo;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: Listenable.merge([brinco, entrada]),
        builder: (context, child) => Transform.translate(
          offset: Offset(
            0,
            alto * (1 - entrada.value) - alto * .05 * brinco.value,
          ),
          child: Transform.rotate(
            angle: (brinco.value - .5) * .08 * (espejo ? -1 : 1),
            alignment: Alignment.bottomCenter,
            child: child,
          ),
        ),
        child: Transform.flip(
          flipX: espejo,
          child: ChefFigura(
            apariencia: apariencia,
            pose: PoseChef.festejando,
            alto: alto,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Derrota
// ---------------------------------------------------------------------------

/// Panel con el motivo bien claro y el botón de reintentar.
class PanelDerrota extends StatelessWidget {
  const PanelDerrota({
    super.key,
    required this.estado,
    required this.motivo,
    required this.alSalir,
    this.alRepetir,
    this.recompensa,
  });

  final EstadoPartida estado;
  final MotivoDerrota motivo;
  final VoidCallback alSalir;
  final VoidCallback? alRepetir;
  final String? recompensa;

  @override
  Widget build(BuildContext context) {
    final (titulo, detalle) = switch (motivo) {
      MotivoDerrota.clientesEnojados => (
        '¡Se fueron enojados!',
        'Se te fueron 3 clientes. Los de poquita paciencia van primero.',
      ),
      MotivoDerrota.metaNoAlcanzada => (
        '¡Casi, casi!',
        'Te faltaron ${formatoMonedas(estado.nivel.metas.first - estado.monedas)} para la primera estrella.',
      ),
    };
    return ColoredBox(
      color: CocinaColores.tintaMole.withValues(alpha: .6),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 30, bottom: 12),
          child: PanelMadera(
            titulo: titulo,
            colorListon: CocinaColores.rojoJitomate,
            ancho: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  detalle,
                  textAlign: TextAlign.center,
                  style: CocinaTexto.ui(tamano: 14, peso: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: [
                    DatoResultado(
                      icono: Icons.monetization_on_rounded,
                      texto: 'Monedas',
                      valor: formatoMonedas(estado.monedas),
                    ),
                    DatoResultado(
                      icono: Icons.favorite_rounded,
                      texto: 'Propinas',
                      valor: formatoMonedas(estado.propinas),
                    ),
                    DatoResultado(
                      icono: Icons.emoji_people_rounded,
                      texto: 'Clientes felices',
                      valor: '${estado.clientesAtendidos}',
                    ),
                    DatoResultado(
                      icono: Icons.bolt_rounded,
                      texto: 'Combo máximo',
                      valor: 'x${estado.comboMaximo}',
                    ),
                  ],
                ),
                if (recompensa != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    recompensa!,
                    textAlign: TextAlign.center,
                    style: CocinaTexto.ui(
                      tamano: 13,
                      peso: FontWeight.w700,
                      color: CocinaColores.moradoJamaica,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: BotonCaramelo(
                        texto: 'Salir',
                        color: CocinaColores.rojoJitomate,
                        alto: 50,
                        tamanoTexto: 19,
                        alPresionar: alSalir,
                      ),
                    ),
                    if (alRepetir != null) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: BotonCaramelo(
                          texto: 'Reintentar',
                          alto: 50,
                          tamanoTexto: 19,
                          alPresionar: alRepetir,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DatoResultado extends StatelessWidget {
  const DatoResultado({
    super.key,
    required this.icono,
    required this.texto,
    required this.valor,
  });

  final IconData icono;
  final String texto;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2CFA8), width: 2),
      ),
      child: Row(
        children: [
          Icon(icono, size: 20, color: CocinaColores.rosaMexicano),
          const SizedBox(width: 6),
          Expanded(child: Text(texto, style: CocinaTexto.ui(tamano: 12))),
          Text(valor, style: CocinaTexto.display(18)),
        ],
      ),
    );
  }
}

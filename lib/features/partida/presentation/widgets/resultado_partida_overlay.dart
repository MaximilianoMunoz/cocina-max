import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../app/tema/tonos.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_chef.dart';
import '../../../../shared/presentation/arte/svg_cliente.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../../shared/presentation/arte/svg_iconos.dart';
import '../../../../shared/presentation/arte/svg_lugares.dart';
import '../../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../../shared/presentation/widgets/confeti.dart';
import '../../../../shared/presentation/widgets/menu.dart';
import '../../../../shared/presentation/widgets/papel.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../../jugador/domain/apariencia_chef.dart';
import '../../../jugador/domain/reglas_progreso.dart';
import '../../../truck/domain/apariencia_truck.dart';
import '../../../truck/presentation/truck_del_jugador.dart';
import '../../domain/estado_partida.dart';
import '../../domain/ingrediente.dart';
import '../../domain/resultado_partida.dart';
import '../textos_partida.dart';

/// Cómo te fue: la fiesta en tu calle si ganaste, o qué faltó y un consejo
/// si no.
class ResultadoPartidaOverlay extends StatelessWidget {
  const ResultadoPartidaOverlay({
    super.key,
    required this.estado,
    required this.alRepetir,
    required this.alSalir,
    this.alSiguiente,
    this.recompensa,
    this.chefs = const [],
    this.truck,
    this.extra,
  });

  final EstadoPartida estado;

  /// Un botón más entre "Repetir" y "Siguiente" (duplicar las monedas).
  final Widget? extra;
  final VoidCallback? alRepetir;
  final VoidCallback alSalir;
  final VoidCallback? alSiguiente;

  /// Lo que se ganó para el progreso; llega en cuanto se guarda.
  final Ganancia? recompensa;

  /// Los chefs que festejan (el tuyo; en cooperativo, los dos).
  final List<AparienciaChef> chefs;

  /// Tu truck, para la derrota.
  final AparienciaTruck? truck;

  @override
  Widget build(BuildContext context) => switch (estado.resultado) {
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
    PartidaPerdida(:final motivo) => PantallaDerrota(
      estado: estado,
      motivo: motivo,
      recompensa: recompensa,
      chefs: chefs,
      truck: truck ?? const AparienciaTruck(),
      alSalir: alSalir,
      alRepetir: alRepetir,
    ),
  };
}

// ---------------------------------------------------------------------------
// Victoria
// ---------------------------------------------------------------------------

/// "¡Ya quedó!": de noche en tu calle, con las estrellas que caen una por
/// una, las monedas que suben y tu chef y los clientes festejando.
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
  final Ganancia? recompensa;

  @override
  State<CelebracionVictoria> createState() => _CelebracionVictoriaState();
}

class _CelebracionVictoriaState extends State<CelebracionVictoria>
    with TickerProviderStateMixin {
  /// La entrada: título, estrellas, monedas y botones, en ese orden.
  late final _entrada = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..forward();

  /// Lo que no para: rayos meciéndose y todos brincando.
  late final _fiesta = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 620),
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
    final chefs = w.chefs.take(2).toList();
    final clientes = w.estado.nivel.clientes.reversed.take(3).toList();
    return LayoutBuilder(
      builder: (context, caja) {
        // Todo crece parejo en pantallas altas, sin salirse de lo ancho.
        final e = math.min(caja.maxWidth / 844, caja.maxHeight / 390);
        return Stack(
          fit: StackFit.expand,
          children: [
            const FondoLugar(Lugar.noche),
            const ColoredBox(color: Color(0x592A0A4A)),
            _RayosFiesta(
              giro: _fiesta,
              entrada: _tramo(0, .3),
              alto: caja.maxHeight * .38,
            ),
            Positioned(
              left: -10,
              right: -10,
              top: -3,
              child: SvgPicture.string(svgPapelPicado, fit: BoxFit.fitWidth),
            ),
            Positioned(
              left: 10,
              right: 10,
              top: 20 * e,
              child: SvgPicture.string(svgFoquitos, fit: BoxFit.fitWidth),
            ),
            // Los clientes a la derecha (en pareja, ahí va tu compa).
            if (chefs.length < 2)
              for (final (i, (dx, dy, alto)) in const [
                (92.0, -44.0, 228.0),
                (158.0, -66.0, 212.0),
                (24.0, -70.0, 212.0),
              ].take(clientes.length).indexed)
                Positioned(
                  right: (dx - alto * .44) * e,
                  bottom: dy * e,
                  child: _Festejando(
                    alto: alto * e,
                    brinco: _fiesta,
                    alReves: i.isOdd,
                    entrada: _tramo(.1 + i * .06, .4 + i * .06, Curves.easeOut),
                    child: ClienteFigura(
                      tipo: clientes[i],
                      expresion: ExpresionCliente.bailando,
                      alto: alto * e,
                    ),
                  ),
                ),
            for (final (i, chef) in chefs.indexed)
              Positioned(
                bottom: -8 * e,
                left: i == 0 ? 4 * e : null,
                right: i == 1 ? 4 * e : null,
                child: _Festejando(
                  alto: 300 * e,
                  brinco: _fiesta,
                  alReves: i == 1,
                  entrada: _tramo(.05, .35, Curves.easeOut),
                  child: ChefFigura(
                    apariencia: chef,
                    pose: PoseChef.festeja,
                    jugador: chefs.length > 1 ? i + 1 : null,
                    alto: 300 * e,
                  ),
                ),
              ),
            const Confeti(),
            Center(
              child: SizedBox(
                width: 420 * e,
                height: 374 * e,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(
                    width: 420,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ScaleTransition(
                          scale: _tramo(0, .22, Curves.elasticOut),
                          child: const TextoContorno(
                            '¡Ya quedó!',
                            tamano: 40,
                            color: Color(0xFFFFE27A),
                            borde: Color(0xFF6B0A39),
                          ),
                        ),
                        SizedBox(
                          height: 104,
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.center,
                            children: [
                              for (final (i, dx, dy, tam, giro) in const [
                                (0, -93.0, 12.0, 112.0, -.2),
                                (2, 93.0, 12.0, 112.0, .2),
                                (1, 0.0, -4.0, 150.0, 0.0),
                              ])
                                Transform.translate(
                                  offset: Offset(dx, dy),
                                  child: Transform.rotate(
                                    angle: giro,
                                    child: EstrellaGanada(
                                      llena: i < w.estrellas,
                                      tam: tam,
                                      animacion: _tramo(
                                        .18 + i * .12,
                                        .38 + i * .12,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        FadeTransition(
                          opacity: _tramo(.32, .44),
                          child: SizedBox(
                            width: 344,
                            child: _LoGanado(
                              estado: w.estado,
                              estrellas: w.estrellas,
                              recompensa: w.recompensa,
                              cuenta: _tramo(.42, .8, Curves.easeOutCubic),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SlideTransition(
                          position: Tween(
                            begin: const Offset(0, .6),
                            end: Offset.zero,
                          ).animate(_tramo(.7, .95, Curves.easeOutBack)),
                          child: FadeTransition(
                            opacity: _tramo(.7, .85),
                            child: _Botones(
                              alSalir: w.alSalir,
                              alRepetir: w.alRepetir,
                              alSiguiente: w.alSiguiente,
                              extra: w.extra,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Las monedas que suben de 0 al total, cómo te fue y lo que avanzaste de
/// nivel.
class _LoGanado extends StatelessWidget {
  const _LoGanado({
    required this.estado,
    required this.estrellas,
    required this.recompensa,
    required this.cuenta,
  });

  final EstadoPartida estado;
  final int estrellas;
  final Ganancia? recompensa;
  final Animation<double> cuenta;

  @override
  Widget build(BuildContext context) {
    final fuerte = CocinaTexto.ui(
      tamano: 13.5,
      peso: FontWeight.w700,
      color: CocinaColores.tintaTitulo,
    );
    final n = estado.clientesAtendidos;
    final total = estado.nivel.clientesTotales;
    return Papel(
      radio: 22,
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: cuenta,
            builder: (context, _) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const IconoJuego(Icono.moneda, tam: 46),
                const SizedBox(width: 9),
                TextoContorno(
                  formatoMonedas((estado.monedas * cuenta.value).round()),
                  tamano: 41,
                  color: CocinaColores.amarilloMostaza,
                  borde: const Color(0xFF6B3E00),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                total != null
                    ? '$n de $total clientes felices'
                    : n == 1
                    ? '1 cliente feliz'
                    : '$n clientes felices',
                style: fuerte,
              ),
              const SizedBox(width: 18),
              Text('Combo máximo x${estado.comboMaximo}', style: fuerte),
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              _loMejor().join(' · '),
              style: CocinaTexto.ui(
                tamano: 13,
                peso: FontWeight.w700,
                color: const Color(0xFFA33A12),
              ),
            ),
          ),
          const SizedBox(height: 6),
          _BarraNivel(recompensa: recompensa, cuenta: cuenta),
        ],
      ),
    );
  }

  /// A lo más dos cosas que contar; si no hubo, cuánto faltó.
  List<String> _loMejor() {
    final r = recompensa?.recompensa;
    final cosas = [
      if (r != null) ...[
        if (r.menuNuevo case final m?)
          '¡Ya puedes vender ${m == Menu.hotDogs ? 'hot dogs' : 'tacos al pastor'}!',
        if (r.recordRapida) '¡Nuevo récord!',
        if (r.premioReto > 0)
          '¡Reto cumplido! +${formatoMonedas(r.premioReto)}',
        if (r.chiles > 0) '+${r.chiles} chiles de oro',
        if (r.estrellasNuevas == 1) '¡Una estrella nueva!',
        if (r.estrellasNuevas > 1) '¡${r.estrellasNuevas} estrellas nuevas!',
      ],
    ];
    if (cosas.isNotEmpty) return cosas.take(2).toList();
    final metas = estado.nivel.metas;
    return [
      estrellas < metas.length
          ? 'Te faltaron ${formatoMonedas(metas[estrellas] - estado.monedas)} para la siguiente estrella'
          : '¡Tres estrellas! Así se cocina.',
    ];
  }
}

/// "Nivel 2 ▓▓▓░ +75 XP": lo que ya tenías en morado y lo nuevo en verde.
class _BarraNivel extends StatelessWidget {
  const _BarraNivel({required this.recompensa, required this.cuenta});

  final Ganancia? recompensa;
  final Animation<double> cuenta;

  @override
  Widget build(BuildContext context) {
    final g = recompensa;
    if (g == null) return const SizedBox(height: 18);
    return Semantics(
      label: 'Nivel ${g.nivel}, ganaste ${g.recompensa.xp} de experiencia',
      excludeSemantics: true,
      child: SizedBox(
        height: 18,
        child: Row(
          children: [
            Text(
              g.recompensa.subioDeNivel
                  ? '¡Nivel ${g.nivel}!'
                  : 'Nivel ${g.nivel}',
              style: CocinaTexto.display(14)
                  .copyWith(color: CocinaColores.moradoNoche),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: SizedBox(
                  height: 14,
                  child: AnimatedBuilder(
                    animation: cuenta,
                    builder: (context, _) => Stack(
                      fit: StackFit.expand,
                      alignment: Alignment.centerLeft,
                      children: [
                        const ColoredBox(color: Color(0xFFE3CFEE)),
                        FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor:
                              g.antes + (g.ahora - g.antes) * cuenta.value,
                          child: const ColoredBox(color: Color(0xFF5DB52E)),
                        ),
                        FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: g.antes,
                          child: const ColoredBox(color: Color(0xFF8E4DBA)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 9),
            Text(
              '+${g.recompensa.xp} XP',
              style: CocinaTexto.display(14)
                  .copyWith(color: const Color(0xFF2F6A12)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Botones extends StatelessWidget {
  const _Botones({
    required this.alSalir,
    this.alRepetir,
    this.alSiguiente,
    this.extra,
  });

  final VoidCallback alSalir;
  final VoidCallback? alRepetir;
  final VoidCallback? alSiguiente;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final repetir = alRepetir;
    final siguiente = alSiguiente;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (repetir != null) ...[
          BotonCaramelo(
            texto: '',
            etiqueta: 'Repetir',
            icono: const IconoJuego(Icono.repetir, tam: 28),
            tonos: Tonos.crema,
            alto: 52,
            ancho: 54,
            radio: 18,
            alPresionar: repetir,
          ),
          const SizedBox(width: 9),
        ],
        ?extra,
        BotonCaramelo(
          texto: siguiente == null ? 'Salir' : 'Siguiente',
          alto: 52,
          ancho: 182,
          radio: 18,
          tamanoTexto: 25,
          alPresionar: siguiente ?? alSalir,
        ),
      ],
    );
  }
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
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: animacion,
    builder: (context, child) {
      final t = animacion.value;
      final caida = Curves.bounceOut.transform(t);
      final destello = llena && t > .55 ? ((t - .55) / .45) : 0.0;
      return SizedBox.square(
        dimension: tam,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            if (destello > 0 && destello < 1)
              Container(
                width: tam * (.6 + destello * .8),
                height: tam * (.6 + destello * .8),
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
                offset: Offset(0, -tam * (1 - caida)),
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
    child: SvgPicture.string(
      llena ? svgEstrellaGrande : svgEstrellaApagada,
      width: tam,
      height: tam,
    ),
  );
}

/// Los rayos que se mecen detrás de las estrellas.
class _RayosFiesta extends StatelessWidget {
  const _RayosFiesta({
    required this.giro,
    required this.entrada,
    required this.alto,
  });

  final Animation<double> giro;
  final Animation<double> entrada;

  /// A qué altura está el centro.
  final double alto;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final lado = c.maxWidth * 1.5;
      return Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            left: (c.maxWidth - lado) / 2,
            top: alto - lado / 2,
            child: FadeTransition(
              opacity: entrada,
              child: AnimatedBuilder(
                animation: giro,
                builder: (context, child) => Transform.rotate(
                  angle: (Curves.easeInOut.transform(giro.value) - .5) * .1,
                  child: child,
                ),
                child: RepaintBoundary(
                  child: SvgPicture.string(
                    svgRayosFiesta,
                    width: lado,
                    height: lado,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

/// Alguien que entra desde abajo y se queda brincando.
class _Festejando extends StatelessWidget {
  const _Festejando({
    required this.alto,
    required this.brinco,
    required this.entrada,
    required this.child,
    this.alReves = false,
  });

  final double alto;
  final Animation<double> brinco;
  final Animation<double> entrada;
  final Widget child;

  /// Brinca cuando los demás bajan.
  final bool alReves;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: AnimatedBuilder(
      animation: Listenable.merge([brinco, entrada]),
      builder: (context, child) {
        final b = alReves ? 1 - brinco.value : brinco.value;
        return Transform.translate(
          offset: Offset(0, alto * (1 - entrada.value) - alto * .035 * b),
          child: Transform.rotate(
            angle: (brinco.value - .5) * .06 * (alReves ? -1 : 1),
            alignment: Alignment.bottomCenter,
            child: child,
          ),
        );
      },
      child: child,
    ),
  );
}

// ---------------------------------------------------------------------------
// Derrota
// ---------------------------------------------------------------------------

/// Qué faltó, bien claro, con un consejo para la siguiente y "Reintentar"
/// a la mano.
class PantallaDerrota extends StatelessWidget {
  const PantallaDerrota({
    super.key,
    required this.estado,
    required this.motivo,
    required this.chefs,
    required this.truck,
    required this.alSalir,
    this.alRepetir,
    this.recompensa,
  });

  final EstadoPartida estado;
  final MotivoDerrota motivo;
  final List<AparienciaChef> chefs;
  final AparienciaTruck truck;
  final VoidCallback alSalir;
  final VoidCallback? alRepetir;
  final Ganancia? recompensa;

  /// Lo que más ayuda según cómo se perdió.
  String get _consejo {
    if (motivo == MotivoDerrota.clientesEnojados) {
      return 'atiende primero al que lleva más tiempo esperando. Darle una parte de su pedido lo calma un poco.';
    }
    if (estado.quemados > 0) {
      return 'saca la carne cuando brille el aro dorado. Da propina y prende la piñata más rápido.';
    }
    if (estado.comboMaximo < 3) {
      return 'entrega varios pedidos seguidos: el combo sube y cada uno paga más.';
    }
    return 'cuando la piñata esté llena, rómpela con la fila completa: todas las monedas valen doble.';
  }

  @override
  Widget build(BuildContext context) {
    final meta = estado.nivel.metas.first;
    final falta = math.max(0, meta - estado.monedas);
    final (titulo, detalle) = switch (motivo) {
      MotivoDerrota.clientesEnojados => (
        '¡Se fueron enojados!',
        'Se te fueron 3 clientes sin comer',
      ),
      MotivoDerrota.metaNoAlcanzada => (
        '¡Casi, casi!',
        'Te faltaron ${formatoMonedas(falta)} para la primera estrella',
      ),
    };
    final ganado = recompensa?.recompensa;
    return LayoutBuilder(
      builder: (context, c) {
        final margen = margenDe(context);
        const panel = 376.0;
        final libre = c.maxWidth - margen - panel;
        final ancho = libre.clamp(360.0, 520.0);
        return Stack(
          fit: StackFit.expand,
          children: [
            const FondoLugar(Lugar.noche),
            const ColoredBox(color: Color(0x731B1046)),
            Positioned(
              left: 8,
              bottom: 62,
              child: SvgPicture.string(svgFarolNoche, width: 108, height: 186),
            ),
            Positioned(
              left: (libre - ancho) / 2 + 40,
              bottom: 70,
              child: TruckDelJugador(truck: truck, ancho: ancho, noche: true),
            ),
            for (final (i, chef) in chefs.take(2).indexed)
              Positioned(
                left: libre / 2 - 84 + (chefs.length > 1 ? i * 130 - 65 : 0),
                bottom: 2,
                child: ChefFigura(
                  apariencia: chef,
                  pose: PoseChef.triste,
                  alto: 276,
                ),
              ),
            Positioned(
              right: margen,
              top: 0,
              bottom: 0,
              width: panel,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextoContorno(
                        titulo,
                        tamano: 34,
                        color: Colors.white,
                        borde: const Color(0xFF2A0A3C),
                      ),
                      const SizedBox(height: 10),
                      Papel(
                        padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconoJuego(
                                  motivo == MotivoDerrota.clientesEnojados
                                      ? Icono.vidaPerdida
                                      : Icono.estrellaVacia,
                                  tam: 38,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    detalle,
                                    style: CocinaTexto.display(17).copyWith(
                                      color: CocinaColores.tintaTitulo,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            _BarraHaciaMeta(
                              monedas: estado.monedas,
                              meta: meta,
                            ),
                            const SizedBox(height: 11),
                            _Consejo(_consejo),
                            const SizedBox(height: 10),
                            Text(
                              ganado == null
                                  ? 'Ganaste ${formatoMonedas(estado.monedas)}'
                                  : 'Ganaste ${formatoMonedas(ganado.monedas)} y ${ganado.xp} XP',
                              style: CocinaTexto.ui(
                                tamano: 13,
                                color: CocinaColores.tintaApoyo,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            flex: alRepetir == null ? 1 : 0,
                            child: BotonCaramelo(
                              texto: 'Salir',
                              tonos: Tonos.crema,
                              alto: 54,
                              ancho: 118,
                              alPresionar: alSalir,
                            ),
                          ),
                          if (alRepetir != null) ...[
                            const SizedBox(width: 12),
                            Expanded(
                              child: BotonCaramelo(
                                texto: 'Reintentar',
                                alto: 54,
                                tamanoTexto: 27,
                                alPresionar: alRepetir,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BarraHaciaMeta extends StatelessWidget {
  const _BarraHaciaMeta({required this.monedas, required this.meta});

  final int monedas;
  final int meta;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Llevas ${formatoMonedas(monedas)} de ${formatoMonedas(meta)}',
    child: Container(
      height: 18,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: const Color(0xFFEAD9BC),
        borderRadius: BorderRadius.circular(9),
      ),
      child: FractionallySizedBox(
        widthFactor: (monedas / meta).clamp(0.0, 1.0),
        heightFactor: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFE680), Color(0xFFFFB81C)],
            ),
          ),
        ),
      ),
    ),
  );
}

class _Consejo extends StatelessWidget {
  const _Consejo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    TextStyle letra(FontWeight peso) =>
        CocinaTexto.ui(tamano: 13, peso: peso, color: const Color(0xFF0A4F4A));
    return Container(
      padding: const EdgeInsets.fromLTRB(9, 8, 11, 9),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F5F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CocinaColores.turquesaTalavera, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconoJuego(Icono.consejo, tam: 27),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: 'Consejo: ', style: letra(FontWeight.w700)),
                  TextSpan(text: texto, style: letra(FontWeight.w500)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/panel_madera.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../partida/domain/estado_partida.dart';
import '../../partida/presentation/escena/escena_partida.dart';
import '../../partida/presentation/escena/geometria.dart';
import '../../partida/presentation/textos_partida.dart';
import '../../partida/presentation/widgets/capas_partida.dart';
import '../../partida/presentation/widgets/hud_partida.dart';
import '../../partida/presentation/widgets/resultado_partida_overlay.dart';
import '../../partida/presentation/widgets/sonido_partida.dart';
import '../application/sala_providers.dart';
import '../domain/sala.dart';

/// La partida en pareja: cooperativo o versus según la sala.
class PartidaParejaScreen extends ConsumerWidget {
  const PartidaParejaScreen({super.key, required this.codigo});

  final String codigo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Revancha: la sala regresa a la espera y los dos vuelven a ella.
    ref.listen(salaProvider(codigo), (_, actual) {
      if (actual.value?.estado == EstadoSala.esperando) {
        SalaRoute(codigo: codigo).go(context);
      }
    });
    final sala = ref.watch(salaProvider(codigo)).value;
    final uid = ref.watch(miUidProvider);
    if (sala == null || uid == null) {
      return Scaffold(
        backgroundColor: CocinaColores.moradoJamaica,
        body: Center(
          child: PanelMadera(
            titulo: 'La sala se cerró',
            ancho: 340,
            child: BotonCaramelo(
              texto: 'Salir',
              alPresionar: () => const ParejaRoute().go(context),
            ),
          ),
        ),
      );
    }
    return sala.modo == ModoPareja.versus
        ? PartidaVersusVista(sala: sala, uid: uid)
        : PartidaCoopVista(sala: sala, uid: uid);
  }
}

/// Lleva el reloj de la partida: llama [alAvanzar] en cada frame.
mixin RelojDePartida<T extends ConsumerStatefulWidget>
    on ConsumerState<T>, SingleTickerProviderStateMixin<T> {
  late final Ticker _ticker = createTicker(_tick);
  Duration _anterior = Duration.zero;

  void alAvanzar(Duration dt);

  void _tick(Duration t) {
    final dt = t - _anterior;
    _anterior = t;
    if (dt > Duration.zero) alAvanzar(dt);
  }

  @override
  void initState() {
    super.initState();
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
}

AccionesPartida _acciones(void Function(ToqueCoop) tocar, bool vibrar) {
  void t(ToqueCoop toque) {
    if (vibrar) HapticFeedback.selectionClick();
    tocar(toque);
  }

  return AccionesPartida(
    tocar: (accion) => t(ToqueCoop.cocina(accion)),
    powerUp: (p) => t(ToqueCoop.powerUp(p)),
  );
}

// ---------------------------------------------------------------------------
// Versus
// ---------------------------------------------------------------------------

class PartidaVersusVista extends ConsumerStatefulWidget {
  const PartidaVersusVista({super.key, required this.sala, required this.uid});

  final Sala sala;
  final String uid;

  @override
  ConsumerState<PartidaVersusVista> createState() => _PartidaVersusVistaState();
}

class _PartidaVersusVistaState extends ConsumerState<PartidaVersusVista>
    with SingleTickerProviderStateMixin, RelojDePartida {
  // Si el rival se fue, se puede terminar la partida de todos modos.
  bool _siguioSolo = false;

  PartidaVersusControllerProvider get _provider =>
      partidaVersusControllerProvider(
        codigo: widget.sala.codigo,
        semilla: widget.sala.semilla,
        nivelId: widget.sala.nivelId,
      );

  @override
  void alAvanzar(Duration dt) => ref.read(_provider.notifier).avanzar(dt);

  @override
  Widget build(BuildContext context) {
    ref.listen(_provider.select((e) => e.terminada), (_, terminada) {
      if (terminada) {
        ref
            .read(progresoControllerProvider.notifier)
            .registrarPartida(ref.read(_provider), conEstrellas: false);
      }
    });
    final estado = ref.watch(_provider);
    final sala = widget.sala;
    final yo = sala.jugador(widget.uid);
    final rival = sala.rivalDe(widget.uid);
    final marcadorRival = rival == null ? null : sala.marcadores[rival.uid];
    final rivalSeFue = rival == null || !rival.conectado;
    final conectado = ref.watch(conexionProvider).value ?? true;
    final acciones = _acciones(
      ref.read(_provider.notifier).tocar,
      ref.watch(vibracionActivaProvider),
    );
    final ambosTerminaron =
        estado.terminada && (marcadorRival?.terminado ?? false);

    return SonidoDePartida(
      estado: estado,
      child: Scaffold(
        backgroundColor: CocinaColores.tintaMole,
        body: Stack(
          children: [
            Positioned.fill(
              child: EscenaPartida(
                estado: estado,
                acciones: acciones,
                // Sin botón de pausa el contador queda más a la izquierda.
                monedasEn: const Offset(170, 25),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: HudPartida(
                estado: estado,
                alPausar: null,
                mostrarReto: false,
                alUsarPowerUp: acciones.powerUp,
                extra: rival == null
                    ? null
                    : FichaRival(
                        rival: rival,
                        monedas: marcadorRival?.monedas ?? 0,
                        meta: estado.nivel.metas.last,
                        emote: sala.emotes[rival.uid],
                        alMandarEmote: (e) => ref
                            .read(salaControllerProvider.notifier)
                            .emote(sala.codigo, e),
                      ),
              ),
            ),
            if (estado.enRush) const Positioned.fill(child: BordeRush()),
            if (estado.enCuentaRegresiva)
              Positioned.fill(
                child: CuentaRegresiva(
                  segundos: estado.segundosCuenta,
                  nivel: 'Versus contra ${rival?.nombre ?? 'tu rival'}',
                ),
              ),
            if (!conectado) const Positioned.fill(child: AvisoReconectando()),
            if (rivalSeFue && !_siguioSolo && !estado.terminada)
              Positioned.fill(
                child: AvisoCompaSalio(
                  titulo: 'Tu rival se salió',
                  detalle: 'Puedes terminar tu partida o salir.',
                  alSeguir: () => setState(() => _siguioSolo = true),
                  alSalir: () => _salir(context),
                ),
              ),
            if (estado.terminada)
              Positioned.fill(
                child: ResultadoVersus(
                  estado: estado,
                  yo: yo?.nombre ?? 'Tú',
                  rival: rival?.nombre ?? 'Tu rival',
                  monedasRival: marcadorRival?.monedas ?? 0,
                  clientesRival: marcadorRival?.clientes ?? 0,
                  esperando: !ambosTerminaron && !rivalSeFue,
                  puedeRevancha: sala.anfitrion == widget.uid && !rivalSeFue,
                  alRevancha: () => ref
                      .read(salaControllerProvider.notifier)
                      .revancha(sala.codigo),
                  alSalir: () => _salir(context),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _salir(BuildContext context) {
    ref.read(salaControllerProvider.notifier).salir(widget.sala.codigo);
    const InicioRoute().go(context);
  }
}

/// Ficha del rival en el HUD: avatar, monedas y emotes.
class FichaRival extends StatefulWidget {
  const FichaRival({
    super.key,
    required this.rival,
    required this.monedas,
    required this.meta,
    required this.emote,
    required this.alMandarEmote,
  });

  final JugadorSala rival;
  final int monedas;
  final int meta;
  final EmoteEnviado? emote;
  final void Function(Emote) alMandarEmote;

  @override
  State<FichaRival> createState() => _FichaRivalState();
}

class _FichaRivalState extends State<FichaRival> {
  // Visual: si el menú de emotes está abierto y el último emote visto.
  bool _abierto = false;
  int? _vistoMomento;
  bool _mostrandoEmote = false;

  @override
  void didUpdateWidget(FichaRival old) {
    super.didUpdateWidget(old);
    final e = widget.emote;
    if (e != null && e.momento != _vistoMomento) {
      _vistoMomento = e.momento;
      _mostrandoEmote = true;
      Future.delayed(const Duration(milliseconds: 2500), () {
        if (mounted) setState(() => _mostrandoEmote = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final emote = widget.emote;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 38,
          padding: const EdgeInsets.only(left: 2, right: 6),
          decoration: BoxDecoration(
            color: CocinaColores.cremaTortilla,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AvatarChef(apariencia: widget.rival.apariencia, tam: 30),
              const SizedBox(width: 4),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.rival.nombre} · ${formatoMonedas(widget.monedas)}',
                    style: CocinaTexto.ui(tamano: 11, peso: FontWeight.w700),
                  ),
                  SizedBox(
                    width: 70,
                    height: 6,
                    child: LinearProgressIndicator(
                      value: (widget.monedas / widget.meta).clamp(0, 1),
                      color: CocinaColores.rosaMexicano,
                      backgroundColor: const Color(0xFFE8D9B8),
                    ),
                  ),
                ],
              ),
              IconButton(
                tooltip: 'Mandar emote',
                visualDensity: VisualDensity.compact,
                iconSize: 20,
                onPressed: () => setState(() => _abierto = !_abierto),
                icon: const Icon(Icons.emoji_emotions_rounded),
              ),
            ],
          ),
        ),
        if (_mostrandoEmote && emote != null)
          Positioned(
            left: -6,
            top: 36,
            child: BurbujaEmote(emote: emote.emote),
          ),
        if (_abierto)
          Positioned(
            right: 0,
            top: 42,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: CocinaColores.cremaTortilla,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
              ),
              child: Row(
                children: [
                  for (final e in Emote.values)
                    GestureDetector(
                      onTap: () {
                        widget.alMandarEmote(e);
                        setState(() => _abierto = false);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: BurbujaEmote(emote: e),
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class BurbujaEmote extends StatelessWidget {
  const BurbujaEmote({super.key, required this.emote});

  final Emote emote;

  @override
  Widget build(BuildContext context) {
    final (icono, color, nombre) = switch (emote) {
      Emote.fuego => (
        Icons.local_fire_department_rounded,
        CocinaColores.naranjaPapaya,
        'Fuego',
      ),
      Emote.risa => (
        Icons.sentiment_very_satisfied_rounded,
        CocinaColores.amarilloMostaza,
        'Risa',
      ),
      Emote.susto => (
        Icons.sentiment_very_dissatisfied_rounded,
        const Color(0xFF5FC2EE),
        'Susto',
      ),
      Emote.aplauso => (
        Icons.celebration_rounded,
        CocinaColores.rosaMexicano,
        'Aplausos',
      ),
    };
    return Semantics(
      label: nombre,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: CocinaColores.tintaMole, width: 2),
        ),
        child: Icon(icono, color: color, size: 26),
      ),
    );
  }
}

class ResultadoVersus extends StatelessWidget {
  const ResultadoVersus({
    super.key,
    required this.estado,
    required this.yo,
    required this.rival,
    required this.monedasRival,
    required this.clientesRival,
    required this.esperando,
    required this.puedeRevancha,
    required this.alRevancha,
    required this.alSalir,
  });

  final EstadoPartida estado;
  final String yo;
  final String rival;
  final int monedasRival;
  final int clientesRival;
  final bool esperando;
  final bool puedeRevancha;
  final VoidCallback alRevancha;
  final VoidCallback alSalir;

  @override
  Widget build(BuildContext context) {
    final gane = estado.monedas >= monedasRival;
    final titulo = esperando
        ? 'Esperando a $rival…'
        : estado.monedas == monedasRival
        ? '¡Empate!'
        : gane
        ? '¡Ganaste!'
        : '¡Ganó $rival!';
    return ColoredBox(
      color: CocinaColores.tintaMole.withValues(alpha: .6),
      child: Center(
        child: PanelMadera(
          titulo: titulo,
          colorListon: gane
              ? CocinaColores.verdeAguacate
              : CocinaColores.rosaMexicano,
          ancho: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!esperando && gane && estado.monedas != monedasRival)
                const Icon(
                  Icons.emoji_events_rounded,
                  size: 48,
                  color: CocinaColores.amarilloMostaza,
                ),
              _Comparacion(
                etiqueta: 'Monedas',
                yo: formatoMonedas(estado.monedas),
                rival: esperando ? '…' : formatoMonedas(monedasRival),
              ),
              _Comparacion(
                etiqueta: 'Clientes atendidos',
                yo: '${estado.clientesAtendidos}',
                rival: esperando ? '…' : '$clientesRival',
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    yo,
                    style: CocinaTexto.ui(
                      peso: FontWeight.w700,
                      color: CocinaColores.turquesaTalavera,
                    ),
                  ),
                  Text(
                    rival,
                    style: CocinaTexto.ui(
                      peso: FontWeight.w700,
                      color: CocinaColores.rosaMexicano,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: BotonCaramelo(
                      texto: 'Salir',
                      color: CocinaColores.moradoJamaica,
                      alto: 50,
                      tamanoTexto: 19,
                      alPresionar: alSalir,
                    ),
                  ),
                  if (puedeRevancha && !esperando) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: BotonCaramelo(
                        texto: '¡Revancha!',
                        color: CocinaColores.rojoJitomate,
                        alto: 50,
                        tamanoTexto: 20,
                        alPresionar: alRevancha,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Comparacion extends StatelessWidget {
  const _Comparacion({
    required this.etiqueta,
    required this.yo,
    required this.rival,
  });

  final String etiqueta;
  final String yo;
  final String rival;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      height: 34,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2CFA8), width: 2),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Center(child: Text(yo, style: CocinaTexto.display(18))),
          ),
          Expanded(
            child: Center(
              child: Text(etiqueta, style: CocinaTexto.ui(tamano: 12)),
            ),
          ),
          SizedBox(
            width: 90,
            child: Center(child: Text(rival, style: CocinaTexto.display(18))),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Cooperativo
// ---------------------------------------------------------------------------

class PartidaCoopVista extends ConsumerStatefulWidget {
  const PartidaCoopVista({super.key, required this.sala, required this.uid});

  final Sala sala;
  final String uid;

  @override
  ConsumerState<PartidaCoopVista> createState() => _PartidaCoopVistaState();
}

class _PartidaCoopVistaState extends ConsumerState<PartidaCoopVista>
    with SingleTickerProviderStateMixin, RelojDePartida {
  bool _siguioSolo = false;

  bool get _anfitrion => widget.sala.anfitrion == widget.uid;

  PartidaCoopControllerProvider get _provider => partidaCoopControllerProvider(
    codigo: widget.sala.codigo,
    semilla: widget.sala.semilla,
    nivelId: widget.sala.nivelId,
    anfitrion: _anfitrion,
  );

  @override
  void alAvanzar(Duration dt) => ref.read(_provider.notifier).avanzar(dt);

  @override
  Widget build(BuildContext context) {
    ref.listen(_provider.select((e) => e.terminada), (_, terminada) {
      if (terminada) {
        ref
            .read(progresoControllerProvider.notifier)
            .registrarPartida(ref.read(_provider), conEstrellas: false);
      }
    });
    final estado = ref.watch(_provider);
    final sala = widget.sala;
    final jugadores = sala.jugadores.values.toList()
      ..sort((a, b) => a.numero.compareTo(b.numero));
    final compa = sala.rivalDe(widget.uid);
    final compaSeFue = compa == null || !compa.conectado;
    final conectado = ref.watch(conexionProvider).value ?? true;
    final acciones = _acciones(
      ref.read(_provider.notifier).tocar,
      ref.watch(vibracionActivaProvider),
    );

    return SonidoDePartida(
      estado: estado,
      child: Scaffold(
        backgroundColor: CocinaColores.tintaMole,
        body: Stack(
          children: [
            Positioned.fill(
              child: EscenaPartida(
                estado: estado,
                acciones: acciones,
                // Sin botón de pausa el contador queda más a la izquierda.
                monedasEn: const Offset(170, 25),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: HudPartida(
                estado: estado,
                alPausar: null,
                mostrarReto: false,
                alUsarPowerUp: acciones.powerUp,
                extra: compa == null
                    ? null
                    : Container(
                        height: 38,
                        padding: const EdgeInsets.only(left: 2, right: 10),
                        decoration: BoxDecoration(
                          color: CocinaColores.cremaTortilla,
                          borderRadius: BorderRadius.circular(19),
                          border: Border.all(
                            color: CocinaColores.tintaMole,
                            width: 2.5,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AvatarChef(apariencia: compa.apariencia, tam: 30),
                            const SizedBox(width: 4),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  compa.nombre,
                                  style: CocinaTexto.ui(
                                    tamano: 12,
                                    peso: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  compa.conectado
                                      ? 'En línea'
                                      : 'Reconectando…',
                                  style: CocinaTexto.ui(
                                    tamano: 10,
                                    color: compa.conectado
                                        ? const Color(0xFF3D7A1E)
                                        : CocinaColores.naranjaPapaya,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
              ),
            ),
            if (estado.enRush) const Positioned.fill(child: BordeRush()),
            if (estado.enCuentaRegresiva)
              Positioned.fill(
                child: CuentaRegresiva(
                  segundos: estado.segundosCuenta,
                  nivel: 'Cooperativo con ${compa?.nombre ?? 'tu compa'}',
                ),
              ),
            if (!conectado) const Positioned.fill(child: AvisoReconectando()),
            if (compaSeFue && !_siguioSolo && !estado.terminada)
              Positioned.fill(
                child: AvisoCompaSalio(
                  titulo: _anfitrion
                      ? 'Tu compa se salió'
                      : 'El anfitrión se salió',
                  detalle: _anfitrion
                      ? 'Puedes terminar el turno solo o salir.'
                      : 'La partida vive en su teléfono; sin él no puede seguir.',
                  alSeguir: _anfitrion
                      ? () => setState(() => _siguioSolo = true)
                      : null,
                  alSalir: () => _salir(context),
                ),
              ),
            if (estado.terminada)
              Positioned.fill(
                child: ResultadoPartidaOverlay(
                  estado: estado,
                  recompensa: ref.watch(ultimaRecompensaProvider),
                  chefs: [for (final j in jugadores) j.apariencia],
                  alSalir: () => _salir(context),
                  alRepetir: _anfitrion && !compaSeFue
                      ? () => ref
                            .read(salaControllerProvider.notifier)
                            .revancha(sala.codigo)
                      : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _salir(BuildContext context) {
    ref.read(salaControllerProvider.notifier).salir(widget.sala.codigo);
    const InicioRoute().go(context);
  }
}

// ---------------------------------------------------------------------------
// Avisos de conexión
// ---------------------------------------------------------------------------

class AvisoReconectando extends StatelessWidget {
  const AvisoReconectando({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: CocinaColores.tintaMole.withValues(alpha: .6),
      child: Center(
        child: PanelMadera(
          ancho: 330,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                color: CocinaColores.naranjaPapaya,
              ),
              const SizedBox(height: 8),
              const TextoContorno(
                'Reconectando…',
                tamano: 26,
                color: CocinaColores.naranjaPapaya,
              ),
              Text(
                'Se cortó la señal. En cuanto regrese, sigues donde ibas.',
                textAlign: TextAlign.center,
                style: CocinaTexto.ui(tamano: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AvisoCompaSalio extends StatelessWidget {
  const AvisoCompaSalio({
    super.key,
    required this.titulo,
    required this.detalle,
    required this.alSeguir,
    required this.alSalir,
  });

  final String titulo;
  final String detalle;
  final VoidCallback? alSeguir;
  final VoidCallback alSalir;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: CocinaColores.tintaMole.withValues(alpha: .6),
      child: Center(
        child: PanelMadera(
          titulo: titulo,
          colorListon: CocinaColores.rosaMexicano,
          ancho: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                detalle,
                textAlign: TextAlign.center,
                style: CocinaTexto.ui(tamano: 14),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  if (alSeguir != null) ...[
                    Expanded(
                      child: BotonCaramelo(
                        texto: 'Seguir solo',
                        alto: 48,
                        tamanoTexto: 18,
                        alPresionar: alSeguir,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: BotonCaramelo(
                      texto: 'Salir',
                      color: CocinaColores.rojoJitomate,
                      alto: 48,
                      tamanoTexto: 18,
                      alPresionar: alSalir,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

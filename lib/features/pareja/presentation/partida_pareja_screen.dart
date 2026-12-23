import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_chef.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/confeti.dart';
import '../../../shared/presentation/widgets/dialogo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/apariencia_chef.dart';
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
        backgroundColor: CocinaColores.moradoNoche,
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
                  yo: yo,
                  rival: rival,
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
        FichaCompa(
          jugador: widget.rival,
          detalle: _BarraRival(monedas: widget.monedas, meta: widget.meta),
          texto: '${widget.rival.nombre} · ${formatoMonedas(widget.monedas)}',
          alFinal: Presionable(
            etiqueta: 'Mandar una carita',
            alPresionar: () => setState(() => _abierto = !_abierto),
            builder: (context, hundido) => Padding(
              padding: const EdgeInsets.fromLTRB(5, 5, 3, 5),
              child: Transform.scale(
                scale: hundido ? .9 : 1,
                child: const IconoJuego(Icono.risa, tam: 24),
              ),
            ),
          ),
        ),
        if (_mostrandoEmote && emote != null)
          Positioned(
            left: -6,
            top: 38,
            child: BurbujaEmote(emote: emote.emote),
          ),
        if (_abierto)
          Positioned(
            right: 0,
            top: 43,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: decoracionNoche(26),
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

class _BarraRival extends StatelessWidget {
  const _BarraRival({required this.monedas, required this.meta});

  final int monedas;
  final int meta;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 78,
    height: 7,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: LinearProgressIndicator(
        value: (monedas / meta).clamp(0, 1).toDouble(),
        color: const Color(0xFFFF7DBB),
        backgroundColor: const Color(0xFF2A0A3C),
      ),
    ),
  );
}

/// Con quién juegas, en la barra de arriba: su chef, su nombre y cómo va.
class FichaCompa extends StatelessWidget {
  const FichaCompa({
    super.key,
    required this.jugador,
    required this.texto,
    required this.detalle,
    this.alFinal,
  });

  final JugadorSala jugador;
  final String texto;
  final Widget detalle;
  final Widget? alFinal;

  @override
  Widget build(BuildContext context) => Container(
    height: 38,
    padding: EdgeInsets.only(left: 3, right: alFinal == null ? 12 : 2),
    decoration: decoracionNoche(19),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AvatarChef(apariencia: jugador.apariencia, tam: 29),
        const SizedBox(width: 6),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              texto,
              style: CocinaTexto.display(12).copyWith(color: Colors.white),
            ),
            const SizedBox(height: 2),
            detalle,
          ],
        ),
        ?alFinal,
      ],
    ),
  );
}

class BurbujaEmote extends StatelessWidget {
  const BurbujaEmote({super.key, required this.emote});

  final Emote emote;

  @override
  Widget build(BuildContext context) {
    final (icono, nombre) = switch (emote) {
      Emote.fuego => (Icono.flama, 'Fuego'),
      Emote.risa => (Icono.risa, 'Risa'),
      Emote.susto => (Icono.susto, 'Susto'),
      Emote.aplauso => (Icono.aplauso, 'Aplausos'),
    };
    return Semantics(
      label: nombre,
      child: Container(
        width: 42,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFDF6),
          shape: BoxShape.circle,
          border: Border.all(color: CocinaColores.orillaPapel, width: 2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x4D1A0A05),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: IconoJuego(icono, tam: 29),
      ),
    );
  }
}

/// Cómo quedó el versus: los dos chefs, sus monedas y sus clientes.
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
  final JugadorSala? yo;
  final JugadorSala? rival;
  final int monedasRival;
  final int clientesRival;
  final bool esperando;
  final bool puedeRevancha;
  final VoidCallback alRevancha;
  final VoidCallback alSalir;

  @override
  Widget build(BuildContext context) {
    final suNombre = rival?.nombre ?? 'Tu rival';
    final empate = estado.monedas == monedasRival;
    final gane = !esperando && estado.monedas > monedasRival;
    final perdi = !esperando && estado.monedas < monedasRival;
    final titulo = esperando
        ? 'Esperando a $suNombre…'
        : empate
        ? '¡Empate!'
        : gane
        ? '¡Ganaste!'
        : '¡Ganó $suNombre!';
    return ColoredBox(
      color: veloPregunta,
      child: Stack(
        children: [
          if (gane || (empate && !esperando)) const Confeti(),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _ChefVersus(
                  jugador: yo,
                  numero: yo?.numero ?? 1,
                  pose: esperando
                      ? PoseChef.espera
                      : perdi
                      ? PoseChef.triste
                      : PoseChef.festeja,
                ),
                PanelMadera(
                  titulo: titulo,
                  tonos: esperando
                      ? Tonos.morado
                      : perdi
                      ? Tonos.rosa
                      : Tonos.verde,
                  ancho: 380,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 48,
                        child: gane
                            ? const IconoJuego(Icono.trofeo, tam: 48)
                            : Center(
                                child: Text(
                                  esperando
                                      ? 'Todavía le quedan clientes.'
                                      : empate
                                      ? 'Quedaron igualitos.'
                                      : 'Estuvo cerca. ¡Pídele la revancha!',
                                  style: CocinaTexto.ui(
                                    tamano: 15,
                                    color: CocinaColores.tintaApoyo,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(height: 6),
                      _Comparacion(
                        etiqueta: 'Monedas',
                        yo: formatoMonedas(estado.monedas),
                        rival: esperando ? '…' : formatoMonedas(monedasRival),
                        gano: esperando ? 0 : estado.monedas - monedasRival,
                      ),
                      const SizedBox(height: 6),
                      _Comparacion(
                        etiqueta: 'Clientes',
                        yo: '${estado.clientesAtendidos}',
                        rival: esperando ? '…' : '$clientesRival',
                        gano: esperando
                            ? 0
                            : estado.clientesAtendidos - clientesRival,
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: BotonCaramelo(
                              texto: 'Salir',
                              tonos: Tonos.crema,
                              tamanoTexto: 20,
                              alPresionar: alSalir,
                            ),
                          ),
                          if (puedeRevancha && !esperando) ...[
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 2,
                              child: BotonCaramelo(
                                texto: '¡Revancha!',
                                tamanoTexto: 23,
                                alPresionar: alRevancha,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                _ChefVersus(
                  jugador: rival,
                  numero: rival?.numero ?? 2,
                  pose: gane
                      ? PoseChef.triste
                      : esperando
                      ? PoseChef.espera
                      : PoseChef.festeja,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChefVersus extends StatelessWidget {
  const _ChefVersus({
    required this.jugador,
    required this.numero,
    required this.pose,
  });

  final JugadorSala? jugador;
  final int numero;
  final PoseChef pose;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 168,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ChefFigura(
          apariencia: jugador?.apariencia ?? const AparienciaChef(),
          pose: pose,
          jugador: numero,
          alto: 232,
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 5),
          decoration: decoracionNoche(16),
          child: Text(
            jugador?.nombre ?? 'Tu rival',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CocinaTexto.display(16).copyWith(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}

/// Un renglón con lo de cada quien; el mejor va en verde.
class _Comparacion extends StatelessWidget {
  const _Comparacion({
    required this.etiqueta,
    required this.yo,
    required this.rival,
    required this.gano,
  });

  final String etiqueta;
  final String yo;
  final String rival;

  /// Mayor a 0 si lo mío es mejor; menor, si lo del rival.
  final int gano;

  @override
  Widget build(BuildContext context) {
    Widget lado(String texto, bool mejor) => Container(
      width: 104,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: mejor ? const Color(0xFFE6F8D3) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: mejor ? const Color(0xFF3F8A1B) : const Color(0xFFC9A06A),
          width: 2,
        ),
      ),
      child: Text(
        texto,
        style: CocinaTexto.display(20).copyWith(
          color: mejor ? const Color(0xFF22500B) : CocinaColores.tintaTitulo,
        ),
      ),
    );
    return Row(
      children: [
        lado(yo, gano > 0),
        Expanded(
          child: Text(
            etiqueta,
            textAlign: TextAlign.center,
            style: CocinaTexto.ui(
              tamano: 14,
              peso: FontWeight.w700,
              color: CocinaColores.tintaApoyo,
            ),
          ),
        ),
        lado(rival, gano < 0),
      ],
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
                    : FichaCompa(
                        jugador: compa,
                        texto: compa.nombre,
                        detalle: Text(
                          compa.conectado ? 'En línea' : 'Reconectando…',
                          style: CocinaTexto.ui(
                            tamano: 10.5,
                            peso: FontWeight.w700,
                            color: compa.conectado
                                ? const Color(0xFFA8EC78)
                                : const Color(0xFFFFC76B),
                          ).copyWith(height: 1),
                        ),
                      ),
              ),
            ),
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
      color: veloPregunta,
      child: Center(
        child: PanelMadera(
          ancho: 330,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                color: CocinaColores.moradoJamaica,
              ),
              const SizedBox(height: 10),
              Text(
                'Reconectando…',
                style: CocinaTexto.display(25)
                    .copyWith(color: CocinaColores.tintaTitulo),
              ),
              const SizedBox(height: 4),
              Text(
                'Se cortó la señal. En cuanto regrese, sigues donde ibas.',
                textAlign: TextAlign.center,
                style: CocinaTexto.ui(
                  tamano: 14.5,
                  peso: FontWeight.w500,
                  color: CocinaColores.tintaApoyo,
                ),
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
      color: veloPregunta,
      child: Center(
        child: PanelMadera(
          titulo: titulo,
          tonos: Tonos.rosa,
          ancho: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                detalle,
                textAlign: TextAlign.center,
                style: CocinaTexto.ui(
                  tamano: 14.5,
                  peso: FontWeight.w500,
                  color: CocinaColores.tintaApoyo,
                ),
              ),
              const SizedBox(height: 14),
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
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: BotonCaramelo(
                      texto: 'Salir',
                      tonos: alSeguir == null ? Tonos.verde : Tonos.crema,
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

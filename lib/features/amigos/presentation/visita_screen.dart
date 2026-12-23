import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/dialogo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../truck/presentation/truck_del_jugador.dart';
import '../../truck/presentation/ventana_cocina.dart';
import '../application/amigos_providers.dart';
import '../domain/perfil_publico.dart';

const _anchoPanel = 206.0;

/// Visita al truck de un amigo: por fuera en su calle o por dentro, con su
/// chef. Se le puede dar "me gusta", invitar a jugar, reportar o quitar.
class VisitaScreen extends ConsumerStatefulWidget {
  const VisitaScreen({super.key, required this.uid, this.adentro = false});

  final String uid;
  final bool adentro;

  @override
  ConsumerState<VisitaScreen> createState() => _VisitaScreenState();
}

class _VisitaScreenState extends ConsumerState<VisitaScreen> {
  late bool _adentro = widget.adentro;
  bool _leGusto = false;

  Future<void> _reportar(String nombre) async {
    final motivo = await preguntar<String>(
      context,
      titulo: '¿Qué pasa con $nombre?',
      opciones: const [
        ('Su nombre es ofensivo', 'Nombre ofensivo', Tonos.crema),
        (
          'El nombre del truck es ofensivo',
          'Nombre del truck ofensivo',
          Tonos.crema,
        ),
        ('Otra cosa', 'Otra cosa', Tonos.crema),
      ],
    );
    if (motivo == null) return;
    await ref
        .read(amigosControllerProvider.notifier)
        .reportar(widget.uid, motivo);
    if (mounted) avisar(context, 'Gracias, lo vamos a revisar.');
  }

  Future<void> _quitar(String nombre) async {
    final si = await preguntar<bool>(
      context,
      titulo: '¿Quitar a $nombre?',
      texto: 'Ya no van a verse en la lista de amigos.',
      opciones: const [
        ('Mejor no', false, Tonos.crema),
        ('Sí, quitar', true, Tonos.rojo),
      ],
    );
    if (si != true) return;
    await ref.read(amigosControllerProvider.notifier).quitar(widget.uid);
    if (mounted) const AmigosRoute().go(context);
  }

  Future<void> _invitar() async {
    final sala = await ref
        .read(amigosControllerProvider.notifier)
        .invitar(widget.uid);
    if (sala != null && mounted) SalaRoute(codigo: sala).go(context);
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilPublicoProvider(widget.uid)).value;
    final presencia =
        ref.watch(presenciaDeProvider(widget.uid)).value ?? const Presencia();
    final likes = ref.watch(likesDeProvider(widget.uid)).value ?? 0;
    final estado = ref.watch(amigosControllerProvider);
    final control = ref.read(amigosControllerProvider.notifier);
    final nombre = perfil?.nombre ?? '…';
    return FondoMenu(
      adornos: [if (perfil != null) _Escena(perfil: perfil, adentro: _adentro)],
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'El truck de $nombre',
            aviso: estado.mensajeDeError,
            alVolver: () => const AmigosRoute().go(context),
            derecha: [
              SizedBox(
                width: 184,
                child: Selector(
                  noche: true,
                  alto: 40,
                  opciones: const [
                    (false, 'Afuera', null),
                    (true, 'Adentro', null),
                  ],
                  elegida: _adentro,
                  tonos: (_) => Tonos.oro,
                  alElegir: (v) => setState(() => _adentro = v),
                ),
              ),
            ],
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: _anchoPanel,
                height: 296,
                child: Papel(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 64,
                        child: perfil == null
                            ? null
                            : Center(
                                child: AvatarChef(
                                  apariencia: perfil.chef,
                                  tam: 64,
                                  enLinea: presencia.enLinea,
                                ),
                              ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        nombre,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: CocinaTexto.display(22)
                            .copyWith(color: CocinaColores.tintaTitulo),
                      ),
                      Text(
                        [
                          if (perfil != null) 'Nivel ${perfil.nivel}',
                          presencia.enLinea ? 'en línea' : 'desconectado',
                        ].join(' · '),
                        textAlign: TextAlign.center,
                        style: CocinaTexto.ui(
                          tamano: 13,
                          peso: FontWeight.w700,
                          color: presencia.enLinea
                              ? const Color(0xFF2F7A12)
                              : const Color(0xFF7A5C48),
                        ),
                      ),
                      const Spacer(),
                      BotonCaramelo(
                        texto: _leGusto
                            ? '¡Te gusta! · $likes'
                            : 'Me gusta · $likes',
                        icono: const IconoJuego(Icono.corazon, tam: 21),
                        alto: 44,
                        radio: 14,
                        tamanoTexto: 18,
                        tonos: Tonos.rosa,
                        alPresionar: _leGusto
                            ? null
                            : () {
                                setState(() => _leGusto = true);
                                control.darLike(widget.uid);
                              },
                      ),
                      const SizedBox(height: 10),
                      if (presencia.enLinea)
                        BotonCaramelo(
                          texto: 'Invitar a jugar',
                          alto: 47,
                          radio: 15,
                          tamanoTexto: 19,
                          alPresionar: estado.isLoading ? null : _invitar,
                        ),
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Enlace('Reportar', alTocar: () => _reportar(nombre)),
                          Enlace('Quitar', alTocar: () => _quitar(nombre)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Escena extends StatelessWidget {
  const _Escena({required this.perfil, required this.adentro});

  final PerfilPublico perfil;
  final bool adentro;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final m = margenDe(context);
      final libre = c.maxWidth - m - _anchoPanel;
      if (adentro) {
        return Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: Color(0x802A0A3C)),
            Positioned(
              left: m,
              width: libre - m - 22,
              top: 62,
              bottom: 14,
              child: Center(child: VentanaCocina(truck: perfil.truck)),
            ),
          ],
        );
      }
      final ancho = math.min(libre - 118, (c.maxHeight - 96) * 460 / 290);
      final e = ancho / 460;
      final x = (libre - ancho - 74) / 2;
      return Stack(
        children: [
          Positioned(
            left: x - 60,
            bottom: 76,
            child: SvgPicture.string(svgFarol, width: 108, height: 186),
          ),
          Positioned(
            left: x + ancho - 6,
            bottom: 66,
            child: SvgPicture.string(svgMacetaBarro, width: 48, height: 62),
          ),
          Positioned(
            left: x,
            bottom: 62 - 28 * e,
            child: TruckDelJugador(truck: perfil.truck, ancho: ancho),
          ),
          Positioned(
            left: x + ancho - 66,
            bottom: 24,
            child: ChefFigura(apariencia: perfil.chef, alto: 192),
          ),
        ],
      );
    },
  );
}

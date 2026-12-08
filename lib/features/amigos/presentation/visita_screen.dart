import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_cocina.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../jugador/presentation/equipo_screen.dart';
import '../../truck/presentation/truck_del_jugador.dart';
import '../application/amigos_providers.dart';
import '../domain/perfil_publico.dart';

/// Visita al truck de un amigo: por fuera y por dentro, con su chef. Se le
/// puede dar "me gusta", invitar a jugar, reportar o quitar.
class VisitaScreen extends ConsumerStatefulWidget {
  const VisitaScreen({super.key, required this.uid});

  final String uid;

  @override
  ConsumerState<VisitaScreen> createState() => _VisitaScreenState();
}

class _VisitaScreenState extends ConsumerState<VisitaScreen> {
  bool _adentro = false;
  bool _leGusto = false;

  Future<void> _reportar(String nombre) async {
    final motivo = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('¿Qué pasa con $nombre?'),
        children: [
          for (final m in const [
            'Nombre ofensivo',
            'Nombre del truck ofensivo',
            'Otra cosa',
          ])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, m),
              child: Text(m),
            ),
        ],
      ),
    );
    if (motivo == null) return;
    await ref
        .read(amigosControllerProvider.notifier)
        .reportar(widget.uid, motivo);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gracias, lo vamos a revisar.')),
      );
    }
  }

  Future<void> _quitar(String nombre) async {
    final si = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('¿Quitar a $nombre de tus amigos?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sí, quitar'),
          ),
        ],
      ),
    );
    if (si != true) return;
    await ref.read(amigosControllerProvider.notifier).quitar(widget.uid);
    if (mounted) const AmigosRoute().go(context);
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
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'El truck de $nombre',
            alVolver: () => const AmigosRoute().go(context),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(40, 4, 40, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _Alternar(
                          adentro: _adentro,
                          alCambiar: (v) => setState(() => _adentro = v),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: perfil == null
                              ? const Center(child: CircularProgressIndicator())
                              : _Escena(perfil: perfil, adentro: _adentro),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 230,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: CocinaColores.cremaTortilla,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: CocinaColores.maderaCajeta,
                          width: 4,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: CocinaColores.tintaMole,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            nombre,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: CocinaTexto.display(20),
                          ),
                          Text(
                            [
                              if (perfil != null) 'Nivel ${perfil.nivel}',
                              if (presencia.enLinea)
                                'en línea'
                              else
                                'fuera de línea',
                            ].join(' · '),
                            style: CocinaTexto.ui(
                              tamano: 13,
                              peso: FontWeight.w600,
                            ),
                          ),
                          if (estado.mensajeDeError != null)
                            Text(
                              estado.mensajeDeError!,
                              style: CocinaTexto.ui(
                                tamano: 12,
                                peso: FontWeight.w700,
                                color: CocinaColores.rojoJitomate,
                              ),
                            ),
                          const Spacer(),
                          BotonCaramelo(
                            texto: _leGusto
                                ? '¡Te gusta! · $likes'
                                : 'Me gusta · $likes',
                            alto: 42,
                            tamanoTexto: 16,
                            color: CocinaColores.rosaMexicano,
                            alPresionar: _leGusto
                                ? null
                                : () {
                                    setState(() => _leGusto = true);
                                    control.darLike(widget.uid);
                                  },
                          ),
                          if (presencia.enLinea) ...[
                            const SizedBox(height: 8),
                            BotonCaramelo(
                              texto: 'Invitar a jugar',
                              alto: 42,
                              tamanoTexto: 16,
                              alPresionar: estado.isLoading
                                  ? null
                                  : () async {
                                      final sala = await control.invitar(
                                        widget.uid,
                                      );
                                      if (sala != null && context.mounted) {
                                        SalaRoute(codigo: sala).go(context);
                                      }
                                    },
                            ),
                          ],
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextButton(
                                  onPressed: () => _reportar(nombre),
                                  child: Text(
                                    'Reportar',
                                    style: CocinaTexto.ui(
                                      tamano: 13,
                                      peso: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: TextButton(
                                  onPressed: () => _quitar(nombre),
                                  child: Text(
                                    'Quitar',
                                    style: CocinaTexto.ui(
                                      tamano: 13,
                                      peso: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Alternar extends StatelessWidget {
  const _Alternar({required this.adentro, required this.alCambiar});

  final bool adentro;
  final ValueChanged<bool> alCambiar;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (final (texto, valor) in const [
          ('Afuera', false),
          ('Adentro', true),
        ])
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Pestana(
              texto: texto,
              activa: adentro == valor,
              alTocar: () => alCambiar(valor),
            ),
          ),
      ],
    );
  }
}

class _Escena extends StatelessWidget {
  const _Escena({required this.perfil, required this.adentro});

  final PerfilPublico perfil;
  final bool adentro;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, caja) {
        final chef = ChefFigura(
          apariencia: perfil.chef,
          alto: caja.maxHeight * .62,
        );
        if (adentro) {
          return Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SvgPicture.string(
                    svgCocinaPorDentro(
                      estilo: perfil.truck.estilo,
                      adornos: perfil.truck.adornos,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              chef,
            ],
          );
        }
        // El chef mide 2/3 de su alto de ancho; el truck, lo que quede.
        final anchoChef = caja.maxHeight * .62 * 2 / 3;
        final ancho = math.min(
          caja.maxHeight * 360 / 230,
          caja.maxWidth - anchoChef - 4,
        );
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TruckDelJugador(truck: perfil.truck, ancho: ancho),
            chef,
          ],
        );
      },
    );
  }
}

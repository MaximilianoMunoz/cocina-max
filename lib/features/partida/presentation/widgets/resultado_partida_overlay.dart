import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/rutas/rutas.dart';
import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../../shared/presentation/widgets/panel_madera.dart';
import '../../application/partida_controller.dart';
import '../../domain/resultado_partida.dart';

/// Aparece encima de la partida cuando termina (victoria o derrota).
class ResultadoPartidaOverlay extends ConsumerWidget {
  const ResultadoPartidaOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultado = ref.watch(
      partidaControllerProvider.select((e) => e.resultado),
    );
    return switch (resultado) {
      PartidaEnCurso() => const SizedBox.shrink(),
      PartidaGanada(:final estrellas) => PanelResultado(
        titulo: '¡Ya quedó!',
        detalle: 'Ganaste $estrellas de 3 estrellas.',
        colorListon: CocinaColores.verdeAguacate,
      ),
      PartidaPerdida(motivo: MotivoDerrota.clientesEnojados) =>
        const PanelResultado(
          titulo: '¡Se fueron enojados!',
          detalle: 'Se te fueron 3 clientes.',
          colorListon: CocinaColores.rojoJitomate,
        ),
      PartidaPerdida(motivo: MotivoDerrota.metaNoAlcanzada) =>
        const PanelResultado(
          titulo: '¡Casi, casi!',
          detalle: 'No llegaste a la meta de la primera estrella.',
          colorListon: CocinaColores.rojoJitomate,
        ),
    };
  }
}

class PanelResultado extends ConsumerWidget {
  const PanelResultado({
    super.key,
    required this.titulo,
    required this.detalle,
    required this.colorListon,
  });

  final String titulo;
  final String detalle;
  final Color colorListon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ColoredBox(
      color: CocinaColores.tintaMole.withValues(alpha: .6),
      child: Center(
        child: PanelMadera(
          titulo: titulo,
          colorListon: colorListon,
          ancho: 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                detalle,
                textAlign: TextAlign.center,
                style: CocinaTexto.ui(tamano: 16, peso: FontWeight.w700),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: BotonCaramelo(
                      texto: 'Salir',
                      color: CocinaColores.rojoJitomate,
                      tamanoTexto: 20,
                      alPresionar: () => const InicioRoute().go(context),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: BotonCaramelo(
                      texto: 'Repetir',
                      tamanoTexto: 20,
                      alPresionar: () => ref
                          .read(partidaControllerProvider.notifier)
                          .reiniciar(),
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

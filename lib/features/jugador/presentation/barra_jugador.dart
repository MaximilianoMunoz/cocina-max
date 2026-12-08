import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/chile_de_oro.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../partida/presentation/textos_partida.dart';
import '../application/perfil_providers.dart';
import '../domain/reglas_progreso.dart';

/// Barra de arriba del inicio: avatar, nombre, nivel, estrellas y monedas.
class BarraJugador extends ConsumerWidget {
  const BarraJugador({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    if (perfil == null) return const SizedBox(height: 52);
    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 6, 40, 0),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: 'Editar tu chef',
            child: GestureDetector(
              onTap: () => const ChefRoute().go(context),
              child: AvatarChef(apariencia: perfil.apariencia, tam: 46),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.fromLTRB(10, 4, 12, 5),
            decoration: BoxDecoration(
              color: CocinaColores.cremaTortilla,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      perfil.nombre,
                      style: CocinaTexto.ui(tamano: 14, peso: FontWeight.w700),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        color: CocinaColores.moradoJamaica,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Nv ${ReglasProgreso.nivelJugador(perfil)}',
                        style: CocinaTexto.display(11)
                            .copyWith(color: CocinaColores.cremaTortilla),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                SizedBox(
                  width: 110,
                  height: 7,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: ReglasProgreso.avanceNivel(perfil),
                      color: CocinaColores.verdeAguacate,
                      backgroundColor: const Color(0xFFE8D9B8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          PildoraDato(
            icono: Icons.star_rounded,
            texto: '${ReglasProgreso.estrellasTotales(perfil)}',
          ),
          const SizedBox(width: 8),
          PildoraDato(
            icono: Icons.monetization_on_rounded,
            texto: formatoMonedas(perfil.monedas),
          ),
          const SizedBox(width: 8),
          PildoraDato(figura: const ChileDeOro(), texto: '${perfil.chiles}'),
        ],
      ),
    );
  }
}

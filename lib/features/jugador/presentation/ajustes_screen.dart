import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/panel_madera.dart';
import '../../sesion/application/sesion_providers.dart';
import '../application/perfil_providers.dart';
import '../domain/reglas_progreso.dart';

/// Ajustes: vibración y la cuenta.
class AjustesScreen extends ConsumerWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    final sesion = ref.watch(sesionActualProvider).value;
    final vibracion = ref.watch(vibracionActivaProvider);
    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Ajustes',
            alVolver: () => const InicioRoute().go(context),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(40, 30, 40, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: PanelMadera(
                      titulo: 'Juego',
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // El panel de madera pinta su fondo: el switch lleva su
                          // propio Material para que se vea el toque.
                          Material(
                            type: MaterialType.transparency,
                            child: SwitchListTile(
                              value: vibracion,
                              onChanged: (v) => ref
                                  .read(progresoControllerProvider.notifier)
                                  .cambiarVibracion(activa: v),
                              title: Text(
                                'Vibración al tocar',
                                style: CocinaTexto.ui(
                                  tamano: 16,
                                  peso: FontWeight.w700,
                                ),
                              ),
                              activeThumbColor: CocinaColores.verdeAguacate,
                            ),
                          ),
                          Text(
                            'Música y efectos de sonido llegan en la siguiente versión.',
                            style: CocinaTexto.ui(
                              tamano: 12,
                              color: const Color(0xFF6B4A36),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: PanelMadera(
                      titulo: 'Cuenta',
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (perfil != null)
                            Row(
                              children: [
                                AvatarChef(
                                  apariencia: perfil.apariencia,
                                  tam: 48,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${perfil.nombre} · Nivel ${ReglasProgreso.nivelJugador(perfil)}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: CocinaTexto.ui(
                                          tamano: 16,
                                          peso: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        sesion?.esInvitado ?? true
                                            ? 'Jugando como invitado'
                                            : 'Cuenta vinculada',
                                        style: CocinaTexto.ui(
                                          tamano: 12,
                                          color: CocinaColores.naranjaPapaya,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          const SizedBox(height: 8),
                          Text(
                            'Tu avance se guarda en la nube con esta sesión de '
                            'invitado. Vincular Google o Apple llega pronto para '
                            'no perderlo al cambiar de teléfono.',
                            style: CocinaTexto.ui(
                              tamano: 12,
                              color: const Color(0xFF6B4A36),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Cocina Max · Hecho en México',
                            style: CocinaTexto.ui(
                              tamano: 11,
                              color: const Color(0xFF6B4A36),
                            ),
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

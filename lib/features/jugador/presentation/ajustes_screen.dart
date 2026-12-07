import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/panel_madera.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../sesion/application/sesion_providers.dart';
import '../../sesion/domain/usuario_sesion.dart';
import '../../sesion/presentation/botones_cuenta.dart';
import '../application/perfil_providers.dart';
import '../domain/perfil_jugador.dart';
import '../domain/reglas_progreso.dart';

/// Ajustes: vibración y la cuenta (vincular Google o Apple, cerrar sesión y
/// borrar la cuenta).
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
                          Material(
                            type: MaterialType.transparency,
                            child: SwitchListTile(
                              value: perfil?.ajustes.musica ?? true,
                              onChanged: (v) => ref
                                  .read(progresoControllerProvider.notifier)
                                  .cambiarMusica(activa: v),
                              title: Text(
                                'Música',
                                style: CocinaTexto.ui(
                                  tamano: 16,
                                  peso: FontWeight.w700,
                                ),
                              ),
                              activeThumbColor: CocinaColores.verdeAguacate,
                            ),
                          ),
                          Material(
                            type: MaterialType.transparency,
                            child: SwitchListTile(
                              value: perfil?.ajustes.efectos ?? true,
                              onChanged: (v) => ref
                                  .read(progresoControllerProvider.notifier)
                                  .cambiarEfectos(activa: v),
                              title: Text(
                                'Efectos de sonido',
                                style: CocinaTexto.ui(
                                  tamano: 16,
                                  peso: FontWeight.w700,
                                ),
                              ),
                              activeThumbColor: CocinaColores.verdeAguacate,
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
                      child: SeccionCuenta(sesion: sesion, perfil: perfil),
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

/// Quién eres, vincular Google o Apple (si juegas como invitado), cerrar
/// sesión y borrar la cuenta.
class SeccionCuenta extends ConsumerWidget {
  const SeccionCuenta({super.key, required this.sesion, required this.perfil});

  final UsuarioSesion? sesion;
  final PerfilJugador? perfil;

  static String _estado(UsuarioSesion? sesion) {
    if (sesion == null || sesion.esInvitado) return 'Jugando como invitado';
    final con = sesion.proveedores
        .map((p) => p == ProveedorSesion.google ? 'Google' : 'Apple')
        .join(' y ');
    final correo = sesion.correo;
    return correo == null
        ? 'Conectado con $con'
        : 'Conectado con $con · $correo';
  }

  Future<void> _borrar(BuildContext context, WidgetRef ref) async {
    final seguro = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CocinaColores.cremaTortilla,
        title: Text(
          '¿Borrar tu cuenta?',
          style: CocinaTexto.ui(tamano: 18, peso: FontWeight.w700),
        ),
        content: Text(
          'Se borran tu chef, tus monedas, estrellas y mejoras, y no se '
          'pueden recuperar.',
          style: CocinaTexto.ui(tamano: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Mejor no'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(
              foregroundColor: CocinaColores.rojoJitomate,
            ),
            child: const Text('Sí, borrar'),
          ),
        ],
      ),
    );
    if (seguro ?? false) {
      await ref.read(cuentaControllerProvider.notifier).borrarCuenta();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = this.perfil;
    final invitado = sesion?.esInvitado ?? true;
    final ocupado = ref.watch(cuentaControllerProvider).isLoading;
    final gris = CocinaTexto.ui(tamano: 12, color: const Color(0xFF6B4A36));
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (perfil != null)
          Row(
            children: [
              AvatarChef(apariencia: perfil.apariencia, tam: 48),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${perfil.nombre} · Nivel ${ReglasProgreso.nivelJugador(perfil)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CocinaTexto.ui(tamano: 16, peso: FontWeight.w700),
                    ),
                    Text(
                      _estado(sesion),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CocinaTexto.ui(
                        tamano: 12,
                        color: invitado
                            ? CocinaColores.naranjaPapaya
                            : const Color(0xFF3D7A1E),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        const SizedBox(height: 8),
        if (invitado) ...[
          Text(
            'Vincula tu cuenta para no perder tu avance si '
            'cambias de teléfono.',
            style: gris,
          ),
          const SizedBox(height: 8),
          const BotonesCuenta(vincular: true, alto: 40),
        ] else
          Align(
            alignment: Alignment.centerLeft,
            child: BotonCaramelo(
              texto: 'Cerrar sesión',
              color: CocinaColores.turquesaTalavera,
              alto: 42,
              tamanoTexto: 16,
              alPresionar: ocupado
                  ? null
                  : () => ref.read(cuentaControllerProvider.notifier).salir(),
            ),
          ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: Text(
                'Cocina Max · Hecho en México',
                style: gris.copyWith(fontSize: 11),
              ),
            ),
            TextButton(
              onPressed: ocupado ? null : () => _borrar(context, ref),
              style: TextButton.styleFrom(
                foregroundColor: CocinaColores.rojoJitomate,
                textStyle: CocinaTexto.ui(tamano: 12, peso: FontWeight.w700),
              ),
              child: const Text('Borrar mi cuenta'),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/dialogo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../sesion/application/sesion_providers.dart';
import '../../sesion/domain/usuario_sesion.dart';
import '../../sesion/presentation/botones_cuenta.dart';
import '../../truck/domain/apariencia_truck.dart';
import '../../truck/presentation/truck_del_jugador.dart';
import '../application/perfil_providers.dart';
import '../domain/perfil_jugador.dart';
import '../domain/reglas_progreso.dart';

/// Ajustes: música, efectos y vibración, y la cuenta (vincular Google o
/// Apple, cerrar sesión y borrarla).
class AjustesScreen extends ConsumerWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    final sesion = ref.watch(sesionActualProvider).value;
    final vibracion = ref.watch(vibracionActivaProvider);
    final control = ref.read(progresoControllerProvider.notifier);
    return FondoMenu(
      velo: const Color(0x9E2A0A3C),
      adornos: [
        Positioned(
          left: 0,
          right: 0,
          bottom: 34,
          child: Center(
            child: TruckDelJugador(
              truck: perfil?.truck ?? const AparienciaTruck(),
              ancho: 480,
            ),
          ),
        ),
      ],
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Ajustes',
            alVolver: () => const InicioRoute().go(context),
          ),
          Expanded(
            child: Center(
              child: SizedBox(
                width: 700,
                height: 288,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Papel(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _Titulo('Juego'),
                            const Spacer(),
                            _Ajuste(
                              icono: Icono.musica,
                              texto: 'Música',
                              prendido: perfil?.ajustes.musica ?? true,
                              alCambiar: (v) =>
                                  control.cambiarMusica(activa: v),
                            ),
                            const Spacer(),
                            _Ajuste(
                              icono: Icono.efectos,
                              texto: 'Efectos',
                              prendido: perfil?.ajustes.efectos ?? true,
                              alCambiar: (v) =>
                                  control.cambiarEfectos(activa: v),
                            ),
                            const Spacer(),
                            _Ajuste(
                              icono: Icono.vibracion,
                              texto: 'Vibración',
                              prendido: vibracion,
                              alCambiar: (v) =>
                                  control.cambiarVibracion(activa: v),
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Papel(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                        child: SeccionCuenta(sesion: sesion, perfil: perfil),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Text(
    texto,
    style: CocinaTexto.display(20).copyWith(color: CocinaColores.tintaTitulo),
  );
}

class _Ajuste extends StatelessWidget {
  const _Ajuste({
    required this.icono,
    required this.texto,
    required this.prendido,
    required this.alCambiar,
  });

  final Icono icono;
  final String texto;
  final bool prendido;
  final void Function(bool) alCambiar;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF5E2388),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconoJuego(icono, tam: 24),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Text(
          texto,
          style: CocinaTexto.display(18)
              .copyWith(color: CocinaColores.tintaTitulo),
        ),
      ),
      Interruptor(prendido: prendido, etiqueta: texto, alCambiar: alCambiar),
    ],
  );
}

/// Quién eres, vincular Google o Apple (si juegas como invitado), cerrar
/// sesión y borrar la cuenta.
class SeccionCuenta extends ConsumerWidget {
  const SeccionCuenta({super.key, required this.sesion, required this.perfil});

  final UsuarioSesion? sesion;
  final PerfilJugador? perfil;

  static String _estado(UsuarioSesion? sesion) {
    if (sesion == null || sesion.esInvitado) return 'Juegas como invitado';
    final con = sesion.proveedores
        .map((p) => p == ProveedorSesion.google ? 'Google' : 'Apple')
        .join(' y ');
    return 'Conectado con $con';
  }

  Future<void> _borrar(BuildContext context, WidgetRef ref) async {
    final seguro = await preguntar<bool>(
      context,
      titulo: '¿Borrar tu cuenta?',
      texto:
          'Se borran tu chef, tus monedas, estrellas y equipo, y no se '
          'pueden recuperar.',
      opciones: const [
        ('Mejor no', false, Tonos.crema),
        ('Sí, borrar', true, Tonos.rojo),
      ],
    );
    if (seguro ?? false) {
      await ref.read(cuentaControllerProvider.notifier).borrarCuenta();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = this.perfil;
    final correo = sesion?.correo;
    final invitado = sesion?.esInvitado ?? true;
    final ocupado = ref.watch(cuentaControllerProvider).isLoading;
    final apoyo = CocinaTexto.ui(
      tamano: 13,
      peso: FontWeight.w500,
      color: CocinaColores.tintaApoyo,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Titulo('Tu cuenta'),
        const SizedBox(height: 9),
        if (perfil != null)
          Row(
            children: [
              AvatarChef(apariencia: perfil.apariencia, tam: 52),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${perfil.nombre} · Nivel ${ReglasProgreso.nivelJugador(perfil)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CocinaTexto.display(18)
                          .copyWith(color: CocinaColores.tintaTitulo),
                    ),
                    Text(
                      _estado(sesion),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: CocinaTexto.ui(
                        tamano: 13,
                        peso: FontWeight.w700,
                        color: invitado
                            ? const Color(0xFFA33A12)
                            : const Color(0xFF2F7A12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        const SizedBox(height: 9),
        if (invitado) ...[
          Text('Vincula tu cuenta para no perder tu avance.', style: apoyo),
          const SizedBox(height: 8),
          const BotonesCuenta(vincular: true, alto: 40),
        ] else ...[
          if (correo != null)
            Text(
              correo,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: apoyo.copyWith(fontSize: 14),
            ),
          const SizedBox(height: 12),
          BotonCaramelo(
            texto: 'Cerrar sesión',
            tonos: Tonos.talavera,
            alto: 44,
            tamanoTexto: 18,
            alPresionar: ocupado
                ? null
                : () => ref.read(cuentaControllerProvider.notifier).salir(),
          ),
        ],
        const Spacer(),
        Row(
          children: [
            Expanded(
              child: Text(
                'Cocina Max · Hecho en México',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: apoyo.copyWith(fontSize: 12),
              ),
            ),
            Enlace(
              'Borrar mi cuenta',
              color: const Color(0xFFA3200F),
              alTocar: ocupado ? null : () => _borrar(context, ref),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../sesion/application/sesion_providers.dart';

/// Inicio provisional: logo, "¡Jugar!" y la sesión de invitado.
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CocinaColores.turquesaTalavera,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TextoContorno(
              'Cocina Max',
              tamano: 64,
              color: CocinaColores.amarilloMostaza,
            ),
            const SizedBox(height: 24),
            BotonCaramelo(
              texto: '¡Jugar!',
              color: CocinaColores.rojoJitomate,
              alto: 72,
              ancho: 280,
              tamanoTexto: 36,
              alPresionar: () => const PartidaRoute().go(context),
            ),
            const SizedBox(height: 20),
            const EstadoSesion(),
          ],
        ),
      ),
    );
  }
}

class EstadoSesion extends ConsumerWidget {
  const EstadoSesion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sesion = ref.watch(sesionActualProvider);
    final entrar = ref.watch(entrarComoInvitadoProvider);
    final error = entrar.mensajeDeError;
    return sesion.when(
      data: (usuario) => usuario != null
          ? Text(
              usuario.esInvitado ? 'Jugando como invitado' : 'Sesión iniciada',
              style: CocinaTexto.ui(color: CocinaColores.cremaTortilla),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                BotonCaramelo(
                  texto: 'Entrar como invitado',
                  color: CocinaColores.moradoJamaica,
                  alto: 48,
                  tamanoTexto: 18,
                  alPresionar: entrar.isLoading
                      ? null
                      : () => ref
                            .read(entrarComoInvitadoProvider.notifier)
                            .entrar(),
                ),
                if (error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      error,
                      textAlign: TextAlign.center,
                      style: CocinaTexto.ui(
                        tamano: 13,
                        color: CocinaColores.cremaTortilla,
                      ),
                    ),
                  ),
              ],
            ),
      loading: () => const SizedBox(
        height: 48,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Text(
        'No se pudo leer la sesión: $e',
        style: CocinaTexto.ui(color: CocinaColores.cremaTortilla),
      ),
    );
  }
}

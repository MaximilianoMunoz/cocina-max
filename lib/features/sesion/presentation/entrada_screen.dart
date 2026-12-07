import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_chef.dart';
import '../../../shared/presentation/arte/svg_cliente.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/logo_cocina_max.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/panel_madera.dart';
import '../../jugador/domain/apariencia_chef.dart';
import '../../partida/domain/cliente_en_fila.dart';
import '../application/sesion_providers.dart';
import 'botones_cuenta.dart';

/// Entrada rápida: jugar como invitado (sin formularios) o con Google o
/// Apple.
class EntradaScreen extends ConsumerWidget {
  const EntradaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entrar = ref.watch(entrarComoInvitadoProvider);
    final error = entrar.mensajeDeError;
    return FondoMenu(
      child: Row(
        children: [
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LogoCocinaMax(alto: 120),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ChefFigura(
                      apariencia: AparienciaChef(),
                      pose: PoseChef.cargando,
                      alto: 120,
                    ),
                    ClienteFigura(
                      tipo: TipoCliente.senora,
                      expresion: ExpresionCliente.feliz,
                      alto: 110,
                    ),
                    ClienteFigura(
                      tipo: TipoCliente.luchador,
                      expresion: ExpresionCliente.contento,
                      alto: 110,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 48, top: 24),
            child: PanelMadera(
              titulo: '¡Órale, a cocinar!',
              ancho: 340,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  BotonCaramelo(
                    texto: entrar.isLoading
                        ? 'Entrando…'
                        : 'Jugar como invitado',
                    alto: 50,
                    tamanoTexto: 22,
                    alPresionar: entrar.isLoading
                        ? null
                        : () => ref
                              .read(entrarComoInvitadoProvider.notifier)
                              .entrar(),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      error,
                      textAlign: TextAlign.center,
                      style: CocinaTexto.ui(
                        tamano: 12,
                        color: CocinaColores.rojoJitomate,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    'o entra con tu cuenta para llevar tu avance a '
                    'cualquier teléfono',
                    textAlign: TextAlign.center,
                    style: CocinaTexto.ui(
                      tamano: 12,
                      peso: FontWeight.w600,
                      color: const Color(0xFF6B4A36),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const BotonesCuenta(alto: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../amigos/application/amigos_providers.dart';
import '../../amigos/domain/perfil_publico.dart';

/// Aviso en Inicio cuando un amigo te invita a jugar en pareja: "Va" te
/// mete a su sala.
class AvisoInvitacion extends ConsumerWidget {
  const AvisoInvitacion({super.key, required this.invitacion});

  final Invitacion invitacion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final control = ref.read(amigosControllerProvider.notifier);
    return Papel(
      padding: const EdgeInsets.fromLTRB(12, 9, 10, 9),
      child: Row(
        children: [
          const IconoJuego(Icono.pareja, tam: 30),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  invitacion.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CocinaTexto.display(16)
                      .copyWith(color: CocinaColores.tintaTitulo),
                ),
                Text(
                  '¡Vamos a jugar!',
                  maxLines: 1,
                  style: CocinaTexto.ui(
                    tamano: 12,
                    color: CocinaColores.tintaApoyo,
                  ),
                ),
              ],
            ),
          ),
          BotonCaramelo(
            texto: 'Luego',
            tonos: Tonos.crema,
            alto: 38,
            tamanoTexto: 14,
            alPresionar: () => control.ignorar(invitacion),
          ),
          const SizedBox(width: 6),
          BotonCaramelo(
            texto: 'Va',
            alto: 38,
            ancho: 54,
            tamanoTexto: 18,
            alPresionar: () async {
              final ok = await control.unirse(invitacion);
              if (ok && context.mounted) {
                SalaRoute(codigo: invitacion.sala).go(context);
              }
            },
          ),
        ],
      ),
    );
  }
}

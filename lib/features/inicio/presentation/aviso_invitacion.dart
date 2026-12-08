import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../amigos/application/amigos_providers.dart';

/// Aviso en Inicio cuando un amigo te invita a jugar en pareja: "Va" te
/// mete a su sala.
class AvisoInvitacion extends ConsumerWidget {
  const AvisoInvitacion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invitaciones = ref.watch(misInvitacionesProvider).value ?? const [];
    if (invitaciones.isEmpty) return const SizedBox.shrink();
    final invitacion = invitaciones.first;
    final control = ref.read(amigosControllerProvider.notifier);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
      decoration: BoxDecoration(
        color: CocinaColores.amarilloMostaza,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CocinaColores.tintaMole, width: 3),
      ),
      child: Row(
        children: [
          const Icon(Icons.mail_rounded, color: CocinaColores.tintaMole),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '¡${invitacion.nombre} te invita a jugar!',
              maxLines: 2,
              style: CocinaTexto.ui(tamano: 14, peso: FontWeight.w700),
            ),
          ),
          TextButton(
            onPressed: () => control.ignorar(invitacion),
            child: Text(
              'Ahora no',
              style: CocinaTexto.ui(tamano: 13, peso: FontWeight.w700),
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: CocinaColores.verdeAguacate,
            ),
            onPressed: () async {
              final ok = await control.unirse(invitacion);
              if (ok && context.mounted) {
                SalaRoute(codigo: invitacion.sala).go(context);
              }
            },
            child: Text(
              'Va',
              style: CocinaTexto.ui(
                tamano: 14,
                peso: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

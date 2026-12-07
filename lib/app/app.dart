import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/jugador/application/perfil_providers.dart';
import '../features/sesion/application/sesion_providers.dart';
import '../shared/presentation/widgets/arranque_animado.dart';
import '../shared/presentation/widgets/tamano_minimo.dart';
import 'rutas/router.dart';
import 'tema/tema.dart';

class CocinaMaxApp extends ConsumerWidget {
  const CocinaMaxApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Música y efectos según los Ajustes del jugador.
    ref.watch(sonidoSegunAjustesProvider);
    ref.watch(metricasSegunSesionProvider);
    return MaterialApp.router(
      title: 'Cocina Max',
      debugShowCheckedModeBanner: false,
      theme: temaCocinaMax(),
      routerConfig: router,
      builder: (context, child) =>
          TamanoMinimo(child: ArranqueAnimado(child: child!)),
    );
  }
}

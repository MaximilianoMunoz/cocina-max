import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/amigos/application/amigos_providers.dart';
import '../features/jugador/application/perfil_providers.dart';
import '../features/sesion/application/sesion_providers.dart';
import '../features/tienda/application/tienda_providers.dart';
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
    // Compras que terminan (aunque sea al abrir la app) y lo que ven los
    // amigos (perfil público y en línea).
    ref.watch(entregarComprasProvider);
    ref.watch(miCodigoProvider);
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

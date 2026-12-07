import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../shared/presentation/widgets/arranque_animado.dart';
import '../shared/presentation/widgets/tamano_minimo.dart';
import 'rutas/router.dart';
import 'tema/tema.dart';

class CocinaMaxApp extends ConsumerWidget {
  const CocinaMaxApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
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

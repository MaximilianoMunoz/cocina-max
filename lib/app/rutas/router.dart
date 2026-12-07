import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/sesion/application/sesion_providers.dart';
import '../../features/sesion/domain/usuario_sesion.dart';
import 'rutas.dart';

part 'router.g.dart';

/// Sin sesión todo lleva a la entrada; con sesión, la entrada lleva al inicio.
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final sesion = ValueNotifier<AsyncValue<UsuarioSesion?>>(
    const AsyncLoading(),
  );
  ref.listen(
    sesionActualProvider,
    (_, actual) => sesion.value = actual,
    fireImmediately: true,
  );
  final router = GoRouter(
    routes: $appRoutes,
    refreshListenable: sesion,
    redirect: (context, state) {
      final actual = sesion.value;
      if (!actual.hasValue) return null;
      final conSesion = actual.value != null;
      final enEntrada = state.matchedLocation == const EntradaRoute().location;
      if (!conSesion && !enEntrada) return const EntradaRoute().location;
      if (conSesion && enEntrada) return const InicioRoute().location;
      return null;
    },
  );
  ref.onDispose(() {
    router.dispose();
    sesion.dispose();
  });
  return router;
}

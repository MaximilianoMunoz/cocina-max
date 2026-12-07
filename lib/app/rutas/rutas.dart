import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/inicio/presentation/inicio_screen.dart';
import '../../features/partida/presentation/partida_screen.dart';

part 'rutas.g.dart';

@TypedGoRoute<InicioRoute>(path: '/')
class InicioRoute extends GoRouteData with $InicioRoute {
  const InicioRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const InicioScreen();
}

@TypedGoRoute<PartidaRoute>(path: '/partida')
class PartidaRoute extends GoRouteData with $PartidaRoute {
  const PartidaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PartidaScreen();
}

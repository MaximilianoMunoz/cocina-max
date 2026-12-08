import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/amigos/presentation/amigos_screen.dart';
import '../../features/amigos/presentation/visita_screen.dart';
import '../../features/aventura/presentation/mapa_screen.dart';
import '../../features/aventura/presentation/menus_screen.dart';
import '../../features/aventura/presentation/pre_partida_screen.dart';
import '../../features/inicio/presentation/inicio_screen.dart';
import '../../features/jugador/presentation/ajustes_screen.dart';
import '../../features/jugador/presentation/creador_chef_screen.dart';
import '../../features/jugador/presentation/equipo_screen.dart';
import '../../features/pareja/presentation/pareja_screen.dart';
import '../../features/pareja/presentation/partida_pareja_screen.dart';
import '../../features/pareja/presentation/sala_screen.dart';
import '../../features/partida/presentation/partida_screen.dart';
import '../../features/sesion/presentation/entrada_screen.dart';
import '../../features/tienda/presentation/tienda_screen.dart';
import '../../features/truck/presentation/mi_truck_screen.dart';

part 'rutas.g.dart';

@TypedGoRoute<InicioRoute>(path: '/')
class InicioRoute extends GoRouteData with $InicioRoute {
  const InicioRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const InicioScreen();
}

@TypedGoRoute<EntradaRoute>(path: '/entrada')
class EntradaRoute extends GoRouteData with $EntradaRoute {
  const EntradaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const EntradaScreen();
}

@TypedGoRoute<ChefRoute>(path: '/chef')
class ChefRoute extends GoRouteData with $ChefRoute {
  const ChefRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CreadorChefScreen();
}

@TypedGoRoute<MapaRoute>(path: '/mapa')
class MapaRoute extends GoRouteData with $MapaRoute {
  const MapaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const MapaScreen();
}

@TypedGoRoute<PrePartidaRoute>(path: '/prepartida')
class PrePartidaRoute extends GoRouteData with $PrePartidaRoute {
  const PrePartidaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PrePartidaScreen();
}

@TypedGoRoute<PartidaRoute>(path: '/partida')
class PartidaRoute extends GoRouteData with $PartidaRoute {
  const PartidaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PartidaScreen();
}

@TypedGoRoute<MejorasRoute>(path: '/mejoras')
class MejorasRoute extends GoRouteData with $MejorasRoute {
  const MejorasRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const EquipoScreen();
}

@TypedGoRoute<MenusRoute>(path: '/menus')
class MenusRoute extends GoRouteData with $MenusRoute {
  const MenusRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const MenusScreen();
}

@TypedGoRoute<MiTruckRoute>(path: '/truck')
class MiTruckRoute extends GoRouteData with $MiTruckRoute {
  const MiTruckRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const MiTruckScreen();
}

@TypedGoRoute<TiendaRoute>(path: '/tienda')
class TiendaRoute extends GoRouteData with $TiendaRoute {
  const TiendaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const TiendaScreen();
}

@TypedGoRoute<AmigosRoute>(path: '/amigos')
class AmigosRoute extends GoRouteData with $AmigosRoute {
  const AmigosRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AmigosScreen();
}

@TypedGoRoute<VisitaRoute>(path: '/amigos/visita/:uid')
class VisitaRoute extends GoRouteData with $VisitaRoute {
  const VisitaRoute({required this.uid});

  final String uid;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      VisitaScreen(uid: uid);
}

@TypedGoRoute<AjustesRoute>(path: '/ajustes')
class AjustesRoute extends GoRouteData with $AjustesRoute {
  const AjustesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AjustesScreen();
}

@TypedGoRoute<ParejaRoute>(path: '/pareja')
class ParejaRoute extends GoRouteData with $ParejaRoute {
  const ParejaRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ParejaScreen();
}

@TypedGoRoute<SalaRoute>(path: '/pareja/sala/:codigo')
class SalaRoute extends GoRouteData with $SalaRoute {
  const SalaRoute({required this.codigo});

  final String codigo;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      SalaScreen(codigo: codigo);
}

@TypedGoRoute<PartidaParejaRoute>(path: '/pareja/partida/:codigo')
class PartidaParejaRoute extends GoRouteData with $PartidaParejaRoute {
  const PartidaParejaRoute({required this.codigo});

  final String codigo;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      PartidaParejaScreen(codigo: codigo);
}

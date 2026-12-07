// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rutas.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$inicioRoute, $partidaRoute];

RouteBase get $inicioRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $InicioRoute._fromState,
);

mixin $InicioRoute on GoRouteData {
  static InicioRoute _fromState(GoRouterState state) => const InicioRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $partidaRoute => GoRouteData.$route(
  path: '/partida',
  hasOverriddenOnExit: false,
  factory: $PartidaRoute._fromState,
);

mixin $PartidaRoute on GoRouteData {
  static PartidaRoute _fromState(GoRouterState state) => const PartidaRoute();

  @override
  String get location => GoRouteData.$location('/partida');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

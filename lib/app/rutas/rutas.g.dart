// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rutas.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $inicioRoute,
  $entradaRoute,
  $chefRoute,
  $mapaRoute,
  $prePartidaRoute,
  $partidaRoute,
  $mejorasRoute,
  $ajustesRoute,
  $parejaRoute,
  $salaRoute,
  $partidaParejaRoute,
];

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

RouteBase get $entradaRoute => GoRouteData.$route(
  path: '/entrada',
  hasOverriddenOnExit: false,
  factory: $EntradaRoute._fromState,
);

mixin $EntradaRoute on GoRouteData {
  static EntradaRoute _fromState(GoRouterState state) => const EntradaRoute();

  @override
  String get location => GoRouteData.$location('/entrada');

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

RouteBase get $chefRoute => GoRouteData.$route(
  path: '/chef',
  hasOverriddenOnExit: false,
  factory: $ChefRoute._fromState,
);

mixin $ChefRoute on GoRouteData {
  static ChefRoute _fromState(GoRouterState state) => const ChefRoute();

  @override
  String get location => GoRouteData.$location('/chef');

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

RouteBase get $mapaRoute => GoRouteData.$route(
  path: '/mapa',
  hasOverriddenOnExit: false,
  factory: $MapaRoute._fromState,
);

mixin $MapaRoute on GoRouteData {
  static MapaRoute _fromState(GoRouterState state) => const MapaRoute();

  @override
  String get location => GoRouteData.$location('/mapa');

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

RouteBase get $prePartidaRoute => GoRouteData.$route(
  path: '/prepartida',
  hasOverriddenOnExit: false,
  factory: $PrePartidaRoute._fromState,
);

mixin $PrePartidaRoute on GoRouteData {
  static PrePartidaRoute _fromState(GoRouterState state) =>
      const PrePartidaRoute();

  @override
  String get location => GoRouteData.$location('/prepartida');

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

RouteBase get $mejorasRoute => GoRouteData.$route(
  path: '/mejoras',
  hasOverriddenOnExit: false,
  factory: $MejorasRoute._fromState,
);

mixin $MejorasRoute on GoRouteData {
  static MejorasRoute _fromState(GoRouterState state) => const MejorasRoute();

  @override
  String get location => GoRouteData.$location('/mejoras');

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

RouteBase get $ajustesRoute => GoRouteData.$route(
  path: '/ajustes',
  hasOverriddenOnExit: false,
  factory: $AjustesRoute._fromState,
);

mixin $AjustesRoute on GoRouteData {
  static AjustesRoute _fromState(GoRouterState state) => const AjustesRoute();

  @override
  String get location => GoRouteData.$location('/ajustes');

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

RouteBase get $parejaRoute => GoRouteData.$route(
  path: '/pareja',
  hasOverriddenOnExit: false,
  factory: $ParejaRoute._fromState,
);

mixin $ParejaRoute on GoRouteData {
  static ParejaRoute _fromState(GoRouterState state) => const ParejaRoute();

  @override
  String get location => GoRouteData.$location('/pareja');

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

RouteBase get $salaRoute => GoRouteData.$route(
  path: '/pareja/sala/:codigo',
  hasOverriddenOnExit: false,
  factory: $SalaRoute._fromState,
);

mixin $SalaRoute on GoRouteData {
  static SalaRoute _fromState(GoRouterState state) =>
      SalaRoute(codigo: state.pathParameters['codigo']!);

  SalaRoute get _self => this as SalaRoute;

  @override
  String get location => GoRouteData.$location(
    '/pareja/sala/${Uri.encodeComponent(_self.codigo)}',
  );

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

RouteBase get $partidaParejaRoute => GoRouteData.$route(
  path: '/pareja/partida/:codigo',
  hasOverriddenOnExit: false,
  factory: $PartidaParejaRoute._fromState,
);

mixin $PartidaParejaRoute on GoRouteData {
  static PartidaParejaRoute _fromState(GoRouterState state) =>
      PartidaParejaRoute(codigo: state.pathParameters['codigo']!);

  PartidaParejaRoute get _self => this as PartidaParejaRoute;

  @override
  String get location => GoRouteData.$location(
    '/pareja/partida/${Uri.encodeComponent(_self.codigo)}',
  );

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

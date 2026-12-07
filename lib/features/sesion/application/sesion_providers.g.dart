// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sesion_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sesionRepository)
final sesionRepositoryProvider = SesionRepositoryProvider._();

final class SesionRepositoryProvider
    extends
        $FunctionalProvider<
          SesionRepository,
          SesionRepository,
          SesionRepository
        >
    with $Provider<SesionRepository> {
  SesionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sesionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sesionRepositoryHash();

  @$internal
  @override
  $ProviderElement<SesionRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SesionRepository create(Ref ref) {
    return sesionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SesionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SesionRepository>(value),
    );
  }
}

String _$sesionRepositoryHash() => r'5c14d7bcba4a53473df3f7f3048af719043ac107';

/// Entrar con Apple solo se ofrece en iPhone y iPad.

@ProviderFor(appleDisponible)
final appleDisponibleProvider = AppleDisponibleProvider._();

/// Entrar con Apple solo se ofrece en iPhone y iPad.

final class AppleDisponibleProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Entrar con Apple solo se ofrece en iPhone y iPad.
  AppleDisponibleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appleDisponibleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appleDisponibleHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return appleDisponible(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$appleDisponibleHash() => r'd8edb4395c5da62555212c69940128fdc365dec9';

/// Sesión actual (`null` = todavía no entra).

@ProviderFor(sesionActual)
final sesionActualProvider = SesionActualProvider._();

/// Sesión actual (`null` = todavía no entra).

final class SesionActualProvider
    extends
        $FunctionalProvider<
          AsyncValue<UsuarioSesion?>,
          UsuarioSesion?,
          Stream<UsuarioSesion?>
        >
    with $FutureModifier<UsuarioSesion?>, $StreamProvider<UsuarioSesion?> {
  /// Sesión actual (`null` = todavía no entra).
  SesionActualProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sesionActualProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sesionActualHash();

  @$internal
  @override
  $StreamProviderElement<UsuarioSesion?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<UsuarioSesion?> create(Ref ref) {
    return sesionActual(ref);
  }
}

String _$sesionActualHash() => r'ea3aebf114cb0617596d7f1f29619460055c8aaf';

/// Le dice a Analytics y Crashlytics quién juega. La app lo observa desde
/// la raíz.

@ProviderFor(metricasSegunSesion)
final metricasSegunSesionProvider = MetricasSegunSesionProvider._();

/// Le dice a Analytics y Crashlytics quién juega. La app lo observa desde
/// la raíz.

final class MetricasSegunSesionProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Le dice a Analytics y Crashlytics quién juega. La app lo observa desde
  /// la raíz.
  MetricasSegunSesionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'metricasSegunSesionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$metricasSegunSesionHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return metricasSegunSesion(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$metricasSegunSesionHash() =>
    r'24e95010693f5eb7efae97ff827fa1e8e9403223';

/// "Jugar como invitado". El mensaje de error ya redactado queda en
/// `state.mensajeDeError`.

@ProviderFor(EntrarComoInvitado)
final entrarComoInvitadoProvider = EntrarComoInvitadoProvider._();

/// "Jugar como invitado". El mensaje de error ya redactado queda en
/// `state.mensajeDeError`.
final class EntrarComoInvitadoProvider
    extends $AsyncNotifierProvider<EntrarComoInvitado, void> {
  /// "Jugar como invitado". El mensaje de error ya redactado queda en
  /// `state.mensajeDeError`.
  EntrarComoInvitadoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'entrarComoInvitadoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$entrarComoInvitadoHash();

  @$internal
  @override
  EntrarComoInvitado create() => EntrarComoInvitado();
}

String _$entrarComoInvitadoHash() =>
    r'13edcf5b1ccb02f503fc6d3d414fc0e860660fb6';

/// "Jugar como invitado". El mensaje de error ya redactado queda en
/// `state.mensajeDeError`.

abstract class _$EntrarComoInvitado extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// La cuenta: entrar (o vincular, si se juega como invitado) con Google o
/// Apple, cerrar sesión y borrar la cuenta. Cerrar la hoja de Google o de
/// Apple no es error: el estado vuelve a quedar en datos.

@ProviderFor(CuentaController)
final cuentaControllerProvider = CuentaControllerProvider._();

/// La cuenta: entrar (o vincular, si se juega como invitado) con Google o
/// Apple, cerrar sesión y borrar la cuenta. Cerrar la hoja de Google o de
/// Apple no es error: el estado vuelve a quedar en datos.
final class CuentaControllerProvider
    extends $AsyncNotifierProvider<CuentaController, void> {
  /// La cuenta: entrar (o vincular, si se juega como invitado) con Google o
  /// Apple, cerrar sesión y borrar la cuenta. Cerrar la hoja de Google o de
  /// Apple no es error: el estado vuelve a quedar en datos.
  CuentaControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cuentaControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cuentaControllerHash();

  @$internal
  @override
  CuentaController create() => CuentaController();
}

String _$cuentaControllerHash() => r'7d9761e7d10a4ce09b53c8c7275dc65ed322cca2';

/// La cuenta: entrar (o vincular, si se juega como invitado) con Google o
/// Apple, cerrar sesión y borrar la cuenta. Cerrar la hoja de Google o de
/// Apple no es error: el estado vuelve a quedar en datos.

abstract class _$CuentaController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

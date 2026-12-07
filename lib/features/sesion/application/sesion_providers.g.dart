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

String _$sesionRepositoryHash() => r'66c0e7cdae16ce7a7c20b9583180868cceeb3a22';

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

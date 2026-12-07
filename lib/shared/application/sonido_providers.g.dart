// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sonido_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Lo que suena en el juego. En los tests se reemplaza por `SonidosMudos`.

@ProviderFor(sonidos)
final sonidosProvider = SonidosProvider._();

/// Lo que suena en el juego. En los tests se reemplaza por `SonidosMudos`.

final class SonidosProvider
    extends $FunctionalProvider<Sonidos, Sonidos, Sonidos>
    with $Provider<Sonidos> {
  /// Lo que suena en el juego. En los tests se reemplaza por `SonidosMudos`.
  SonidosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sonidosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sonidosHash();

  @$internal
  @override
  $ProviderElement<Sonidos> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Sonidos create(Ref ref) {
    return sonidos(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Sonidos value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Sonidos>(value),
    );
  }
}

String _$sonidosHash() => r'6315755aeccfaed280b0fae7b698e39bb26ac27f';

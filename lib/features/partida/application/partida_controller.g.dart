// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partida_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Nivel que se va a jugar. Por ahora fijo; el mapa de aventura lo elegirá.

@ProviderFor(nivelActual)
final nivelActualProvider = NivelActualProvider._();

/// Nivel que se va a jugar. Por ahora fijo; el mapa de aventura lo elegirá.

final class NivelActualProvider extends $FunctionalProvider<Nivel, Nivel, Nivel>
    with $Provider<Nivel> {
  /// Nivel que se va a jugar. Por ahora fijo; el mapa de aventura lo elegirá.
  NivelActualProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nivelActualProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nivelActualHash();

  @$internal
  @override
  $ProviderElement<Nivel> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Nivel create(Ref ref) {
    return nivelActual(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Nivel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Nivel>(value),
    );
  }
}

String _$nivelActualHash() => r'7e892bd405753a5724350867de3a10ce9c949040';

/// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
/// la pondrá la sala para que los dos jugadores reciban la misma fila.

@ProviderFor(semillaPartida)
final semillaPartidaProvider = SemillaPartidaProvider._();

/// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
/// la pondrá la sala para que los dos jugadores reciban la misma fila.

final class SemillaPartidaProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
  /// la pondrá la sala para que los dos jugadores reciban la misma fila.
  SemillaPartidaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'semillaPartidaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$semillaPartidaHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return semillaPartida(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$semillaPartidaHash() => r'de0c5780f0a01bfdec7af3f686a0dc17468200d9';

/// Estado de la partida en curso. La pantalla le manda el paso del tiempo
/// (`avanzar`) en cada frame; las reglas viven en `ReglasPartida`.

@ProviderFor(PartidaController)
final partidaControllerProvider = PartidaControllerProvider._();

/// Estado de la partida en curso. La pantalla le manda el paso del tiempo
/// (`avanzar`) en cada frame; las reglas viven en `ReglasPartida`.
final class PartidaControllerProvider
    extends $NotifierProvider<PartidaController, EstadoPartida> {
  /// Estado de la partida en curso. La pantalla le manda el paso del tiempo
  /// (`avanzar`) en cada frame; las reglas viven en `ReglasPartida`.
  PartidaControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'partidaControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$partidaControllerHash();

  @$internal
  @override
  PartidaController create() => PartidaController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EstadoPartida value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstadoPartida>(value),
    );
  }
}

String _$partidaControllerHash() => r'2eef03532da04a5277278a6085ecc420b091f5f0';

/// Estado de la partida en curso. La pantalla le manda el paso del tiempo
/// (`avanzar`) en cada frame; las reglas viven en `ReglasPartida`.

abstract class _$PartidaController extends $Notifier<EstadoPartida> {
  EstadoPartida build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<EstadoPartida, EstadoPartida>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<EstadoPartida, EstadoPartida>,
              EstadoPartida,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

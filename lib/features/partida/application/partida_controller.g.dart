// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partida_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// La partida que se va a jugar. La pre-partida la fija con [elegir];
/// sobrevive entre pantallas para que "Repetir" use la misma.

@ProviderFor(PartidaElegida)
final partidaElegidaProvider = PartidaElegidaProvider._();

/// La partida que se va a jugar. La pre-partida la fija con [elegir];
/// sobrevive entre pantallas para que "Repetir" use la misma.
final class PartidaElegidaProvider
    extends $NotifierProvider<PartidaElegida, ConfigPartida> {
  /// La partida que se va a jugar. La pre-partida la fija con [elegir];
  /// sobrevive entre pantallas para que "Repetir" use la misma.
  PartidaElegidaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'partidaElegidaProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$partidaElegidaHash();

  @$internal
  @override
  PartidaElegida create() => PartidaElegida();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConfigPartida value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConfigPartida>(value),
    );
  }
}

String _$partidaElegidaHash() => r'531660561b55300e8a6e6f2aa768d2b15ca1e7f0';

/// La partida que se va a jugar. La pre-partida la fija con [elegir];
/// sobrevive entre pantallas para que "Repetir" use la misma.

abstract class _$PartidaElegida extends $Notifier<ConfigPartida> {
  ConfigPartida build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ConfigPartida, ConfigPartida>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ConfigPartida, ConfigPartida>,
              ConfigPartida,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
/// la pone la sala para que los dos jugadores reciban la misma fila.

@ProviderFor(semillaPartida)
final semillaPartidaProvider = SemillaPartidaProvider._();

/// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
/// la pone la sala para que los dos jugadores reciban la misma fila.

final class SemillaPartidaProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
  /// la pone la sala para que los dos jugadores reciban la misma fila.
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

/// Estado de la partida en curso (modo solo). La pantalla le manda el paso
/// del tiempo (`avanzar`) en cada frame y los toques del jugador; todas las
/// reglas viven en `ReglasPartida` y `ReglasCocina`.

@ProviderFor(PartidaController)
final partidaControllerProvider = PartidaControllerProvider._();

/// Estado de la partida en curso (modo solo). La pantalla le manda el paso
/// del tiempo (`avanzar`) en cada frame y los toques del jugador; todas las
/// reglas viven en `ReglasPartida` y `ReglasCocina`.
final class PartidaControllerProvider
    extends $NotifierProvider<PartidaController, EstadoPartida> {
  /// Estado de la partida en curso (modo solo). La pantalla le manda el paso
  /// del tiempo (`avanzar`) en cada frame y los toques del jugador; todas las
  /// reglas viven en `ReglasPartida` y `ReglasCocina`.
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

String _$partidaControllerHash() => r'1156752bd947d6ce4b156480250827eb09d8ab42';

/// Estado de la partida en curso (modo solo). La pantalla le manda el paso
/// del tiempo (`avanzar`) en cada frame y los toques del jugador; todas las
/// reglas viven en `ReglasPartida` y `ReglasCocina`.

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

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(salaRepository)
final salaRepositoryProvider = SalaRepositoryProvider._();

final class SalaRepositoryProvider
    extends $FunctionalProvider<SalaRepository, SalaRepository, SalaRepository>
    with $Provider<SalaRepository> {
  SalaRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'salaRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$salaRepositoryHash();

  @$internal
  @override
  $ProviderElement<SalaRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SalaRepository create(Ref ref) {
    return salaRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SalaRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SalaRepository>(value),
    );
  }
}

String _$salaRepositoryHash() => r'306f5a2188b6241901df9921118901c6e624f7eb';

@ProviderFor(sala)
final salaProvider = SalaFamily._();

final class SalaProvider
    extends $FunctionalProvider<AsyncValue<Sala?>, Sala?, Stream<Sala?>>
    with $FutureModifier<Sala?>, $StreamProvider<Sala?> {
  SalaProvider._({
    required SalaFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'salaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$salaHash();

  @override
  String toString() {
    return r'salaProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Sala?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Sala?> create(Ref ref) {
    final argument = this.argument as String;
    return sala(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SalaProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$salaHash() => r'fff43f8e62c92353171990a5d91e1df6238a60ef';

final class SalaFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Sala?>, String> {
  SalaFamily._()
    : super(
        retry: null,
        name: r'salaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SalaProvider call(String codigo) =>
      SalaProvider._(argument: codigo, from: this);

  @override
  String toString() => r'salaProvider';
}

/// `true` mientras este teléfono está conectado al servidor de salas.

@ProviderFor(conexion)
final conexionProvider = ConexionProvider._();

/// `true` mientras este teléfono está conectado al servidor de salas.

final class ConexionProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, Stream<bool>>
    with $FutureModifier<bool>, $StreamProvider<bool> {
  /// `true` mientras este teléfono está conectado al servidor de salas.
  ConexionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conexionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conexionHash();

  @$internal
  @override
  $StreamProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<bool> create(Ref ref) {
    return conexion(ref);
  }
}

String _$conexionHash() => r'af2c219a3133644654dda69149ab878ec2bf5c63';

/// Mi uid (o `null` sin sesión).

@ProviderFor(miUid)
final miUidProvider = MiUidProvider._();

/// Mi uid (o `null` sin sesión).

final class MiUidProvider extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  /// Mi uid (o `null` sin sesión).
  MiUidProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'miUidProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$miUidHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return miUid(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$miUidHash() => r'498305a38bbbdc056aac525e638367b021322551';

/// Crear, unirse, listo, configurar, empezar y salir de una sala. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.

@ProviderFor(SalaController)
final salaControllerProvider = SalaControllerProvider._();

/// Crear, unirse, listo, configurar, empezar y salir de una sala. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.
final class SalaControllerProvider
    extends $AsyncNotifierProvider<SalaController, void> {
  /// Crear, unirse, listo, configurar, empezar y salir de una sala. El
  /// mensaje de error ya redactado queda en `state.mensajeDeError`.
  SalaControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'salaControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$salaControllerHash();

  @$internal
  @override
  SalaController create() => SalaController();
}

String _$salaControllerHash() => r'f3f92892c33bdb0d657d62c096b4916dd07286d6';

/// Crear, unirse, listo, configurar, empezar y salir de una sala. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.

abstract class _$SalaController extends $AsyncNotifier<void> {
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

/// Versus: cada teléfono juega su propia cocina con la misma semilla (la
/// misma fila de clientes) y publica su marcador para el rival.

@ProviderFor(PartidaVersusController)
final partidaVersusControllerProvider = PartidaVersusControllerFamily._();

/// Versus: cada teléfono juega su propia cocina con la misma semilla (la
/// misma fila de clientes) y publica su marcador para el rival.
final class PartidaVersusControllerProvider
    extends $NotifierProvider<PartidaVersusController, EstadoPartida> {
  /// Versus: cada teléfono juega su propia cocina con la misma semilla (la
  /// misma fila de clientes) y publica su marcador para el rival.
  PartidaVersusControllerProvider._({
    required PartidaVersusControllerFamily super.from,
    required ({String codigo, int semilla, String nivelId}) super.argument,
  }) : super(
         retry: null,
         name: r'partidaVersusControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$partidaVersusControllerHash();

  @override
  String toString() {
    return r'partidaVersusControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  PartidaVersusController create() => PartidaVersusController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EstadoPartida value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstadoPartida>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PartidaVersusControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$partidaVersusControllerHash() =>
    r'f8d7219bc5c9d4b1d677177d4a1ef0f6efa2511f';

/// Versus: cada teléfono juega su propia cocina con la misma semilla (la
/// misma fila de clientes) y publica su marcador para el rival.

final class PartidaVersusControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PartidaVersusController,
          EstadoPartida,
          EstadoPartida,
          EstadoPartida,
          ({String codigo, int semilla, String nivelId})
        > {
  PartidaVersusControllerFamily._()
    : super(
        retry: null,
        name: r'partidaVersusControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Versus: cada teléfono juega su propia cocina con la misma semilla (la
  /// misma fila de clientes) y publica su marcador para el rival.

  PartidaVersusControllerProvider call({
    required String codigo,
    required int semilla,
    required String nivelId,
  }) => PartidaVersusControllerProvider._(
    argument: (codigo: codigo, semilla: semilla, nivelId: nivelId),
    from: this,
  );

  @override
  String toString() => r'partidaVersusControllerProvider';
}

/// Versus: cada teléfono juega su propia cocina con la misma semilla (la
/// misma fila de clientes) y publica su marcador para el rival.

abstract class _$PartidaVersusController extends $Notifier<EstadoPartida> {
  late final _$args =
      ref.$arg as ({String codigo, int semilla, String nivelId});
  String get codigo => _$args.codigo;
  int get semilla => _$args.semilla;
  String get nivelId => _$args.nivelId;

  EstadoPartida build({
    required String codigo,
    required int semilla,
    required String nivelId,
  });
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
    return element.handleCreate(
      ref,
      () => build(
        codigo: _$args.codigo,
        semilla: _$args.semilla,
        nivelId: _$args.nivelId,
      ),
    );
  }
}

/// Cooperativo: el anfitrión simula la cocina compartida (dos chefs) y la
/// publica 10 veces por segundo; el invitado la dibuja y le manda sus
/// toques, que el anfitrión aplica con el chef 2.

@ProviderFor(PartidaCoopController)
final partidaCoopControllerProvider = PartidaCoopControllerFamily._();

/// Cooperativo: el anfitrión simula la cocina compartida (dos chefs) y la
/// publica 10 veces por segundo; el invitado la dibuja y le manda sus
/// toques, que el anfitrión aplica con el chef 2.
final class PartidaCoopControllerProvider
    extends $NotifierProvider<PartidaCoopController, EstadoPartida> {
  /// Cooperativo: el anfitrión simula la cocina compartida (dos chefs) y la
  /// publica 10 veces por segundo; el invitado la dibuja y le manda sus
  /// toques, que el anfitrión aplica con el chef 2.
  PartidaCoopControllerProvider._({
    required PartidaCoopControllerFamily super.from,
    required ({String codigo, int semilla, String nivelId, bool anfitrion})
    super.argument,
  }) : super(
         retry: null,
         name: r'partidaCoopControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$partidaCoopControllerHash();

  @override
  String toString() {
    return r'partidaCoopControllerProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  PartidaCoopController create() => PartidaCoopController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EstadoPartida value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EstadoPartida>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PartidaCoopControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$partidaCoopControllerHash() =>
    r'd8ead4dcdd312d5f400aeeea1d26667a05efc473';

/// Cooperativo: el anfitrión simula la cocina compartida (dos chefs) y la
/// publica 10 veces por segundo; el invitado la dibuja y le manda sus
/// toques, que el anfitrión aplica con el chef 2.

final class PartidaCoopControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          PartidaCoopController,
          EstadoPartida,
          EstadoPartida,
          EstadoPartida,
          ({String codigo, int semilla, String nivelId, bool anfitrion})
        > {
  PartidaCoopControllerFamily._()
    : super(
        retry: null,
        name: r'partidaCoopControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Cooperativo: el anfitrión simula la cocina compartida (dos chefs) y la
  /// publica 10 veces por segundo; el invitado la dibuja y le manda sus
  /// toques, que el anfitrión aplica con el chef 2.

  PartidaCoopControllerProvider call({
    required String codigo,
    required int semilla,
    required String nivelId,
    required bool anfitrion,
  }) => PartidaCoopControllerProvider._(
    argument: (
      codigo: codigo,
      semilla: semilla,
      nivelId: nivelId,
      anfitrion: anfitrion,
    ),
    from: this,
  );

  @override
  String toString() => r'partidaCoopControllerProvider';
}

/// Cooperativo: el anfitrión simula la cocina compartida (dos chefs) y la
/// publica 10 veces por segundo; el invitado la dibuja y le manda sus
/// toques, que el anfitrión aplica con el chef 2.

abstract class _$PartidaCoopController extends $Notifier<EstadoPartida> {
  late final _$args =
      ref.$arg
          as ({String codigo, int semilla, String nivelId, bool anfitrion});
  String get codigo => _$args.codigo;
  int get semilla => _$args.semilla;
  String get nivelId => _$args.nivelId;
  bool get anfitrion => _$args.anfitrion;

  EstadoPartida build({
    required String codigo,
    required int semilla,
    required String nivelId,
    required bool anfitrion,
  });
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
    return element.handleCreate(
      ref,
      () => build(
        codigo: _$args.codigo,
        semilla: _$args.semilla,
        nivelId: _$args.nivelId,
        anfitrion: _$args.anfitrion,
      ),
    );
  }
}

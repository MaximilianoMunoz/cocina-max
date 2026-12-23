// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perfil_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(perfilRepository)
final perfilRepositoryProvider = PerfilRepositoryProvider._();

final class PerfilRepositoryProvider
    extends
        $FunctionalProvider<
          PerfilRepository,
          PerfilRepository,
          PerfilRepository
        >
    with $Provider<PerfilRepository> {
  PerfilRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'perfilRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$perfilRepositoryHash();

  @$internal
  @override
  $ProviderElement<PerfilRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PerfilRepository create(Ref ref) {
    return perfilRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PerfilRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PerfilRepository>(value),
    );
  }
}

String _$perfilRepositoryHash() => r'b0e89fb1b5ab5c686e446e7f74ae6d94583981c9';

/// Perfil del jugador con sesión. Si todavía no existe en Firestore, emite
/// uno nuevo con los valores iniciales (se guarda en la primera compra o
/// partida).

@ProviderFor(perfil)
final perfilProvider = PerfilProvider._();

/// Perfil del jugador con sesión. Si todavía no existe en Firestore, emite
/// uno nuevo con los valores iniciales (se guarda en la primera compra o
/// partida).

final class PerfilProvider
    extends
        $FunctionalProvider<
          AsyncValue<PerfilJugador>,
          PerfilJugador,
          Stream<PerfilJugador>
        >
    with $FutureModifier<PerfilJugador>, $StreamProvider<PerfilJugador> {
  /// Perfil del jugador con sesión. Si todavía no existe en Firestore, emite
  /// uno nuevo con los valores iniciales (se guarda en la primera compra o
  /// partida).
  PerfilProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'perfilProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$perfilHash();

  @$internal
  @override
  $StreamProviderElement<PerfilJugador> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<PerfilJugador> create(Ref ref) {
    return perfil(ref);
  }
}

String _$perfilHash() => r'1f4d6f2f69e45aa4b5060883924a5307244d070c';

@ProviderFor(miApariencia)
final miAparienciaProvider = MiAparienciaProvider._();

final class MiAparienciaProvider
    extends $FunctionalProvider<AparienciaChef, AparienciaChef, AparienciaChef>
    with $Provider<AparienciaChef> {
  MiAparienciaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'miAparienciaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$miAparienciaHash();

  @$internal
  @override
  $ProviderElement<AparienciaChef> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AparienciaChef create(Ref ref) {
    return miApariencia(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AparienciaChef value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AparienciaChef>(value),
    );
  }
}

String _$miAparienciaHash() => r'f568dc581f4303f10dfb4ba9ffdc120b2e13a2fe';

@ProviderFor(vibracionActiva)
final vibracionActivaProvider = VibracionActivaProvider._();

final class VibracionActivaProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  VibracionActivaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vibracionActivaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vibracionActivaHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return vibracionActiva(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$vibracionActivaHash() => r'8d3b02d286e5b44769e2bade3fbbf311417d77fe';

/// El nivel que se eligió en el mapa (`null` = el que toca jugar).

@ProviderFor(NivelEnMapa)
final nivelEnMapaProvider = NivelEnMapaProvider._();

/// El nivel que se eligió en el mapa (`null` = el que toca jugar).
final class NivelEnMapaProvider
    extends $NotifierProvider<NivelEnMapa, String?> {
  /// El nivel que se eligió en el mapa (`null` = el que toca jugar).
  NivelEnMapaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nivelEnMapaProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nivelEnMapaHash();

  @$internal
  @override
  NivelEnMapa create() => NivelEnMapa();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$nivelEnMapaHash() => r'020446949d354ec55635773d77a0926d907165ef';

/// El nivel que se eligió en el mapa (`null` = el que toca jugar).

abstract class _$NivelEnMapa extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// El nivel que va a abrir la pre-partida.

@ProviderFor(nivelElegido)
final nivelElegidoProvider = NivelElegidoProvider._();

/// El nivel que va a abrir la pre-partida.

final class NivelElegidoProvider
    extends $FunctionalProvider<Nivel, Nivel, Nivel>
    with $Provider<Nivel> {
  /// El nivel que va a abrir la pre-partida.
  NivelElegidoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nivelElegidoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nivelElegidoHash();

  @$internal
  @override
  $ProviderElement<Nivel> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Nivel create(Ref ref) {
    return nivelElegido(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Nivel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Nivel>(value),
    );
  }
}

String _$nivelElegidoHash() => r'1126c3fe3e11c9f1f6de97cfb1d9129844cdbf01';

/// El nivel que sigue al que se acaba de jugar, si ya quedó abierto.

@ProviderFor(siguienteNivel)
final siguienteNivelProvider = SiguienteNivelProvider._();

/// El nivel que sigue al que se acaba de jugar, si ya quedó abierto.

final class SiguienteNivelProvider
    extends $FunctionalProvider<Nivel?, Nivel?, Nivel?>
    with $Provider<Nivel?> {
  /// El nivel que sigue al que se acaba de jugar, si ya quedó abierto.
  SiguienteNivelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'siguienteNivelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$siguienteNivelHash();

  @$internal
  @override
  $ProviderElement<Nivel?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Nivel? create(Ref ref) {
    return siguienteNivel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Nivel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Nivel?>(value),
    );
  }
}

String _$siguienteNivelHash() => r'd7f2bf7d0ee4960ec5d342d112cee257e9ab4d5a';

/// Monedas de la última partida ganada, que se pueden duplicar con un
/// anuncio (`null` = ya se duplicaron o no hay).

@ProviderFor(MonedasParaDuplicar)
final monedasParaDuplicarProvider = MonedasParaDuplicarProvider._();

/// Monedas de la última partida ganada, que se pueden duplicar con un
/// anuncio (`null` = ya se duplicaron o no hay).
final class MonedasParaDuplicarProvider
    extends $NotifierProvider<MonedasParaDuplicar, int?> {
  /// Monedas de la última partida ganada, que se pueden duplicar con un
  /// anuncio (`null` = ya se duplicaron o no hay).
  MonedasParaDuplicarProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'monedasParaDuplicarProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$monedasParaDuplicarHash();

  @$internal
  @override
  MonedasParaDuplicar create() => MonedasParaDuplicar();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$monedasParaDuplicarHash() =>
    r'f3598936ca23afff5ee83ab2bb16506b74b5a4b8';

/// Monedas de la última partida ganada, que se pueden duplicar con un
/// anuncio (`null` = ya se duplicaron o no hay).

abstract class _$MonedasParaDuplicar extends $Notifier<int?> {
  int? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int?, int?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int?, int?>,
              int?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Lo que se ganó en la última partida (`null` mientras se guarda).

@ProviderFor(UltimaRecompensa)
final ultimaRecompensaProvider = UltimaRecompensaProvider._();

/// Lo que se ganó en la última partida (`null` mientras se guarda).
final class UltimaRecompensaProvider
    extends $NotifierProvider<UltimaRecompensa, Ganancia?> {
  /// Lo que se ganó en la última partida (`null` mientras se guarda).
  UltimaRecompensaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ultimaRecompensaProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ultimaRecompensaHash();

  @$internal
  @override
  UltimaRecompensa create() => UltimaRecompensa();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Ganancia? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Ganancia?>(value),
    );
  }
}

String _$ultimaRecompensaHash() => r'961c718dcd91c846a715ebd882672cd100287ea3';

/// Lo que se ganó en la última partida (`null` mientras se guarda).

abstract class _$UltimaRecompensa extends $Notifier<Ganancia?> {
  Ganancia? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Ganancia?, Ganancia?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Ganancia?, Ganancia?>,
              Ganancia?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Todo lo que cambia el perfil: resultado de partidas, compras, chef y
/// ajustes. El mensaje de error ya redactado queda en `state.mensajeDeError`.

@ProviderFor(ProgresoController)
final progresoControllerProvider = ProgresoControllerProvider._();

/// Todo lo que cambia el perfil: resultado de partidas, compras, chef y
/// ajustes. El mensaje de error ya redactado queda en `state.mensajeDeError`.
final class ProgresoControllerProvider
    extends $AsyncNotifierProvider<ProgresoController, void> {
  /// Todo lo que cambia el perfil: resultado de partidas, compras, chef y
  /// ajustes. El mensaje de error ya redactado queda en `state.mensajeDeError`.
  ProgresoControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'progresoControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$progresoControllerHash();

  @$internal
  @override
  ProgresoController create() => ProgresoController();
}

String _$progresoControllerHash() =>
    r'e72d8717d05bcd1d213da7691431817fc298744c';

/// Todo lo que cambia el perfil: resultado de partidas, compras, chef y
/// ajustes. El mensaje de error ya redactado queda en `state.mensajeDeError`.

abstract class _$ProgresoController extends $AsyncNotifier<void> {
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

/// Pasa al sonido lo que dicen los Ajustes (música y efectos). La app lo
/// observa desde la raíz para que siempre esté al día.

@ProviderFor(sonidoSegunAjustes)
final sonidoSegunAjustesProvider = SonidoSegunAjustesProvider._();

/// Pasa al sonido lo que dicen los Ajustes (música y efectos). La app lo
/// observa desde la raíz para que siempre esté al día.

final class SonidoSegunAjustesProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Pasa al sonido lo que dicen los Ajustes (música y efectos). La app lo
  /// observa desde la raíz para que siempre esté al día.
  SonidoSegunAjustesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sonidoSegunAjustesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sonidoSegunAjustesHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return sonidoSegunAjustes(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$sonidoSegunAjustesHash() =>
    r'112fb6546de06ef52f5b0946a25537a68c7a734c';

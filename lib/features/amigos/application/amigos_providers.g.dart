// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'amigos_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(amigosRepository)
final amigosRepositoryProvider = AmigosRepositoryProvider._();

final class AmigosRepositoryProvider
    extends
        $FunctionalProvider<
          AmigosRepository,
          AmigosRepository,
          AmigosRepository
        >
    with $Provider<AmigosRepository> {
  AmigosRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'amigosRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$amigosRepositoryHash();

  @$internal
  @override
  $ProviderElement<AmigosRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AmigosRepository create(Ref ref) {
    return amigosRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AmigosRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AmigosRepository>(value),
    );
  }
}

String _$amigosRepositoryHash() => r'59193d00e605252d72a841d134b0e0e1390ba888';

@ProviderFor(presenciaRepository)
final presenciaRepositoryProvider = PresenciaRepositoryProvider._();

final class PresenciaRepositoryProvider
    extends
        $FunctionalProvider<
          PresenciaRepository,
          PresenciaRepository,
          PresenciaRepository
        >
    with $Provider<PresenciaRepository> {
  PresenciaRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'presenciaRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$presenciaRepositoryHash();

  @$internal
  @override
  $ProviderElement<PresenciaRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PresenciaRepository create(Ref ref) {
    return presenciaRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PresenciaRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PresenciaRepository>(value),
    );
  }
}

String _$presenciaRepositoryHash() =>
    r'0afdd6996b9e53e6ca8a0c184605a8eda6246634';

/// Tener amigos pide haber entrado con Google o Apple.

@ProviderFor(puedeTenerAmigos)
final puedeTenerAmigosProvider = PuedeTenerAmigosProvider._();

/// Tener amigos pide haber entrado con Google o Apple.

final class PuedeTenerAmigosProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Tener amigos pide haber entrado con Google o Apple.
  PuedeTenerAmigosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'puedeTenerAmigosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$puedeTenerAmigosHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return puedeTenerAmigos(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$puedeTenerAmigosHash() => r'99214befb9cbb3d7dcf661ea5dab99df6742a6f9';

/// Publica lo que los amigos ven (nombre, nivel, chef, truck y menús) cada
/// vez que cambia el perfil, y lo marca en línea. Regresa su código para
/// que lo agreguen. La app lo observa desde la raíz.

@ProviderFor(miCodigo)
final miCodigoProvider = MiCodigoProvider._();

/// Publica lo que los amigos ven (nombre, nivel, chef, truck y menús) cada
/// vez que cambia el perfil, y lo marca en línea. Regresa su código para
/// que lo agreguen. La app lo observa desde la raíz.

final class MiCodigoProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, FutureOr<String?>>
    with $FutureModifier<String?>, $FutureProvider<String?> {
  /// Publica lo que los amigos ven (nombre, nivel, chef, truck y menús) cada
  /// vez que cambia el perfil, y lo marca en línea. Regresa su código para
  /// que lo agreguen. La app lo observa desde la raíz.
  MiCodigoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'miCodigoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$miCodigoHash();

  @$internal
  @override
  $FutureProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String?> create(Ref ref) {
    return miCodigo(ref);
  }
}

String _$miCodigoHash() => r'6cbdc39a18d315b6aa69dc35b89b5dc80af353bd';

/// Mis amistades (aceptadas y solicitudes).

@ProviderFor(misAmistades)
final misAmistadesProvider = MisAmistadesProvider._();

/// Mis amistades (aceptadas y solicitudes).

final class MisAmistadesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Amistad>>,
          List<Amistad>,
          Stream<List<Amistad>>
        >
    with $FutureModifier<List<Amistad>>, $StreamProvider<List<Amistad>> {
  /// Mis amistades (aceptadas y solicitudes).
  MisAmistadesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'misAmistadesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$misAmistadesHash();

  @$internal
  @override
  $StreamProviderElement<List<Amistad>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Amistad>> create(Ref ref) {
    return misAmistades(ref);
  }
}

String _$misAmistadesHash() => r'b3383c0b02cbf10db40a83ce8887d8efc5d95dfd';

/// Cuántas solicitudes de amistad me falta contestar.

@ProviderFor(solicitudesPorContestar)
final solicitudesPorContestarProvider = SolicitudesPorContestarProvider._();

/// Cuántas solicitudes de amistad me falta contestar.

final class SolicitudesPorContestarProvider
    extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Cuántas solicitudes de amistad me falta contestar.
  SolicitudesPorContestarProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'solicitudesPorContestarProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$solicitudesPorContestarHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return solicitudesPorContestar(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$solicitudesPorContestarHash() =>
    r'a56c8aaf1ee73fe36b4975075188dff0d6bbd19c';

@ProviderFor(perfilPublico)
final perfilPublicoProvider = PerfilPublicoFamily._();

final class PerfilPublicoProvider
    extends
        $FunctionalProvider<
          AsyncValue<PerfilPublico?>,
          PerfilPublico?,
          Stream<PerfilPublico?>
        >
    with $FutureModifier<PerfilPublico?>, $StreamProvider<PerfilPublico?> {
  PerfilPublicoProvider._({
    required PerfilPublicoFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'perfilPublicoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$perfilPublicoHash();

  @override
  String toString() {
    return r'perfilPublicoProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<PerfilPublico?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<PerfilPublico?> create(Ref ref) {
    final argument = this.argument as String;
    return perfilPublico(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PerfilPublicoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$perfilPublicoHash() => r'85cca755ba20c154526d8b6f37a0f3f3fdce23fa';

final class PerfilPublicoFamily extends $Family
    with $FunctionalFamilyOverride<Stream<PerfilPublico?>, String> {
  PerfilPublicoFamily._()
    : super(
        retry: null,
        name: r'perfilPublicoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PerfilPublicoProvider call(String uid) =>
      PerfilPublicoProvider._(argument: uid, from: this);

  @override
  String toString() => r'perfilPublicoProvider';
}

@ProviderFor(presenciaDe)
final presenciaDeProvider = PresenciaDeFamily._();

final class PresenciaDeProvider
    extends
        $FunctionalProvider<AsyncValue<Presencia>, Presencia, Stream<Presencia>>
    with $FutureModifier<Presencia>, $StreamProvider<Presencia> {
  PresenciaDeProvider._({
    required PresenciaDeFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'presenciaDeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$presenciaDeHash();

  @override
  String toString() {
    return r'presenciaDeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Presencia> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Presencia> create(Ref ref) {
    final argument = this.argument as String;
    return presenciaDe(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PresenciaDeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$presenciaDeHash() => r'c69651cebbc1f5ab9f3f2a327d9ff7bebedbaacb';

final class PresenciaDeFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Presencia>, String> {
  PresenciaDeFamily._()
    : super(
        retry: null,
        name: r'presenciaDeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PresenciaDeProvider call(String uid) =>
      PresenciaDeProvider._(argument: uid, from: this);

  @override
  String toString() => r'presenciaDeProvider';
}

@ProviderFor(likesDe)
final likesDeProvider = LikesDeFamily._();

final class LikesDeProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  LikesDeProvider._({
    required LikesDeFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'likesDeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$likesDeHash();

  @override
  String toString() {
    return r'likesDeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    final argument = this.argument as String;
    return likesDe(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LikesDeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$likesDeHash() => r'187654ab56f5dbbfe6ca544c5a035766970dc9a9';

final class LikesDeFamily extends $Family
    with $FunctionalFamilyOverride<Stream<int>, String> {
  LikesDeFamily._()
    : super(
        retry: null,
        name: r'likesDeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LikesDeProvider call(String uid) =>
      LikesDeProvider._(argument: uid, from: this);

  @override
  String toString() => r'likesDeProvider';
}

/// Invitaciones a jugar que me llegaron.

@ProviderFor(misInvitaciones)
final misInvitacionesProvider = MisInvitacionesProvider._();

/// Invitaciones a jugar que me llegaron.

final class MisInvitacionesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Invitacion>>,
          List<Invitacion>,
          Stream<List<Invitacion>>
        >
    with $FutureModifier<List<Invitacion>>, $StreamProvider<List<Invitacion>> {
  /// Invitaciones a jugar que me llegaron.
  MisInvitacionesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'misInvitacionesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$misInvitacionesHash();

  @$internal
  @override
  $StreamProviderElement<List<Invitacion>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Invitacion>> create(Ref ref) {
    return misInvitaciones(ref);
  }
}

String _$misInvitacionesHash() => r'3afe4ee68ac65df32e01027aceec6f8334b2e558';

/// Agregar, aceptar, quitar, me gusta, reportar e invitar a jugar. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.

@ProviderFor(AmigosController)
final amigosControllerProvider = AmigosControllerProvider._();

/// Agregar, aceptar, quitar, me gusta, reportar e invitar a jugar. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.
final class AmigosControllerProvider
    extends $AsyncNotifierProvider<AmigosController, void> {
  /// Agregar, aceptar, quitar, me gusta, reportar e invitar a jugar. El
  /// mensaje de error ya redactado queda en `state.mensajeDeError`.
  AmigosControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'amigosControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$amigosControllerHash();

  @$internal
  @override
  AmigosController create() => AmigosController();
}

String _$amigosControllerHash() => r'910c4ef39969dcf4392e4f7ef40ab117804c2fb9';

/// Agregar, aceptar, quitar, me gusta, reportar e invitar a jugar. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.

abstract class _$AmigosController extends $AsyncNotifier<void> {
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

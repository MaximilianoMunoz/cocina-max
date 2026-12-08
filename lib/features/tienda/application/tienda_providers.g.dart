// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tienda_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Anuncios (AdMob). Sin Firebase (pruebas) no hay anuncios.

@ProviderFor(anuncios)
final anunciosProvider = AnunciosProvider._();

/// Anuncios (AdMob). Sin Firebase (pruebas) no hay anuncios.

final class AnunciosProvider
    extends
        $FunctionalProvider<
          AnunciosRepository,
          AnunciosRepository,
          AnunciosRepository
        >
    with $Provider<AnunciosRepository> {
  /// Anuncios (AdMob). Sin Firebase (pruebas) no hay anuncios.
  AnunciosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'anunciosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$anunciosHash();

  @$internal
  @override
  $ProviderElement<AnunciosRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AnunciosRepository create(Ref ref) {
    return anuncios(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AnunciosRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AnunciosRepository>(value),
    );
  }
}

String _$anunciosHash() => r'e829aaecf85b0328ede90e2455ea8dae5406e412';

/// Compras con dinero (App Store / Google Play).

@ProviderFor(compras)
final comprasProvider = ComprasProvider._();

/// Compras con dinero (App Store / Google Play).

final class ComprasProvider
    extends
        $FunctionalProvider<
          ComprasRepository,
          ComprasRepository,
          ComprasRepository
        >
    with $Provider<ComprasRepository> {
  /// Compras con dinero (App Store / Google Play).
  ComprasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'comprasProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$comprasHash();

  @$internal
  @override
  $ProviderElement<ComprasRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ComprasRepository create(Ref ref) {
    return compras(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ComprasRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ComprasRepository>(value),
    );
  }
}

String _$comprasHash() => r'0fa4a1ebb94e375510ce46226108bdcf3935ffbd';

/// Los productos con su precio (vacío si las tiendas no los tienen aún).

@ProviderFor(productosTienda)
final productosTiendaProvider = ProductosTiendaProvider._();

/// Los productos con su precio (vacío si las tiendas no los tienen aún).

final class ProductosTiendaProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ProductoEnTienda>>,
          List<ProductoEnTienda>,
          FutureOr<List<ProductoEnTienda>>
        >
    with
        $FutureModifier<List<ProductoEnTienda>>,
        $FutureProvider<List<ProductoEnTienda>> {
  /// Los productos con su precio (vacío si las tiendas no los tienen aún).
  ProductosTiendaProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productosTiendaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productosTiendaHash();

  @$internal
  @override
  $FutureProviderElement<List<ProductoEnTienda>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ProductoEnTienda>> create(Ref ref) {
    return productosTienda(ref);
  }
}

String _$productosTiendaHash() => r'b1d5155646b1a0a21911e7e5c8c9e3e737adabe3';

/// Entrega al perfil cada compra terminada. La app lo observa desde la raíz.

@ProviderFor(entregarCompras)
final entregarComprasProvider = EntregarComprasProvider._();

/// Entrega al perfil cada compra terminada. La app lo observa desde la raíz.

final class EntregarComprasProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Entrega al perfil cada compra terminada. La app lo observa desde la raíz.
  EntregarComprasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'entregarComprasProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$entregarComprasHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return entregarCompras(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$entregarComprasHash() => r'f486f967a24558192bae2b243d7242d6a2191528';

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'metricas_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Analytics y Crashlytics. Sin Firebase (pruebas) no reporta nada.

@ProviderFor(metricas)
final metricasProvider = MetricasProvider._();

/// Analytics y Crashlytics. Sin Firebase (pruebas) no reporta nada.

final class MetricasProvider
    extends $FunctionalProvider<Metricas, Metricas, Metricas>
    with $Provider<Metricas> {
  /// Analytics y Crashlytics. Sin Firebase (pruebas) no reporta nada.
  MetricasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'metricasProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$metricasHash();

  @$internal
  @override
  $ProviderElement<Metricas> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Metricas create(Ref ref) {
    return metricas(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Metricas value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Metricas>(value),
    );
  }
}

String _$metricasHash() => r'8ab1d153ce7b7f856c189c9c06ae2fed85ed2e98';

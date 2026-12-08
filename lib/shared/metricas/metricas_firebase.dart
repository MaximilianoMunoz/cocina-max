import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

import 'metricas.dart';

/// [Metricas] con Firebase Analytics (eventos recomendados para juegos:
/// `level_start`, `level_end`, `tutorial_complete`, `level_up`,
/// `spend_virtual_currency`, `login`) y Crashlytics. Nada de esto debe
/// detener el juego: los envíos no se esperan y sus errores se ignoran.
class MetricasFirebase implements Metricas {
  MetricasFirebase({required this.analytics, required this.crashlytics});

  final FirebaseAnalytics analytics;
  final FirebaseCrashlytics crashlytics;

  void _enviar(Future<void> Function() envio) {
    unawaited(envio().catchError((Object _) {}));
  }

  @override
  void usuario(String? uid) {
    _enviar(() => analytics.setUserId(id: uid));
    _enviar(() => crashlytics.setUserIdentifier(uid ?? ''));
  }

  @override
  void inicioPartida({required String nivel, required String modo}) {
    _enviar(
      () =>
          analytics.logLevelStart(levelName: nivel, parameters: {'modo': modo}),
    );
    _enviar(() => crashlytics.setCustomKey('nivel', nivel));
  }

  @override
  void finPartida({
    required String nivel,
    required String modo,
    required bool gano,
    required int estrellas,
    required int monedas,
    required int clientes,
    required int comboMaximo,
    required int strikes,
    required int quemados,
    String? motivo,
    bool? retoCumplido,
  }) {
    _enviar(
      () => analytics.logLevelEnd(
        levelName: nivel,
        success: gano ? 1 : 0,
        parameters: {
          'modo': modo,
          'estrellas': estrellas,
          'monedas': monedas,
          'clientes': clientes,
          'combo_maximo': comboMaximo,
          'strikes': strikes,
          'quemados': quemados,
          'motivo': ?motivo,
          if (retoCumplido != null) 'reto_cumplido': retoCumplido ? 1 : 0,
        },
      ),
    );
  }

  @override
  void tutorialTerminado() => _enviar(analytics.logTutorialComplete);

  @override
  void subioDeNivel(int nivel) =>
      _enviar(() => analytics.logLevelUp(level: nivel));

  @override
  void gasto({
    required String cosa,
    required int monedas,
    String moneda = 'monedas',
  }) => _enviar(
    () => analytics.logSpendVirtualCurrency(
      itemName: cosa,
      virtualCurrencyName: moneda,
      value: monedas,
    ),
  );

  @override
  void entro(String metodo) =>
      _enviar(() => analytics.logLogin(loginMethod: metodo));

  @override
  void error(Object error, StackTrace? pila, {String? motivo}) =>
      _enviar(() => crashlytics.recordError(error, pila, reason: motivo));
}

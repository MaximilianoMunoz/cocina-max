import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../metricas/metricas.dart';
import '../metricas/metricas_firebase.dart';

part 'metricas_providers.g.dart';

/// Analytics y Crashlytics. Sin Firebase (pruebas) no reporta nada.
@Riverpod(keepAlive: true)
Metricas metricas(Ref ref) => Firebase.apps.isEmpty
    ? const MetricasMudas()
    : MetricasFirebase(
        analytics: FirebaseAnalytics.instance,
        crashlytics: FirebaseCrashlytics.instance,
      );

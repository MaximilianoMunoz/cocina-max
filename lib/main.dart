import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app/app.dart';
import 'firebase_options.dart';
import 'shared/presentation/arte/precarga.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // El juego solo existe en horizontal y a pantalla completa (también está
  // fijado en Info.plist y AndroidManifest, esto cubre el arranque).
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  svg.cache.maximumSize = dibujosGuardados;

  // Las fuentes vienen en assets/fuentes: nunca se bajan de internet.
  GoogleFonts.config.allowRuntimeFetching = false;
  LicenseRegistry.addLicense(() async* {
    for (final fuente in ['Fredoka', 'LilitaOne']) {
      yield LicenseEntryWithLineBreaks([
        fuente,
      ], await rootBundle.loadString('assets/fuentes/OFL-$fuente.txt'));
    }
  });

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Analytics y Crashlytics solo en las versiones de las tiendas: lo que se
  // juega desde VS Code no ensucia los datos.
  final crashlytics = FirebaseCrashlytics.instance;
  await crashlytics.setCrashlyticsCollectionEnabled(!kDebugMode);
  await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(!kDebugMode);
  if (!kDebugMode) {
    FlutterError.onError = crashlytics.recordFlutterFatalError;
    WidgetsBinding.instance.platformDispatcher.onError = (error, pila) {
      crashlytics.recordError(error, pila, fatal: true);
      return true;
    };
  }

  runApp(const ProviderScope(child: CocinaMaxApp()));
}

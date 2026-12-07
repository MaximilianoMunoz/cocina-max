import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app/app.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // El juego solo existe en horizontal y a pantalla completa (también está
  // fijado en Info.plist y AndroidManifest, esto cubre el arranque).
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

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

  runApp(const ProviderScope(child: CocinaMaxApp()));
}

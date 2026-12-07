import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Antes de cualquier prueba: registra Fredoka y Lilita One con los nombres
/// que usa google_fonts, para que las pantallas se midan con las letras
/// reales (la fuente de pruebas de Flutter dibuja cada letra como un
/// cuadro y cambia los anchos y altos).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  const fuentes = {
    'Fredoka_regular': 'Fredoka-Regular',
    'Fredoka_500': 'Fredoka-Medium',
    'Fredoka_600': 'Fredoka-SemiBold',
    'Fredoka_700': 'Fredoka-Bold',
    'LilitaOne_regular': 'LilitaOne-Regular',
  };
  for (final MapEntry(key: familia, value: archivo) in fuentes.entries) {
    final bytes = await File('assets/fuentes/$archivo.ttf').readAsBytes();
    await (FontLoader(
      familia,
    )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
  }
  // Íconos de Material (vienen con el SDK de Flutter).
  final sdk = Platform.environment['FLUTTER_ROOT'];
  final iconos = File(
    '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  if (sdk != null && iconos.existsSync()) {
    final bytes = await iconos.readAsBytes();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
  }
  await testMain();
}

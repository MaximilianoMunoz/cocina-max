// Genera los PNG del ícono de la app a partir del concepto A del logo del
// canvas (la hamburguesa cuyo pan de arriba hace la "M") sobre talavera
// turquesa. Se corre a mano cuando cambie el ícono:
//
//   flutter test tool/icono/generar_icono.dart
//   dart run flutter_launcher_icons
//
// Deja en assets/icono/: icono.png (iOS y Android viejo), frente.png y
// fondo.png (ícono adaptable de Android), icono_play_512.png (ficha de
// Play Console) y splash.png / splash_android12.png (pantalla de arranque,
// `dart run flutter_native_splash:create`).
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cocina_max/shared/presentation/arte/svg_logo.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

const _tinta = '#3B1F14';

/// La hamburguesa-M del logo (viewBox 0 0 100 90, centro en 49, 45.5).
const _hamburguesa = cuerpoHamburguesaM;

/// Fondo turquesa con rayos suaves y puntos de talavera.
String _fondo() {
  final b = StringBuffer(
    '<defs><radialGradient id="f" cx="50%" cy="44%" r="72%">'
    '<stop offset="0" stop-color="#5BDDD2"/><stop offset=".55" stop-color="#17B2A6"/>'
    '<stop offset="1" stop-color="#0E8A80"/></radialGradient></defs>'
    '<rect width="1024" height="1024" fill="url(#f)"/>',
  );
  // Rayos de sol desde el centro.
  const rayos = 16;
  for (var i = 0; i < rayos; i += 2) {
    final a1 = i * 2 * math.pi / rayos;
    final a2 = (i + 1) * 2 * math.pi / rayos;
    String p(double a) =>
        '${(512 + math.cos(a) * 900).toStringAsFixed(1)},${(470 + math.sin(a) * 900).toStringAsFixed(1)}';
    b.write(
      '<polygon points="512,470 ${p(a1)} ${p(a2)}" fill="#FFFFFF" fill-opacity=".07"/>',
    );
  }
  // Florecitas de talavera en la orilla (donde el sistema recorta menos).
  for (var y = 64; y < 1024; y += 128) {
    for (var x = 64; x < 1024; x += 128) {
      final cerca = math.sqrt(math.pow(x - 512, 2) + math.pow(y - 500, 2));
      if (cerca < 380) continue;
      b.write('<g fill="#FFF3D6" fill-opacity=".22">');
      for (final (dx, dy) in [(0, -14), (14, 0), (0, 14), (-14, 0)]) {
        b.write('<circle cx="${x + dx}" cy="${y + dy}" r="8"/>');
      }
      b.write(
        '</g><circle cx="$x" cy="$y" r="5" fill="#6A2C8F" fill-opacity=".35"/>',
      );
    }
  }
  return b.toString();
}

/// La hamburguesa con su sombra, centrada en (512, [centroY]) y de [ancho]
/// pixeles, más dos destellos.
String _frente({required double ancho, double centroY = 500}) {
  final escala = ancho / 92;
  final tx = 512 - 49 * escala;
  final ty = centroY - 45.5 * escala;
  final sombraY = centroY + 44 * escala;
  String destello(double x, double y, double r) =>
      '<path d="M$x ${y - r}Q$x $y ${x + r} ${y}Q$x $y $x ${y + r}Q$x $y ${x - r} ${y}Q$x $y $x ${y - r}z" '
      'fill="#FFC229" stroke="$_tinta" stroke-width="${r * .14}" stroke-linejoin="round"/>';
  return '<ellipse cx="512" cy="${sombraY.toStringAsFixed(1)}" rx="${(ancho * .46).toStringAsFixed(1)}" ry="${(ancho * .055).toStringAsFixed(1)}" fill="#0B5F58" fill-opacity=".45"/>'
      '<g transform="translate(${tx.toStringAsFixed(2)} ${ty.toStringAsFixed(2)}) scale(${escala.toStringAsFixed(4)})">$_hamburguesa</g>'
      '${destello(512 + ancho * .47, centroY - ancho * .36, ancho * .07)}'
      '${destello(512 - ancho * .5, centroY - ancho * .2, ancho * .045)}';
}

String _svg(String cuerpo) =>
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024" width="1024" height="1024">$cuerpo</svg>';

Future<void> _guardar(String svg, String ruta, int lado) async {
  final info = await vg.loadPicture(SvgStringLoader(svg), null);
  final grabadora = ui.PictureRecorder();
  final lienzo = ui.Canvas(grabadora)..scale(lado / 1024);
  lienzo.drawPicture(info.picture);
  final imagen = await grabadora.endRecording().toImage(lado, lado);
  final png = await imagen.toByteData(format: ui.ImageByteFormat.png);
  info.picture.dispose();
  final archivo = File(ruta)..createSync(recursive: true);
  archivo.writeAsBytesSync(png!.buffer.asUint8List());
}

void main() {
  testWidgets('genera el ícono', (tester) async {
    await tester.runAsync(() async {
      const carpeta = 'assets/icono';
      final completo = _svg('${_fondo()}${_frente(ancho: 720)}');
      await _guardar(completo, '$carpeta/icono.png', 1024);
      await _guardar(completo, '$carpeta/icono_play_512.png', 512);
      await _guardar(_svg(_fondo()), '$carpeta/fondo.png', 1024);
      // Android recorta el ícono adaptable: lo importante va en el 66 %
      // del centro.
      await _guardar(
        _svg(_frente(ancho: 560, centroY: 512)),
        '$carpeta/frente.png',
        1024,
      );
      // Pantalla de arranque: la hamburguesa sola sobre fondo transparente
      // (el color lo pone flutter_native_splash). En Android 12 el sistema
      // la recorta en círculo: va más chica.
      await _guardar(
        _svg(_frente(ancho: 700, centroY: 512)),
        '$carpeta/splash.png',
        1024,
      );
      await _guardar(
        _svg(_frente(ancho: 520, centroY: 512)),
        '$carpeta/splash_android12.png',
        1152,
      );
    });
    expect(File('assets/icono/icono.png').existsSync(), isTrue);
  });
}

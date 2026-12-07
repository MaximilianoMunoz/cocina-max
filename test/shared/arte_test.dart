import 'package:cocina_max/features/jugador/domain/apariencia_chef.dart';
import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/shared/presentation/arte/svg_chef.dart';
import 'package:cocina_max/shared/presentation/arte/svg_cliente.dart';
import 'package:cocina_max/shared/presentation/arte/svg_ingrediente.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('todo el arte SVG se puede leer', (tester) async {
    final svgs = <String>[
      for (final tipo in TipoCliente.values)
        for (final e in ExpresionCliente.values) svgCliente(tipo, e),
      for (final a in AparienciaChef.ejemplos.values)
        for (final pose in PoseChef.values) svgChef(a, pose, jugador: 1),
      for (final i in Ingrediente.values)
        for (final e in [null, ...EstadoCoccion.values])
          svgIngrediente(i, estado: e, llenado: .5),
    ];
    await tester.runAsync(() async {
      for (final svg in svgs) {
        final info = await vg.loadPicture(SvgStringLoader(svg), null);
        info.picture.dispose();
      }
    });
    expect(svgs, isNotEmpty);
  });
}

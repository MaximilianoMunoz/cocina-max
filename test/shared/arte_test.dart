import 'package:cocina_max/features/jugador/domain/apariencia_chef.dart';
import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/shared/presentation/arte/arte_comida.dart';
import 'package:cocina_max/shared/presentation/arte/arte_comun.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/degradados_cocina.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/perspectiva.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_barra.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_freidora.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_piezas.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_trastes.dart';
import 'package:cocina_max/shared/presentation/arte/degradados.dart';
import 'package:cocina_max/shared/presentation/arte/degradados_menu.dart';
import 'package:cocina_max/shared/presentation/arte/svg_chef.dart';
import 'package:cocina_max/shared/presentation/arte/svg_cliente.dart';
import 'package:cocina_max/shared/presentation/arte/svg_cocina.dart';
import 'package:cocina_max/shared/presentation/arte/svg_equipo.dart';
import 'package:cocina_max/shared/presentation/arte/svg_fiesta.dart';
import 'package:cocina_max/shared/presentation/arte/svg_hamburguesa.dart';
import 'package:cocina_max/shared/presentation/arte/svg_hotdog.dart';
import 'package:cocina_max/shared/presentation/arte/svg_ingrediente.dart';
import 'package:cocina_max/shared/presentation/arte/svg_truck.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

const _adornos = [
  'calavera',
  'mascara',
  'nopal',
  'maceta',
  'cochinito',
  'molcajete',
  'papelPicado',
  'pinata',
  'foquitos',
];

/// Todo el arte de la partida y del truck.
List<String> _todos() => [
  for (final tipo in TipoCliente.values)
    for (final e in ExpresionCliente.values) ...[
      svgCliente(tipo, e),
      svgClienteDePie(tipo, e),
      ?svgManosCliente(tipo, e),
    ],
  for (final a in AparienciaChef.ejemplos.values)
    for (final pose in PoseChef.values) svgChef(a, pose, jugador: 1),
  for (final i in Ingrediente.values)
    for (final punto in [null, 0.0, .5, 1.0, 1.5, 2.0])
      svgIngrediente(i, punto: punto, llenado: .5),
  svgHamburguesa(const [
    Ingrediente.panArriba,
    Ingrediente.queso,
    Ingrediente.lechuga,
    Ingrediente.jitomate,
    Ingrediente.aguacate,
    Ingrediente.catsup,
    Ingrediente.carne,
    Ingrediente.panAbajo,
  ]).svg,
  svgHotDog(salchicha: true, toppings: ToppingHotDog.values.toSet()),
  for (final nivel in [1, 2, 3]) ...[
    svgPiezaPlancha(nivel),
    svgPiezaFreidora(nivel),
    svgPiezaAguas(nivel),
    svgToldo(nivel),
    svgLetrero(nivel),
  ],
  for (final cosa in [null, Ingrediente.papas, Ingrediente.aros])
    for (final enCazo in [true, false])
      svgCanastillaMesa(
        cosa,
        1,
        ancho: 90,
        alto: 60,
        inclina: 4,
        enCazo: enCazo,
      ),
  for (final i in Ingrediente.values)
    if (i.estacion == Estacion.verduras || i.estacion == Estacion.salsas)
      svgTraste(i),
  for (final i in [
    Ingrediente.carne,
    Ingrediente.salchicha,
    Ingrediente.tortilla,
  ])
    svgCrudoMesa(const Perspectiva(centro: 422), 300, 440, i).svg,
  for (var k = 0; k <= 7; k++) svgPinata(k),
  for (var k = 0; k < 8; k++) ...[svgDulce(k), svgPedazo(k)],
  for (final fiesta in [true, false]) svgCalle(fiesta: fiesta),
  svgPapelPicado,
  svgFoquitos,
  svgEstallido,
  svgResplandor,
  svgMoneda,
  for (final aro in [null, 'listo', 'elegido']) svgPlato(aro),
  svgBoteMesa,
  svgMaceta,
  for (final roja in [true, false]) svgTapaBoteMesa(roja: roja),
  for (final estilo in ['talavera', 'cantina', 'neon', 'fiesta'])
    svgBarra(estilo, ancho: 844),
  for (final id in _adornos) svgAdorno(id),
  for (final estilo in ['talavera', 'cantina', 'neon'])
    svgCocinaPorDentro(
      estilo: estilo,
      adornos: const {
        'pared': 'mascara',
        'barra': 'molcajete',
        'techo': 'foquitos',
      },
    ),
  for (final m in MascotaTruck.values)
    svgTruck(
      cuerpo: '#17B2A6',
      toldoA: '#E8412C',
      toldoB: '#FFF3D6',
      mascota: m,
    ),
];

void main() {
  testWidgets('todo el arte SVG se puede leer', (tester) async {
    final svgs = _todos();
    await tester.runAsync(() async {
      for (final svg in svgs) {
        final info = await vg.loadPicture(SvgStringLoader(svg), null);
        info.picture.dispose();
      }
    });
    expect(svgs, isNotEmpty);
  });

  test('cada dibujo trae los degradados que usa', () {
    final usa = RegExp(r'url\(#([^)]+)\)');
    for (final svg in _todos()) {
      for (final m in usa.allMatches(svg)) {
        expect(
          svg.contains('id="${m[1]}"'),
          isTrue,
          reason: 'falta ${m[1]} en ${svg.substring(0, 200)}',
        );
      }
    }
  });

  test('cada degradado tiene el nombre con el que se pide', () {
    for (final MapEntry(:key, :value) in {
      ...degradados,
      ...degradadosCocina,
      ...degradadosMenu,
    }.entries) {
      expect(value, contains('id="$key"'));
    }
  });

  test('incrustar encaja un dibujo en su cuadro', () {
    final dentro = incrustar(documento('10 20 100 50', '<g/>'), 5, 6, 50, 25);
    expect(dentro, contains('translate(5.0 6.0)'));
    expect(dentro, contains('scale(0.5000 0.5000)'));
    expect(dentro, contains('translate(-10.0 -20.0)'));
    expect(dentro, isNot(contains('<svg')));
  });

  test('los adornos del catálogo tienen dibujo', () {
    for (final id in _adornos) {
      expect(cuerpoAdorno(id), isNotEmpty);
    }
  });
}

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'arte_comida.dart';
import 'arte_comun.dart';
import 'svg_ingrediente.dart';
import '../../../features/partida/domain/ingrediente.dart';

/// Los íconos del juego, dibujados con el mismo volumen que lo demás.
enum Icono {
  moneda,
  chile,
  estrella,
  estrellaVacia,
  engrane,
  volver,
  siguiente,
  abajo,
  candado,
  palomita,
  mas,
  mapa,
  reloj,
  pareja,
  lapiz,
  copiar,
  dado,
  corazon,
  vida,
  vidaPerdida,
  cruz,
  musica,
  efectos,
  vibracion,
  consejo,
  repetir,
  anuncio,
  sinAnuncios,
  borrar,
  pausa,
  seguir,
  salir,
  // Ayudas (power-ups).
  hielo,
  flama,
  frascoPropina,
  rayo,
  // A dónde ir desde Inicio.
  equipo,
  menus,
  tienda,
  // Retos.
  sinQuemar,
  sonrisa,
  fila,
  // En pareja: caritas y quién ganó.
  risa,
  susto,
  aplauso,
  trofeo,
  // Chiquitos de la cocina.
  mano,
  alerta,
  manecillas,
}

final _iconos = <Icono, String>{};

String svgIcono(Icono i) => _iconos.putIfAbsent(i, () => _dibujo(i));

/// Un ícono en un cuadro de [tam].
class IconoJuego extends StatelessWidget {
  const IconoJuego(this.icono, {super.key, this.tam = 24});

  final Icono icono;
  final double tam;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.string(svgIcono(icono), width: tam, height: tam);
}

/// Las tres estrellas de un nivel, con [ganadas] prendidas.
class TresEstrellas extends StatelessWidget {
  const TresEstrellas(this.ganadas, {super.key, this.tam = 16});

  final int ganadas;
  final double tam;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < 3; i++)
        Padding(
          padding: EdgeInsets.only(left: i == 0 ? 0 : tam * .06),
          child: IconoJuego(
            i < ganadas ? Icono.estrella : Icono.estrellaVacia,
            tam: tam,
          ),
        ),
    ],
  );
}

/// El chile de oro (centro en 0, 0), para armar canastas.
const cuerpoChile =
    '<path d="M-10 -7C-13 4 -6 13 9 13C13 13 14 11 11 10C3 8 1 2 2 -6C1 -11 -8 -12 -10 -7z" fill="#FFC229" stroke="#8A4B00" stroke-width="1.7" stroke-linejoin="round"/>'
    '<path d="M-7 -4C-8 3 -4 8 1 10" stroke="#FFF3B0" stroke-width="2.2" fill="none" stroke-linecap="round"/>'
    '<path d="M-9 -8C-6 -12 0 -12 2 -7C-1 -5 -6 -5 -9 -8z" fill="#5DB52E" stroke="#22500B" stroke-width="1.4" stroke-linejoin="round"/>'
    '<path d="M-4 -11Q-4 -15 0 -16" stroke="#3F8A1B" stroke-width="2.6" fill="none" stroke-linecap="round"/>';

const _rayo =
    '<path d="M5 -25L-15 4H-2L-6 25L15 -6H2z" fill="#FFC229" stroke="#8A4B00" stroke-width="2" stroke-linejoin="round"/>'
    '<path d="M2 -15L-7 0" stroke="#FFF6C8" stroke-width="3" stroke-linecap="round"/>';

String _estrella(
  String relleno,
  String linea, {
  bool brillo = true,
}) => documento(
  '0 0 24 24',
  '<path d="M12 1.6L15.1 8.5L22.6 9.3L17 14.3L18.6 21.7L12 17.9L5.4 21.7L7 14.3L1.4 9.3L8.9 8.5z" fill="$relleno" stroke="$linea" stroke-width="1.5" stroke-linejoin="round"/>'
      '${brillo ? '<path d="M8 10.5L10.5 9.9L12 6.5" stroke="#FFF6C8" stroke-width="1.7" fill="none" stroke-linecap="round" stroke-linejoin="round"/>' : ''}',
);

String _corazon(String color, String linea, {bool brillo = false}) => documento(
  '-1 -1 24 23',
  '<path d="M11 19.500C-3 9 1.500 1 7 1C9.500 1 11 3 11 4.500C11 3 12.500 1 15 1C20.500 1 25 9 11 19.500z" fill="$color" stroke="$linea" stroke-width="1.600" stroke-linejoin="round"/>'
      '${brillo ? trazo('M4.500 7.500Q4.500 4.500 7 4', '#FFFFFF', 2, ' opacity=".85"') : ''}',
);

String _linea(String viewBox, String d, String color, double w) =>
    documento(viewBox, trazo(d, color, w));

String _dibujo(Icono i) => switch (i) {
  Icono.moneda => documento('-14 -14 28 29', mover(0, 0, .86, cuerpoMoneda())),
  Icono.chile => documento('-17 -18 34 34', cuerpoChile),
  Icono.estrella => _estrella('#FFC929', '#A86400'),
  Icono.estrellaVacia => _estrella('#D9C6AE', '#A48C72', brillo: false),
  Icono.engrane => documento(
    '-12 -12 24 24',
    '${[for (var a = 0; a < 360; a += 45) '<rect x="-2.6" y="-11.5" width="5.2" height="6" rx="1.5" fill="#FFC229" transform="rotate($a)"/>'].join()}'
        '<circle r="8" fill="#FFC229"/><circle r="3.4" fill="#4B1766"/>',
  ),
  Icono.volver => _linea('-1 0 20 20', 'M13 3L5 10L13 17', '#FFFFFF', 4),
  Icono.siguiente => _linea('-2 0 16 16', 'M3 2L9 8L3 14', '#A9682F', 3.4),
  Icono.abajo => _linea('0 -3 16 16', 'M2 2L8 8L14 2', '#A9682F', 3.4),
  Icono.candado => documento(
    '0 0 20 20',
    '<path d="M6 9V6a4 4 0 0 1 8 0v3" stroke="#6B5A4E" stroke-width="2.6" fill="none"/><rect x="3.5" y="8.5" width="13" height="10" rx="2.5" fill="#6B5A4E"/>',
  ),
  Icono.palomita => _linea('0 -1 18 18', 'M2 8L7 13L16 3', '#FFFFFF', 4),
  Icono.mas => documento(
    '0 0 26 26',
    '<circle cx="13" cy="13" r="12" fill="#5DB52E" stroke="#22500B" stroke-width="1.5"/>${trazo('M13 7v12M7 13h12', '#FFFFFF', 3)}',
  ),
  Icono.mapa => documento(
    '0 -1 18 18',
    '<path d="M1 3L6 1V13L1 15zM12 3L17 1V13L12 15z" fill="#FFC229"/><path d="M6 1L12 3V15L6 13z" fill="#E8412C"/>',
  ),
  Icono.reloj => documento(
    '-1 0 20 20',
    '<rect x="6.5" width="5" height="3" rx="1" fill="#FFC229"/><circle cx="9" cy="11.5" r="8" fill="#FFC229"/>${trazo('M9 7v4.500l3 2', '#4B1766', 2)}',
  ),
  Icono.pareja => documento(
    '0 -3 22 22',
    '<circle cx="7" cy="4.5" r="4" fill="#FF7DBB"/><path d="M0 16C0 7 14 7 14 16z" fill="#FF7DBB"/><circle cx="16" cy="5" r="3.5" fill="#4FE0D2"/><path d="M14.5 16C15 12 14 10.500 13 9.500C17 7.500 22 10 22 16z" fill="#4FE0D2"/>',
  ),
  Icono.lapiz => documento(
    '0 0 16 16',
    '<path d="M2 14L3 10L11 2L14 5L6 13z" fill="#FFC229" stroke="#8A5A2A" stroke-width="1.6" stroke-linejoin="round"/>',
  ),
  Icono.copiar => documento(
    '-1 0 22 22',
    '<rect x="6" y="6" width="12" height="14" rx="2.5" fill="#FFFFFF" stroke="#7431A6" stroke-width="2.2"/>${trazo('M13 3H4Q2 3 2 5V15', '#7431A6', 2.2)}',
  ),
  Icono.dado => documento(
    '0 0 24 24',
    '<rect x="2" y="2" width="20" height="20" rx="5" fill="#FFFFFF"/><g fill="#0D8179"><circle cx="7.5" cy="7.5" r="2.2"/><circle cx="16.5" cy="7.5" r="2.2"/><circle cx="12" cy="12" r="2.2"/><circle cx="7.5" cy="16.5" r="2.2"/><circle cx="16.5" cy="16.5" r="2.2"/></g>',
  ),
  Icono.corazon => documento(
    '0 -1 22 22',
    '<path d="M11 19C-2 9 2 1 7 1C9.500 1 11 3 11 5C11 3 12.500 1 15 1C20 1 24 9 11 19z" fill="#FFFFFF"/>',
  ),
  Icono.vida => _corazon('#FF5A48', '#7A0F08', brillo: true),
  Icono.vidaPerdida => _corazon('#6B3C8C', '#2C0A40'),
  Icono.cruz => _linea(
    '0 0 18 18',
    'M3.5 3.5L14.5 14.5M14.5 3.5L3.5 14.5',
    '#FFFFFF',
    4,
  ),
  Icono.musica => documento(
    '0 0 24 24',
    '${trazo('M8 18V5L20 3V15', '#FFC229', 3)}<circle cx="5.5" cy="18" r="3.5" fill="#FFC229"/><circle cx="17.5" cy="15.5" r="3.5" fill="#FFC229"/>',
  ),
  Icono.efectos => documento(
    '0 0 24 24',
    '<path d="M3 9H7L13 4V20L7 15H3z" fill="#FFC229"/>${trazo('M16 8Q19 12 16 16M19 5Q24 12 19 19', '#FFC229', 2.6)}',
  ),
  Icono.vibracion => documento(
    '0 0 24 24',
    '<rect x="7" y="3" width="10" height="18" rx="2.5" fill="#FFC229"/>${trazo('M3 8V16M21 8V16', '#FFC229', 2.6)}',
  ),
  Icono.consejo => documento(
    '-3 0 26 26',
    '<path d="M10 1C3 1 0 7 2 12C3 15 6 16 6 19H14C14 16 17 15 18 12C20 7 17 1 10 1z" fill="#FFC229" stroke="#8A4B00" stroke-width="1.6"/><rect x="6" y="20" width="8" height="5" rx="2" fill="#7A6A5C"/>',
  ),
  Icono.repetir => documento(
    '0 0 26 26',
    '${trazo('M21 13A8.500 8.500 0 1 1 17.500 6', '#8A5A2A', 4)}<path d="M14 1L22 6.500L15 12z" fill="#8A5A2A"/>',
  ),
  Icono.anuncio => documento(
    '0 -1 24 24',
    '<rect x="1" y="3" width="22" height="16" rx="4" fill="#6B3E00"/><path d="M9 7L16 11L9 15z" fill="#FFE680"/>',
  ),
  Icono.sinAnuncios => documento(
    '0 -2 38 38',
    '<rect x="3" y="7" width="32" height="22" rx="5" fill="#4B1766" stroke="#220634" stroke-width="1.6"/><path d="M15 12L25 18L15 24z" fill="#FFC229"/>${trazo('M4 31L34 3', '#FFFFFF', 7)}${trazo('M4 31L34 3', '#E8412C', 4)}',
  ),
  Icono.borrar => documento(
    '0 -3 22 22',
    '<path d="M8 1H20V15H8L1 8z" fill="#FFFFFF"/>${trazo('M11 5L16 11M16 5L11 11', '#E8412C', 2.2)}',
  ),
  Icono.pausa => documento(
    '0 0 20 20',
    '<rect x="4" y="3" width="4.500" height="14" rx="1.800" fill="#FFFFFF"/><rect x="11.500" y="3" width="4.500" height="14" rx="1.800" fill="#FFFFFF"/>',
  ),
  Icono.seguir => documento(
    '0 0 20 20',
    '<path d="M6 3.500L16 10L6 16.500z" fill="#FFFFFF" stroke="#FFFFFF" stroke-width="2" stroke-linejoin="round"/>',
  ),
  Icono.salir => documento(
    '0 0 24 24',
    '<path d="M4 3H13V21H4z" fill="#A9682F"/><circle cx="10.500" cy="12" r="1.200" fill="#FFF3DC"/>${trazo('M15 12H22M19 8.500L22 12L19 15.500', '#8A5A2A', 2.6)}',
  ),
  Icono.hielo => documento(
    '-25 -23 50 50',
    '<path d="M-15 -20H15L17 -12V20Q17 24 13 24H-13Q-17 24 -17 20V-12z" fill="#BFEBF7" stroke="#2A6E8A" stroke-width="1.8" stroke-linejoin="round"/>'
        '${trazo('M0 -10V16M-11 -3.500L11 9.500M11 -3.500L-11 9.500', '#FFFFFF', 4)}${trazo('M0 -10V16M-11 -3.500L11 9.500M11 -3.500L-11 9.500', '#2D9FC9', 2)}'
        '${trazo('M-12 -16V14', '#FFFFFF', 2.6, ' opacity=".8"')}',
  ),
  Icono.flama => documento(
    '-25 -26 50 52',
    '<path d="M0 24C-18 24 -20 4 -8 -6C-8 0 -4 2 -2 0C-6 -12 2 -20 6 -24C5 -12 18 -6 17 8C17 18 10 24 0 24z" fill="#FF7A1F" stroke="#8A2A08" stroke-width="1.8" stroke-linejoin="round"/><path d="M0 22C-9 22 -10 11 -3 5C-2 9 2 9 3 4C9 9 10 22 0 22z" fill="#FFE27A"/>',
  ),
  Icono.frascoPropina => documento(
    '-25 -24 50 50',
    '<path d="M-13 -12H13L16 18Q16 24 10 24H-10Q-16 24 -16 18z" fill="#EAF7FA" fill-opacity=".85" stroke="#4B5C66" stroke-width="1.8" stroke-linejoin="round"/>'
        '${mover(-5, 14, .5, cuerpoMoneda())}${mover(6, 15, .5, cuerpoMoneda())}${mover(0, 5, .5, cuerpoMoneda())}'
        '<rect x="-15" y="-18" width="30" height="8" rx="3" fill="#C98245" stroke="#5A2A0C" stroke-width="1.6"/>',
  ),
  Icono.rayo => documento('-26 -26 52 52', _rayo),
  Icono.equipo => documento(
    '-25 -26 50 50',
    '${trazo('M-15 8L-19 20M15 8L19 20', '#4B5C66', 3.6)}<path d="M-22 -4H22L18 10H-18z" fill="#3A3036" stroke="#15100F" stroke-width="1.6" stroke-linejoin="round"/>'
        '<path d="M-15 5L-13 0L-10 5L-7 -1L-4 5L0 -1L3 5L7 0L10 5L13 0L15 5z" fill="#FF8A1F"/><rect x="-24" y="-8" width="48" height="6" rx="3" fill="url(#aceroVivo)" stroke="#4B5C66" stroke-width="1.5"/>'
        '${mover(-9, -12, .34, cuerpoCarne(1))}${mover(11, -12, .34, cuerpoCarne(.5))}'
        '${trazo('M-9 -18q-3 -3 0 -6M11 -18q3 -3 0 -6', '#FFFFFF', 2, ' opacity=".85"')}',
  ),
  Icono.menus => documento(
    '-26 -28 52 52',
    '${mover(-7, 12, .5, () {
      final b = StringBuffer(cuerpoPanAbajo());
      var y = 0.0;
      for (final c in const ['carne', 'lechuga', 'queso']) {
        final capa = capaHamburguesa(c)!;
        y -= capa.sube;
        b.write(mover(0, y, 1, capa.dibujo));
      }
      b.write(mover(0, y - 5, 1, cuerpoPanArriba()));
      return b.toString();
    }())}${colocar(cuerpoIngrediente(Ingrediente.jamaica), 15, 7, .56)}',
  ),
  Icono.tienda => documento(
    '-25 -24 50 50',
    '<path d="M-19 -2H19V17Q19 19 17 19H-17Q-19 19 -19 17z" fill="#FFF3DC" stroke="#8A5A2A" stroke-width="1.5"/><rect x="-14" y="3" width="12" height="16" rx="2" fill="#17B2A6" stroke="#083F3B" stroke-width="1.3"/><rect x="2" y="3" width="13" height="10" rx="2" fill="#BFEAF5" stroke="#083F3B" stroke-width="1.3"/>'
        '${[for (var k = 0; k < 5; k++) '<path d="M${n(-22 + k * 8.8)} -17h8.800v13a4.400 4.400 0 0 1 -8.800 0z" fill="${k.isOdd ? '#FFF6E2' : '#E8412C'}" stroke="#6E140A" stroke-width="1.2"/>'].join()}'
        '${trazo('M-22 -16.500H22', '#6E140A', 2.2)}',
  ),
  Icono.sinQuemar => documento(
    '-25 -26 50 52',
    '<path d="M0 24C-18 24 -20 4 -8 -6C-8 0 -4 2 -2 0C-6 -12 2 -20 6 -24C5 -12 18 -6 17 8C17 18 10 24 0 24z" fill="#FF7A1F" stroke="#8A2A08" stroke-width="1.800" stroke-linejoin="round"/>${trazo('M-18 -16L18 20', '#FFFFFF', 9)}${trazo('M-18 -16L18 20', '#E8412C', 5)}',
  ),
  Icono.sonrisa => documento(
    '-13 -13 26 26',
    '<circle r="11.500" fill="#FFC929" stroke="#A86400" stroke-width="1.500"/><circle cx="-4" cy="-2.500" r="1.800" fill="#4A2508"/><circle cx="4" cy="-2.500" r="1.800" fill="#4A2508"/>${trazo('M-6 3Q0 9 6 3', '#4A2508', 2.2)}',
  ),
  Icono.fila => documento(
    '0 -3 22 22',
    '<circle cx="7" cy="4.500" r="4" fill="#FFC929"/><path d="M0 16C0 7 14 7 14 16z" fill="#FFC929"/><circle cx="16" cy="5" r="3.500" fill="#FFE27A"/><path d="M14.500 16C15 12 14 10.500 13 9.500C17 7.500 22 10 22 16z" fill="#FFE27A"/>',
  ),
  Icono.risa => documento(
    '-13 -13 26 26',
    '<circle r="11.500" fill="#FFC929" stroke="#A86400" stroke-width="1.500"/>${trazo('M-7 -3Q-4.500 -6 -2 -3M2 -3Q4.500 -6 7 -3', '#4A2508', 2)}<path d="M-6.500 1.500H6.500Q5.500 9 0 9T-6.500 1.500z" fill="#7A1A10" stroke="#4A2508" stroke-width="1.300" stroke-linejoin="round"/><path d="M-3.500 7Q0 4.500 3.500 7Q2 9 0 9T-3.500 7z" fill="#FF7A6A"/>',
  ),
  Icono.susto => documento(
    '-13 -13 26 26',
    '<circle r="11.500" fill="#8FD8F5" stroke="#1F6A8F" stroke-width="1.500"/><circle cx="-4" cy="-2.500" r="3" fill="#FFFFFF"/><circle cx="4" cy="-2.500" r="3" fill="#FFFFFF"/><circle cx="-4" cy="-2.200" r="1.300" fill="#173A4C"/><circle cx="4" cy="-2.200" r="1.300" fill="#173A4C"/><ellipse cy="5.500" rx="2.800" ry="3.500" fill="#173A4C"/>',
  ),
  Icono.aplauso => documento(
    '-14 -14 28 28',
    '<path d="M-11 12L-4 -5L6 5z" fill="#E4157A" stroke="#6E0A3C" stroke-width="1.500" stroke-linejoin="round"/>${trazo('M-8.500 5L-2 9.500', '#FFE27A', 2.4)}<ellipse cx="1" cy="0" rx="7" ry="2.600" fill="#FFC229" stroke="#6E0A3C" stroke-width="1.300" transform="rotate(45 1 0)"/>'
        '${trazo('M3 -5Q2 -9 5 -11M7 2Q10 3 12 1', '#17B2A6', 2)}<circle cx="9" cy="-6" r="2" fill="#5DB52E"/><circle cx="-1" cy="-10" r="1.600" fill="#FFC229"/><rect x="9.500" y="-12" width="3" height="3" rx=".6" fill="#FF7DBB"/><rect x="10" y="6" width="3" height="3" rx=".6" fill="#8E4DBA"/>',
  ),
  Icono.trofeo => documento(
    '-14 -14 28 28',
    '${trazo('M-8 -9H-12Q-12 -1 -6 0M8 -9H12Q12 -1 6 0', '#A86400', 2.6)}<path d="M-8 -12H8V-4Q8 4 0 4T-8 -4z" fill="#FFC929" stroke="#8A4B00" stroke-width="1.500" stroke-linejoin="round"/><path d="M-2 4H2V8H-2z" fill="#D98E0A"/><rect x="-7" y="8" width="14" height="4.500" rx="1.500" fill="#A9682F" stroke="#5A2A0C" stroke-width="1.300"/>${trazo('M-5 -9V-4', '#FFF6C8', 2.4)}',
  ),
  Icono.mano => documento(
    '0 0 48 48',
    '<path d="M17 25V9Q17 5 20.500 5T24 9V21Q25 18.500 28 19T31 22Q32 20 34.500 21T37.500 24Q39 22.500 41 24T43 28V33Q43 44 31 44H28Q21 44 17 38L9 29Q7 26 9.500 24T15 25L17 27z" fill="#FFFFFF" stroke="#4A1D10" stroke-width="3" stroke-linejoin="round"/>${trazo('M24 21V28M31 23V29M37.500 25V30', '#D9BFA6', 2)}${trazo('M9 11Q10 6 14 4M27 4Q31 6 32 11', '#FFC229', 3)}',
  ),
  Icono.alerta => documento(
    '0 0 20 20',
    '${trazo('M10 3V11', '#6E140A', 3.6)}<circle cx="10" cy="16.200" r="2.200" fill="#6E140A"/>',
  ),
  Icono.manecillas => _linea('0 0 20 20', 'M10 4V10.500L14 13', '#4A1D10', 3),
};

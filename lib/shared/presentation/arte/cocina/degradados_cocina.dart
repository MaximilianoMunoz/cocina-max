/// Los degradados del equipo y los trastes de la cocina (`documento` los
/// agrega solos cuando un dibujo los usa).
library;

import '../degradados.dart';

final degradadosCocina = <String, String>{
  // svg_plancha.dart
  'aceroTapa': lineal(
    'aceroTapa',
    const [
      (0, '#C3D0D7', 1),
      (.3, '#FBFDFE', 1),
      (.55, '#D3DEE3', 1),
      (.8, '#F4F9FB', 1),
      (1, '#A9B9C2', 1),
    ],
    x2: 1,
    y2: .5,
  ),
  'fondoBrasa': redondo(
    'fondoBrasa',
    const [(0, '#FF9A35', 1), (.5, '#D4401A', 1), (1, '#5A170B', 1)],
    cy: .55,
    r: .7,
  ),
  'fondoBrasaLujo': redondo(
    'fondoBrasaLujo',
    const [(0, '#FFD06A', 1), (.5, '#F2661F', 1), (1, '#8A2610', 1)],
    cy: .55,
    r: .75,
  ),
  'ascua': redondo(
    'ascua',
    const [(0, '#FFF0A0', 1), (.4, '#FFB02E', 1), (1, '#F0501A', 1)],
    cx: .45,
    cy: .35,
    r: .7,
  ),
  'ascuaMedia': redondo(
    'ascuaMedia',
    const [(0, '#FF9A3A', 1), (.55, '#D8411A', 1), (1, '#7E1D0C', 1)],
    cx: .45,
    cy: .35,
    r: .75,
  ),
  'barroFrente': lineal('barroFrente', const [
    (0, '#E58A54', 1),
    (.5, '#C9632F', 1),
    (1, '#96411B', 1),
  ]),
  'barroTapa': lineal('barroTapa', const [
    (0, '#D9793F', 1),
    (.4, '#F2A470', 1),
    (1, '#C3602D', 1),
  ], x2: 1),
  'aroLumbre': redondo('aroLumbre', const [
    (0, '#FFE58A', 1),
    (.88, '#FFC23A', 1),
    (.95, '#FF7A1F', 1),
    (1, '#C5300E', 1),
  ]),
  'fierroOrilla': lineal('fierroOrilla', const [
    (0, '#A3989A', 1),
    (.35, '#5D5455', 1),
    (1, '#272222', 1),
  ], x2: .7),
  'fierro': redondo(
    'fierro',
    const [(0, '#5B5150', 1), (.55, '#423A3A', 1), (1, '#2A2424', 1)],
    cx: .42,
    cy: .36,
    r: .75,
  ),
  'calor': redondo('calor', const [
    (0, '#FF8A2B', .42),
    (.5, '#FF6A1C', .2),
    (1, '#FF6A1C', 0),
  ]),
  // svg_freidora.dart
  'paredTina': lineal('paredTina', const [
    (0, '#6B4A1A', 1),
    (.2, '#A9782A', 1),
    (1, '#5E3E12', 1),
  ]),
  'aceiteHondo': redondo(
    'aceiteHondo',
    const [
      (0, '#FFEE9A', 1),
      (.45, '#FFCB3D', 1),
      (.85, '#F0A01E', 1),
      (1, '#D07F0E', 1),
    ],
    cx: .42,
    cy: .4,
    r: .75,
  ),
  'cobreOrilla': lineal('cobreOrilla', const [
    (0, '#FFDDB4', 1),
    (.35, '#E9A05E', 1),
    (.7, '#B9672C', 1),
    (1, '#F2B27A', 1),
  ], x2: 1),
  'cobreAdentro': lineal('cobreAdentro', const [
    (0, '#7E3E14', 1),
    (.5, '#B86A2E', 1),
    (1, '#E39A58', 1),
  ]),
  'aroGas': redondo('aroGas', const [
    (0, '#BFE6FF', 1),
    (.82, '#5DB8FF', 1),
    (.93, '#2A7BE0', 1),
    (1, '#143E8C', 1),
  ]),
  // svg_aguas.dart
  'maderaClara': lineal(
    'maderaClara',
    const [(0, '#D9954F', 1), (.45, '#F0BC7C', 1), (1, '#C98544', 1)],
    x2: 1,
    y2: .6,
  ),
  'turquesaFrente': lineal('turquesaFrente', const [
    (0, '#3AD6C8', 1),
    (.5, '#17B2A6', 1),
    (1, '#0B7C74', 1),
  ]),
  'turquesaTapa': lineal('turquesaTapa', const [
    (0, '#7CEDE2', 1),
    (.5, '#22BFB2', 1),
    (1, '#109087', 1),
  ], x2: 1),
  // svg_trastes.dart
  'tablaClara': lineal(
    'tablaClara',
    const [(0, '#D08A48', 1), (.4, '#EDB673', 1), (1, '#C27B3A', 1)],
    x2: 1,
    y2: .7,
  ),
  'tablaFrente': lineal('tablaFrente', const [
    (0, '#C98545', 1),
    (1, '#87481C', 1),
  ]),
  'huecoAcero': lineal('huecoAcero', const [
    (0, '#7D8F99', 1),
    (.3, '#B4C3CB', 1),
    (1, '#E1EAEE', 1),
  ]),
  'huecoMadera': lineal('huecoMadera', const [
    (0, '#7E4319', 1),
    (.35, '#A9652F', 1),
    (1, '#C98545', 1),
  ]),
  'hielo': lineal('hielo', const [(0, '#FFFFFF', 1), (1, '#BFE4F0', 1)], x2: 1),
  'lozaLado': lineal(
    'lozaLado',
    const [(0, '#FFFFFF', 1), (.55, '#F4F8FA', 1), (1, '#B9CBD6', 1)],
    x2: 1,
    y2: .5,
  ),
  'piedra': lineal('piedra', const [
    (0, '#8A8790', 1),
    (1, '#47444B', 1),
  ], x2: .7),
};

// El chef nuevo: mismas caras, manos y volumen que los clientes.
import { lin, rad, g, sombra, carne } from './arte.mjs';
import { PIEL, l, cara, mano, cabeza, cuello, T } from './gente.mjs';

export const defsChef = [
  lin('cFilip', 0, 0, 0, 1, [0, '#FFFFFF'], [0.55, '#F1F4FA'], [1, '#C4CDDD']),
  lin('cManga', 0, 0, 1, 0, [0, '#FFFFFF'], [1, '#CDD5E3']),
  lin('cGorro', 0, 0, 0, 1, [0, '#FFFFFF'], [1, '#D8DFEB']),
  lin('cPant', 0, 0, 0, 1, [0, '#4A4660'], [1, '#262338']),
  lin('cMandRosa', 0, 0, 0, 1, [0, '#F0408F'], [1, '#A5125A']),
  lin('cMandTal', 0, 0, 0, 1, [0, '#2CC7BA'], [1, '#0D7F77']),
  lin('cMandNar', 0, 0, 0, 1, [0, '#FF9E3D'], [1, '#C85A08']),
  lin('cMandVer', 0, 0, 0, 1, [0, '#8AD04F'], [1, '#478F20']),
  lin('cMandRojo', 0, 0, 0, 1, [0, '#F2503A'], [1, '#A61E14']),
  lin('cAcero', 0, 0, 1, 0, [0, '#F7FBFC'], [0.5, '#C6D2D8'], [1, '#8696A0']),
].join('');
const MANDIL = { rosa: ['cMandRosa', '#6B0A39'], talavera: ['cMandTal', '#0A4F4A'], naranja: ['cMandNar', '#7A3304'], verde: ['cMandVer', '#2A5A10'], rojo: ['cMandRojo', '#5E0C06'] };
const L = '#6F7B93'; // contorno de lo blanco

const brazo = (d) => l(d, L, 17.4) + l(d, '#EEF2F8', 14) + l(d, '#FFFFFF', 5, ' opacity=".7" transform="translate(-2 -1)"');
const espatula = `<path d="M0 4V-22" stroke="#5A2A0C" stroke-width="5.500" stroke-linecap="round"/><path d="M0 3V-16" stroke="#C8763A" stroke-width="3" stroke-linecap="round"/><path d="M0 -20V-30" stroke="#5C6B75" stroke-width="3.600"/><path d="M-8 -30H8L10 -50Q0 -54 -10 -50z" fill="url(#cAcero)" stroke="#4B5C66" stroke-width="1.700" stroke-linejoin="round"/><path d="M-4 -34L-5 -46M0 -34V-47M4 -34L5 -46" stroke="#6E7F89" stroke-width="1.700" stroke-linecap="round"/>`;

const GORRO = {
  toque: () =>
    `<path d="M-17 -15C-30 -17 -31 -36 -17 -37C-14 -47 14 -47 17 -37C31 -36 30 -17 17 -15z" fill="url(#cGorro)" stroke="${L}" stroke-width="1.700" stroke-linejoin="round"/>` + l('M-8 -20C-10 -27 -9 -32 -8 -35M8 -20C10 -27 9 -32 8 -35M0 -20V-34', '#B9C3D4', 1.800) +
    `<path d="M-19 -18Q0 -24 19 -18V-9Q0 -15 -19 -9z" fill="#FFF" stroke="${L}" stroke-width="1.700" stroke-linejoin="round"/>` + l('M-20 -32C-18 -37 -14 -38 -10 -40', '#FFF', 2.600),
  panoleta: () =>
    `<path d="M19 -10L31 -19Q34 -13 30 -9Q35 -5 31 0L19 -6z" fill="url(#gRebozo)" stroke="#6B0A39" stroke-width="1.500" stroke-linejoin="round"/>` +
    `<path d="M-21.500 -5C-23 -22 -12 -28 0 -28S23 -22 21.500 -5Q0 -17 -21.500 -5z" fill="url(#gRebozo)" stroke="#6B0A39" stroke-width="1.700" stroke-linejoin="round"/>` +
    `<g fill="#FFF">${[[-12, -17], [0, -21], [12, -17], [-6, -24], [6, -24]].map(([x, y]) => `<circle cx="${x}" cy="${y}" r="1.900"/>`).join('')}</g>` + l('M-15 -20C-11 -24 -7 -25.500 -3 -26', '#FFB3DA', 2.200, ' opacity=".8"'),
  gorra: () =>
    `<path d="M-20.500 -7C-22 -24 -11 -28 0 -28S22 -24 20.500 -7Q0 -15 -20.500 -7z" fill="url(#gCapa)" stroke="#5E0C06" stroke-width="1.700" stroke-linejoin="round"/><path d="M10 -13C22 -14 34 -9 36 -4C26 -5 16 -6 8 -10z" fill="#C8301F" stroke="#5E0C06" stroke-width="1.700" stroke-linejoin="round"/><circle cy="-28" r="2.600" fill="#FFC229" stroke="#8A5A00" stroke-width="1"/>` + l('M-14 -20C-10 -24 -6 -25 -2 -25.500', '#FFB9A6', 2.200, ' opacity=".8"'),
  nada: () => '',
};
const PELO = {
  corto: (d) => `<path d="M-20 1C-23 -14 -16 -25 0 -25S23 -14 20 1C18 -7 16 -11 13 -14C6 -11 -6 -11 -13 -14C-16 -11 -18 -7 -20 1z" fill="url(#${d})" stroke="#170B06" stroke-width="1.500" stroke-linejoin="round"/>`,
  chongo: (d) => `<path d="M-20 2C-24 -14 -15 -25 0 -25S24 -14 20 2C17 -8 9 -13 0 -13S-17 -8 -20 2z" fill="url(#${d})" stroke="#120818" stroke-width="1.500" stroke-linejoin="round"/>`,
  rizado: (d) => [[-20, 2, 7], [-23, -7, 7], [-19, -16, 7.500], [-10, -23, 8], [1, -25, 8], [12, -22, 8], [20, -15, 7.500], [23, -6, 7], [20, 3, 7]].map(([x, y, r]) => `<circle cx="${x}" cy="${y}" r="${r}" fill="url(#${d})" stroke="#3B1A06" stroke-width="1.300"/>`).join(''),
};

/// Chef de pie; (0, 0) son sus pies. [pose]: saluda, festeja, brazos, triste.
export function chef({ piel = 'c', pelo = 'chongo', tono = 'gPelo2', gorro = 'panoleta', mandil = 'rosa', lentes = true, bigote = false, pose = 'saluda', emo } = {}) {
  const [mg, ml] = MANDIL[mandil];
  const cara0 = emo ?? { saluda: 'feliz', festeja: 'fiesta', brazos: 'feliz', triste: 'triste' }[pose];
  const giro = { saluda: -4, festeja: 4, brazos: 0, triste: 5 }[pose];
  let atras = '', frente = '';
  if (pose === 'saluda') {
    atras = brazo('M20 -70Q36 -66 38 -88') + mano(39, -99, piel, -10);
    frente = brazo('M-21 -69Q-38 -58 -33 -44') + g(-33, -40, 1, espatula, -16) + mano(-32, -40, piel, 20);
  } else if (pose === 'festeja') {
    atras = brazo('M-20 -70Q-40 -78 -37 -100') + g(-37, -112, 1, espatula, -10) + mano(-37, -111, piel, 10) + brazo('M20 -70Q40 -78 37 -100') + mano(37, -111, piel, -10);
  } else if (pose === 'brazos') {
    frente = brazo('M-21 -69Q-36 -52 -20 -42') + brazo('M21 -69Q36 -52 20 -42') + mano(-16, -41, piel, 40) + mano(16, -41, piel, -40);
  } else {
    frente = brazo('M-21 -69Q-34 -54 -31 -36') + mano(-31, -28, piel, 6) + brazo('M21 -69Q34 -54 31 -36') + mano(31, -28, piel, -6);
  }
  const chongo = pelo === 'chongo' && gorro !== 'toque' ? `<circle cy="-32" r="10.500" fill="url(#${tono})" stroke="#120818" stroke-width="1.600"/>` + l('M-5 -36Q0 -40 6 -36', '#9A7BA8', 2) : '';
  return (
    sombra(0, 1, 40, 7) +
    // piernas y zapatos
    `<path d="M-16 -34H-1.500V-7H-15zM16 -34H1.500V-7H15z" fill="url(#cPant)" stroke="#15131F" stroke-width="1.600" stroke-linejoin="round"/>` +
    `<path d="M-1 -1C-1 -8 -7 -9 -12 -9C-19 -8 -21 -3 -20 1H-1zM1 -1C1 -8 7 -9 12 -9C19 -8 21 -3 20 1H1z" fill="#2B1F2E" stroke="#120B14" stroke-width="1.500" stroke-linejoin="round"/>` + l('M-16 -5Q-13 -7 -9 -7M9 -7Q13 -7 16 -5', '#8D7A95', 1.700) +
    atras + cuello(7, -84, piel) +
    // filipina
    `<path d="M-25 -28C-29 -52 -27 -70 -16 -75L-7 -78Q0 -70 7 -78L16 -75C27 -70 29 -52 25 -28Q0 -22 -25 -28z" fill="url(#cFilip)" stroke="${L}" stroke-width="1.700" stroke-linejoin="round"/>` +
    `<path d="M-7 -79L-13 -70L-1 -68zM7 -79L13 -70L1 -68z" fill="#FFF" stroke="${L}" stroke-width="1.500" stroke-linejoin="round"/>` + l('M5 -67C7 -60 7 -54 6 -48', '#B3BDCE', 1.500) +
    [[-6, -62], [-6, -54], [10, -62], [10, -54]].map(([x, y]) => `<circle cx="${x}" cy="${y}" r="2" fill="#3A4258"/><circle cx="${x - 0.6}" cy="${y - 0.7}" r=".7" fill="#C9D2E4"/>`).join('') +
    // mandil
    `<path d="M-27.500 -47Q0 -41 27.500 -47L25 -13Q0 -6 -25 -13z" fill="url(#${mg})" stroke="${ml}" stroke-width="1.700" stroke-linejoin="round"/>` +
    `<path d="M-28 -49Q0 -43 28 -49V-43Q0 -37 -28 -43z" fill="${ml}" opacity=".55"/>` +
    `<path d="M-12 -32Q0 -29 12 -32V-20Q0 -17 -12 -20z" fill="#FFF" opacity=".22"/>` + l('M-12 -32Q0 -29 12 -32V-20Q0 -17 -12 -20V-32', ml, 1.300, ' opacity=".7"') +
    `<path d="M4 -31L15 -32L16 -17L5 -16z" fill="#FFF8E8" stroke="#B9A98B" stroke-width="1.200" stroke-linejoin="round"/>` + l('M6 -20L15.500 -21', '#E8412C', 1.600) +
    l('M-20 -40C-21 -30 -20 -22 -19 -17', '#FFF', 2, ' opacity=".4"') +
    frente +
    // cabeza
    g(0, -98, 1, chongo + (pelo === 'rizado' ? PELO.rizado(tono) : '') + cabeza(19.5, 21, piel, 1.05) + g(0, 0.5, 1, cara(cara0, { ex: 8.2, k: 1.02, piel, ceja: tono === 'gPelo3' ? '#D9D3DE' : '#1D0F18', boca: 10.5 })) +
      (bigote ? `<path d="M0 8.500C-4 5.500 -11 6 -14 11C-9 12.500 -4 12 0 10C4 12 9 12.500 14 11C11 6 4 5.500 0 8.500z" fill="url(#${tono})" stroke="#120818" stroke-width="1"/>` : '') +
      (pelo !== 'rizado' ? PELO[pelo](tono) : '') +
      (lentes ? `<g fill="#EAF7FF" fill-opacity=".1" stroke="#2A1840" stroke-width="2.200"><circle cx="-8.500" cy="0.500" r="8"/><circle cx="8.500" cy="0.500" r="8"/></g><path d="M-1 -0.500Q0 -2 1 -0.500M-16.500 0L-19 -1M16.500 0L19 -1" stroke="#2A1840" stroke-width="2" fill="none"/>` + l('M-12 -4L-10 -6M5 -4L7 -6', '#FFF', 1.700) : '') +
      GORRO[gorro](), giro)
  );
}
/// Solo la cara, para el avatar (centro en 0, 0).
export function retrato(o = {}) {
  const c = chef({ ...o, pose: 'brazos' });
  return g(0, 98, 1, c);
}

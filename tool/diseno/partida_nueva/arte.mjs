// Arte nuevo de la partida. Solo usa lo que flutter_svg también pinta
// (degradados, opacidad, recortes): nada de filtros ni desenfoques.
const f = (v) => Number(v.toFixed(1));

export const lin = (id, x1, y1, x2, y2, ...s) =>
  `<linearGradient id="${id}" x1="${x1}" y1="${y1}" x2="${x2}" y2="${y2}">${paradas(s)}</linearGradient>`;
export const rad = (id, cx, cy, r, ...s) =>
  `<radialGradient id="${id}" cx="${cx}" cy="${cy}" r="${r}">${paradas(s)}</radialGradient>`;
const paradas = (s) =>
  s
    .map(([o, c, a]) => `<stop offset="${o}" stop-color="${c}"${a === undefined ? '' : ` stop-opacity="${a}"`}/>`)
    .join('');

// Contornos con color: cada cosa lleva el tono oscuro de su propio color.
const LP = '#6B2C0E'; // pan
const LC = '#3A150A'; // carne

export const defsComida = [
  rad('gPan', 0.36, 0.22, 0.85, [0, '#FFE0A0'], [0.35, '#F8B552'], [0.75, '#E58B2B'], [1, '#C46A1B']),
  lin('gPanB', 0, 0, 0, 1, [0, '#F2A846'], [1, '#C8701F']),
  rad('gMiga', 0.45, 0.35, 0.7, [0, '#FFF1CF'], [0.7, '#FBD997'], [1, '#EDB763']),
  lin('gCarneL', 0, 0, 0, 1, [0, '#7E3A1B'], [1, '#4A1D0D']),
  rad('gCarneT', 0.4, 0.3, 0.8, [0, '#B9683A'], [0.55, '#8F4825'], [1, '#6C3118']),
  lin('gCrudaL', 0, 0, 0, 1, [0, '#D66A6A'], [1, '#A84450']),
  rad('gCrudaT', 0.4, 0.3, 0.8, [0, '#FFB7AE'], [0.6, '#F0908C'], [1, '#D96F72']),
  lin('gMediaL', 0, 0, 0, 1, [0, '#B05A3E'], [1, '#7C3524']),
  rad('gMediaT', 0.4, 0.3, 0.8, [0, '#E09A74'], [0.6, '#C4764F'], [1, '#A45A3B']),
  lin('gQuemL', 0, 0, 0, 1, [0, '#33211B'], [1, '#17100D']),
  rad('gQuemT', 0.4, 0.3, 0.8, [0, '#5A4238'], [0.6, '#36261F'], [1, '#241814']),
  lin('gLech', 0, 0, 0, 1, [0, '#A6E26A'], [1, '#5FB733']),
  lin('gJit', 0, 0, 0, 1, [0, '#FF7A5C'], [1, '#DE3524']),
  lin('gAgu', 0, 0, 1, 1, [0, '#F3F5A9'], [0.6, '#CBE36F'], [1, '#8FC043']),
  lin('gQueso', 0, 0, 0, 1, [0, '#FFE070'], [1, '#FFB21C']),
  lin('gMost', 0, 0, 0, 1, [0, '#FFE155'], [1, '#F2AE00']),
  rad('gSombra', 0.5, 0.5, 0.5, [0, '#1A0A05', 0.55], [0.6, '#1A0A05', 0.28], [1, '#1A0A05', 0]),
  rad('gOro', 0.5, 0.5, 0.5, [0, '#FFF6C2', 0.95], [0.45, '#FFD53D', 0.6], [1, '#FFB400', 0]),
  rad('gVerde', 0.5, 0.5, 0.5, [0, '#D9FF9E', 0.9], [0.5, '#8EE04A', 0.5], [1, '#6CBF3A', 0]),
  rad('gPlato', 0.4, 0.25, 0.9, [0, '#FFFFFF'], [0.6, '#FBF6EA'], [1, '#DCCFB6']),
  lin('gVidrio', 0, 0, 1, 0, [0, '#FFFFFF', 0.55], [0.2, '#FFFFFF', 0.12], [0.8, '#FFFFFF', 0.1], [1, '#FFFFFF', 0.4]),
  lin('gHorch', 0, 0, 0, 1, [0, '#FFF7E4'], [1, '#E7D2A8']),
  lin('gJam', 0, 0, 0, 1, [0, '#E0407A'], [1, '#8C1147']),
  lin('gPapa', 0, 0, 1, 0, [0, '#FFE58A'], [0.6, '#FFC83A'], [1, '#EFA31C']),
].join('');

export const sombra = (x, y, rx, ry, o = 1) =>
  `<ellipse cx="${x}" cy="${y}" rx="${rx}" ry="${ry}" fill="url(#gSombra)" opacity="${o}"/>`;
export const g = (x, y, s, c, r = 0) =>
  `<g transform="translate(${f(x)} ${f(y)})${r ? ` rotate(${r})` : ''}${s === 1 ? '' : ` scale(${s})`}">${c}</g>`;

// ---------------------------------------------------------------- comida

const disco = (rx, ry, alto, lado, tapa, linea, w = 1.8) =>
  `<path d="M${-rx} 0v${alto}C${-rx} ${f(alto + ry * 0.72)} ${f(-rx * 0.55)} ${f(alto + ry)} 0 ${f(alto + ry)}S${rx} ${f(alto + ry * 0.72)} ${rx} ${alto}V0z" fill="${lado}" stroke="${linea}" stroke-width="${w}" stroke-linejoin="round"/>` +
  `<ellipse rx="${rx}" ry="${ry}" fill="${tapa}" stroke="${linea}" stroke-width="${f(w * 0.7)}"/>`;

export function carne(estado = 'lista', rx = 33) {
  const [l, t, c, br] = {
    cruda: ['gCrudaL', 'gCrudaT', '#8E2F3C', 0.7],
    media: ['gMediaL', 'gMediaT', '#5C2415', 0.6],
    lista: ['gCarneL', 'gCarneT', LC, 0.65],
    quemada: ['gQuemL', 'gQuemT', '#0E0806', 0.25],
  }[estado];
  const ry = rx * 0.33;
  const marcas = estado === 'cruda'
    ? `<g fill="#FFE3DC" opacity=".75"><ellipse cx="-12" cy="-2" rx="4" ry="1.3"/><ellipse cx="6" cy="3" rx="5" ry="1.4"/><ellipse cx="15" cy="-3" rx="3.4" ry="1.1"/></g>`
    : `<g stroke="${estado === 'media' ? '#8A4630' : '#3D170B'}" stroke-width="2.6" stroke-linecap="round" opacity="${estado === 'media' ? 0.45 : 0.6}"><path d="M-20 3L-6 -6M-7 6.500L9 -6.500M8 6L20 -3.500"/></g>`;
  return (
    disco(rx, f(ry), 8, `url(#${l})`, `url(#${t})`, c) +
    `<g transform="scale(${f(rx / 33)})">${marcas}</g>` +
    `<path d="M${f(-rx * 0.72)} ${f(-ry * 0.35)}C${f(-rx * 0.5)} ${f(-ry * 0.8)} ${f(-rx * 0.1)} ${f(-ry * 0.9)} ${f(rx * 0.2)} ${f(-ry * 0.82)}" stroke="#FFF" stroke-width="2" fill="none" stroke-linecap="round" opacity="${br}"/>`
  );
}

const panAbajo = () =>
  disco(32, 10, 7, 'url(#gPanB)', 'url(#gMiga)', LP) +
  `<path d="M-29 8C-24 14 -10 16 4 15.500" stroke="#FFD08A" stroke-width="2" fill="none" stroke-linecap="round" opacity=".7"/>`;

const panArriba = () => {
  const s = [[-17, -12, -25], [-6, -20, -10], [7, -21, 8], [18, -13, 24], [-9, -9, -8], [5, -11, 6], [14, -5, 18], [-22, -4, -30], [-2, -3, 0]];
  return (
    `<path d="M-35 0C-36 -20 -21 -31 0 -31S36 -20 35 0C35 6 20 10 0 10S-35 6 -35 0z" fill="url(#gPan)" stroke="${LP}" stroke-width="1.9" stroke-linejoin="round"/>` +
    `<path d="M-33.500 1C-30 6 -17 8.500 0 8.500S30 6 33.500 1C32 -3 28 -1 0 1.500S-32 -3 -33.500 1z" fill="#A8500F" opacity=".28"/>` +
    `<path d="M-25 -12C-20 -21 -10 -25.500 0 -26" stroke="#FFF" stroke-width="4.600" fill="none" stroke-linecap="round" opacity=".6"/>` +
    s.map(([x, y, r]) => `<g transform="translate(${x} ${y}) rotate(${r})"><ellipse cx=".5" cy=".9" rx="2.900" ry="1.700" fill="#A8500F" opacity=".45"/><ellipse rx="2.800" ry="1.600" fill="#FFF6DC"/></g>`).join('')
  );
};

const holan = (rx, ry, n, a, dy = 0) => {
  let d = '';
  for (let k = 0; k <= 72; k++) {
    const t = (k / 72) * Math.PI * 2;
    const m = 1 + a * Math.sin(n * t);
    d += `${k ? 'L' : 'M'}${f(rx * m * Math.cos(t))} ${f(dy + ry * (1 + a * 2.4 * Math.sin(n * t + 0.8)) * Math.sin(t))}`;
  }
  return d + 'z';
};
const lechuga = () =>
  `<path d="${holan(38, 12, 13, 0.045, 4.5)}" fill="#3F9023" stroke="#24590F" stroke-width="1.600" stroke-linejoin="round"/>` +
  `<path d="${holan(37.5, 11.5, 13, 0.045)}" fill="url(#gLech)" stroke="#3B8420" stroke-width="1"/>` +
  `<path d="M-30 4C-20 9 -8 10 0 9.500S24 8 31 3" stroke="#E3FFB4" stroke-width="1.600" fill="none" stroke-linecap="round" opacity=".8"/>`;

const rodaja = (x, y) =>
  g(x, y, 1,
    `<ellipse cy="3.200" rx="19" ry="7.500" fill="#A81C14" stroke="#7A100B" stroke-width="1.400"/><ellipse rx="19" ry="7.200" fill="url(#gJit)" stroke="#9E1A12" stroke-width="1"/>` +
    `<ellipse rx="14.500" ry="5" fill="#FF9A7C" opacity=".8"/><g fill="#D8301F" opacity=".75"><ellipse cx="-6" rx="4.500" ry="2.400"/><ellipse cx="5" cy="-1.200" rx="4.500" ry="2.200"/><ellipse cx="1" cy="2.400" rx="4" ry="1.500"/></g>` +
    `<path d="M-13 -3.500C-8 -6 -2 -6.300 3 -6" stroke="#FFF" stroke-width="1.500" fill="none" stroke-linecap="round" opacity=".7"/>`);
const jitomate = () => rodaja(-13, -1) + rodaja(14, -1) + rodaja(0, 3);

const aguacate = () =>
  [-21, -8, 5, 18].map((x, k) =>
    g(x, k % 2 ? 1.5 : 0.5, 1,
      `<path d="M-10 4C-12 -5 -2 -9 8 -6C14 -3 13 5 5 8C-1 10 -8 9 -10 4z" fill="url(#gAgu)" stroke="#3E6B1C" stroke-width="1.700" stroke-linejoin="round"/>` +
      `<path d="M-9 5.500C-5 9.500 3 9.500 9 5" stroke="#2F5516" stroke-width="2.400" fill="none" stroke-linecap="round"/>` +
      `<path d="M-5 -2C-2 -5 3 -5.500 7 -4" stroke="#FFF" stroke-width="1.500" fill="none" stroke-linecap="round" opacity=".7"/>`)).join('');

const queso = () =>
  `<path d="M-38 0Q-19 -8 2 -11Q22 -8 39 0L36 8Q32 13 29 6L10 11Q5 22 -1 12L-26 6Q-31 13 -36 7z" fill="url(#gQueso)" stroke="#B56E00" stroke-width="1.700" stroke-linejoin="round"/>` +
  `<path d="M-33 1Q-18 6 0 9" stroke="#FFF3B8" stroke-width="2" fill="none" stroke-linecap="round" opacity=".9"/>`;

const mostaza = () =>
  `<path d="M-26 0q5 -6 9 0t9 0 9 0 9 0 9 0 7 -1" stroke="#9A6200" stroke-width="6.600" fill="none" stroke-linecap="round" stroke-linejoin="round"/>` +
  `<path d="M-26 0q5 -6 9 0t9 0 9 0 9 0 9 0 7 -1" stroke="url(#gMost)" stroke-width="4.600" fill="none" stroke-linecap="round" stroke-linejoin="round"/>` +
  `<path d="M-32 3Q-16 12 0 12.500T32 3M-19 9V15M3 12V19M20 9.500V14" stroke="#9A6200" stroke-width="5.400" fill="none" stroke-linecap="round"/><path d="M-32 3Q-16 12 0 12.500T32 3M-19 9V15M3 12V19M20 9.500V14" stroke="url(#gMost)" stroke-width="3.600" fill="none" stroke-linecap="round"/>` +
  `<path d="M-25 -1.600q5 -5 8 0" stroke="#FFF9D2" stroke-width="1.300" fill="none" stroke-linecap="round"/>`;

const CAPA = {
  carne: [10, () => carne('lista', 33)],
  queso: [3, queso],
  lechuga: [6, lechuga],
  jitomate: [6, jitomate],
  aguacate: [6, aguacate],
  mostaza: [2.5, mostaza],
};

/// Hamburguesa en vista 3/4: se ve la tapa de lo último que se puso.
export function hamburguesa(capas, { cerrada = true } = {}) {
  let y = 0;
  let s = panAbajo();
  for (const c of capas) {
    const [h, dibujo] = CAPA[c];
    y -= h;
    s += g(0, y, 1, dibujo());
  }
  if (cerrada) s += g(0, y - 5, 1, panArriba());
  return s;
}
export const altoPila = (capas) => capas.reduce((a, c) => a + CAPA[c][0], 0);

export const papas = (cruda = false) => {
  const t = [[-17, -9, -16], [-9, -15, -7], [0, -18, 2], [9, -14, 9], [17, -8, 18], [-13, -3, -26], [-4, -7, -4], [6, -6, 12], [13, -1, 24]];
  return t.map(([x, y, r]) => g(x, y, 1, `<rect x="-3.200" y="-13" width="6.400" height="26" rx="1.800" fill="url(#gPapa)" stroke="#A86408" stroke-width="1.300"/><path d="M-1.300 -10v18" stroke="#FFF6CF" stroke-width="1.300" stroke-linecap="round" opacity=".8"/>`, r)).join('');
};
export const papasEnVaso = () =>
  `<g transform="translate(0 -6)">${papas()}</g>` +
  `<path d="M-20 -3Q0 7 20 -3L16 24Q0 28 -16 24z" fill="#F0452E" stroke="#8C1A0E" stroke-width="1.800" stroke-linejoin="round"/>` +
  `<path d="M-9 2.500L-7 25.500M9 2.500L7 25.500" stroke="#FFF3D6" stroke-width="4" opacity=".9"/><path d="M-17 1L-14 21" stroke="#FFF" stroke-width="2" opacity=".45" stroke-linecap="round"/>`;

export const vaso = (liq = 'gJam', lleno = 1, tapa = '#E8412C') => {
  const y = 26 - 40 * lleno;
  const w = (yy) => 13.5 + ((26 - yy) / 40) * 4.5;
  return (
    `<path d="M-18 -14H18L13.500 26Q0 29 -13.500 26z" fill="#EAF7FA" opacity=".55"/>` +
    (lleno > 0 ? `<path d="M${f(-w(y) + 0.6)} ${f(y)}Q0 ${f(y + 3)} ${f(w(y) - 0.6)} ${f(y)}L13 25.500Q0 28 -13 25.500z" fill="url(#${liq})"/>` : '') +
    (lleno > 0.8 ? `<g fill="#FFF" opacity=".5"><rect x="-10" y="-7" width="8" height="7.500" rx="1.800" transform="rotate(-12 -6 -3)"/><rect x="2" y="-4" width="8" height="7.500" rx="1.800" transform="rotate(14 6 0)"/></g>` : '') +
    `<path d="M-18 -14H18L13.500 26Q0 29 -13.500 26z" fill="none" stroke="#4A2130" stroke-width="1.700" stroke-linejoin="round"/>` +
    `<path d="M-13 -9L-10 20" stroke="#FFF" stroke-width="3" stroke-linecap="round" opacity=".75"/>` +
    `<path d="M4 -17L11 -33" stroke="#7A3A00" stroke-width="5.400" stroke-linecap="round"/><path d="M4 -17L11 -33" stroke="#FFC229" stroke-width="3.200" stroke-linecap="round"/>` +
    `<rect x="-20.500" y="-19" width="41" height="6.500" rx="3" fill="${tapa}" stroke="#4A1420" stroke-width="1.600"/><path d="M-16 -16.800h15" stroke="#FFF" stroke-width="1.600" stroke-linecap="round" opacity=".7"/>`
  );
};

export const botella = (color = 'gMost', tapa = '#E8412C') =>
  `<path d="M-6 -24L-3 -36H3L6 -24z" fill="${tapa}" stroke="#7A1A0E" stroke-width="1.700" stroke-linejoin="round"/>` +
  `<rect x="-15" y="-25" width="30" height="52" rx="8" fill="url(#${color})" stroke="#8A5A00" stroke-width="1.900"/>` +
  `<rect x="-15" y="-6" width="30" height="16" fill="#FFF6DC" stroke="#8A5A00" stroke-width="1.400"/><circle cy="2" r="4.500" fill="#F2AE00"/>` +
  `<path d="M-9.500 -19V20" stroke="#FFF" stroke-width="3" stroke-linecap="round" opacity=".65"/>`;

export const hojaLechuga = () =>
  g(0, 2, 1, `<path d="M-28 8C-32 -2 -24 -8 -20 -8C-18 -17 -8 -18 -4 -15C2 -21 14 -18 15 -11C24 -12 30 -4 27 3C30 10 20 15 14 12C8 17 -4 16 -8 12C-16 16 -26 14 -28 8z" fill="url(#gLech)" stroke="#2C6A14" stroke-width="1.900" stroke-linejoin="round"/><path d="M-20 5C-10 0 8 -2 21 0M-6 1L-9 -8M3 -1L6 -10M1 0L4 8M-9 3L-10 9" stroke="#EDFFC9" stroke-width="1.900" fill="none" stroke-linecap="round" opacity=".85"/><path d="M-22 -4C-19 -10 -12 -13 -7 -12" stroke="#FFF" stroke-width="2.400" fill="none" stroke-linecap="round" opacity=".6"/>`);
export const mitadAguacate = () =>
  `<path d="M0 -24C9 -24 11 -12 15 -3C20 9 13 22 0 22S-20 9 -15 -3C-11 -12 -9 -24 0 -24z" fill="#35631B" stroke="#1E3D0D" stroke-width="1.900"/>` +
  `<path d="M0 -20C6.500 -20 8.500 -10 11.500 -2C15.500 8 10 18 0 18S-15.500 8 -11.500 -2C-8.500 -10 -6.500 -20 0 -20z" fill="url(#gAgu)"/>` +
  `<circle cy="6" r="7.800" fill="#8A4A1E" stroke="#54280C" stroke-width="1.500"/><circle cx="-2.500" cy="3.500" r="2.400" fill="#E3A873" opacity=".9"/><path d="M-7.500 -8C-6 -13 -4 -16 -1 -17" stroke="#FFF" stroke-width="2.200" fill="none" stroke-linecap="round" opacity=".7"/>`;

/// Plato con sombra. [aro]: null, 'listo' o 'elegido'.
export function plato(aro = null) {
  const color = { listo: '#6CBF3A', elegido: '#FFC229' }[aro];
  return (
    sombra(0, 13, 54, 13, 0.9) +
    (color ? `<ellipse cy="5" rx="56" ry="19" fill="url(#${aro === 'listo' ? 'gVerde' : 'gOro'})"/>` : '') +
    `<ellipse cy="6" rx="45" ry="14.500" fill="#B9A98B"/><ellipse cy="3" rx="45" ry="14.500" fill="url(#gPlato)" stroke="${color ?? '#8C7A5C'}" stroke-width="${color ? 3 : 1.4}"/>` +
    `<ellipse cy="3" rx="39.500" ry="12" fill="none" stroke="#2D8FB5" stroke-width="1.800" stroke-dasharray="3.200 3.800" opacity=".75"/>` +
    `<ellipse cy="4" rx="30" ry="8.500" fill="#EFE6D3" opacity=".9"/><path d="M-37 -1C-28 -7 -14 -9.500 -2 -9.800" stroke="#FFF" stroke-width="2" fill="none" stroke-linecap="round"/>`
  );
}

export const palomita = (r = 11) =>
  `<circle r="${r}" fill="#5DB52E" stroke="#FFF" stroke-width="2.400"/><path d="M${f(-r * 0.45)} ${f(r * 0.02)}L${f(-r * 0.1)} ${f(r * 0.38)}L${f(r * 0.48)} ${f(-r * 0.34)}" fill="none" stroke="#FFF" stroke-width="${f(r * 0.28)}" stroke-linecap="round" stroke-linejoin="round"/>`;

export const moneda = (r = 10) =>
  `<circle cy="${f(r * 0.14)}" r="${r}" fill="#B97400"/><circle r="${r}" fill="#FFC229" stroke="#C07C00" stroke-width="${f(r * 0.12)}"/><circle r="${f(r * 0.72)}" fill="#FFD967"/>` +
  `<text y="${f(r * 0.42)}" text-anchor="middle" font-family="'Lilita One',sans-serif" font-size="${f(r * 1.2)}" fill="#B26E00">$</text><path d="M${f(-r * 0.6)} ${f(-r * 0.35)}A${f(r * 0.72)} ${f(r * 0.72)} 0 0 1 ${f(-r * 0.05)} ${f(-r * 0.72)}" stroke="#FFF" stroke-width="${f(r * 0.16)}" fill="none" stroke-linecap="round"/>`;

export const destello = (r, c = '#FFF') =>
  `<path d="M0 ${-r}Q${f(r * 0.12)} ${f(-r * 0.12)} ${r} 0Q${f(r * 0.12)} ${f(r * 0.12)} 0 ${r}Q${f(-r * 0.12)} ${f(r * 0.12)} ${-r} 0Q${f(-r * 0.12)} ${f(-r * 0.12)} 0 ${-r}z" fill="${c}"/>`;

/// Aro de cocción alrededor de la carne: verde mientras se dora y dorado en
/// el instante justo. [p] = 0 a 1.
export function aro(p, tono = 'verde', rx = 34, ry = 15) {
  const per = Math.PI * (3 * (rx + ry) - Math.sqrt((3 * rx + ry) * (rx + 3 * ry)));
  const c = { verde: '#8EE04A', oro: '#FFD53D', naranja: '#FF7A1F' }[tono];
  const d = `M0 ${-ry}A${rx} ${ry} 0 1 1 -0.010 ${-ry}`;
  return (
    `<path d="${d}" fill="none" stroke="#1A0A05" stroke-width="6.500" opacity=".5"/>` +
    `<path d="${d}" fill="none" stroke="${c}" stroke-width="4.200" stroke-linecap="round" stroke-dasharray="${f(per * p)} ${f(per)}"/>`
  );
}

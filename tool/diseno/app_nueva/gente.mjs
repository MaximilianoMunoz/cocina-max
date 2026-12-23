import { lin, rad, g, hamburguesa, destello } from './arte.mjs';

export const PIEL = {
  a: ['#FFD9B0', '#F2B27E', '#C97F4C', '#8A4A22'],
  b: ['#E9B07C', '#CB8650', '#96582C', '#5F3114'],
  c: ['#C68A5B', '#9C6038', '#6B3B1D', '#41200C'],
  d: ['#F6C79A', '#DE9C68', '#A9683A', '#6F3C18'],
};
export const defsGente = [
  ...Object.entries(PIEL).map(([k, [l, m, d]]) => rad(`gPiel${k}`, 0.4, 0.32, 0.8, [0, l], [0.6, m], [1, d])),
  lin('gCamisa', 0, 0, 0, 1, [0, '#F4FAFF'], [1, '#A9C4E4']),
  lin('gCorbata', 0, 0, 0, 1, [0, '#F2503A'], [1, '#A61E14']),
  lin('gPelo1', 0, 0, 0, 1, [0, '#5A3A28'], [1, '#22120B']),
  lin('gPelo2', 0, 0, 0, 1, [0, '#4A3550'], [1, '#170C1E']),
  lin('gPelo3', 0, 0, 0, 1, [0, '#F5F2F5'], [1, '#B3A8B8']),
  lin('gPelo4', 0, 0, 0, 1, [0, '#A8602A'], [1, '#5B2C10']),
  rad('gMascara', 0.4, 0.25, 0.9, [0, '#A35BD6'], [0.6, '#6E2BA0'], [1, '#421263']),
  lin('gCapa', 0, 0, 0, 1, [0, '#F2503A'], [1, '#94180F']),
  lin('gVestido', 0, 0, 0, 1, [0, '#FFDE6B'], [1, '#EFA21A']),
  lin('gDiva', 0, 0, 0, 1, [0, '#8F4FC4'], [1, '#48206F']),
  rad('gBoa', 0.4, 0.3, 0.8, [0, '#FFB3DA'], [0.7, '#F0579F'], [1, '#B9256F']),
  lin('gLentes', 0, 0, 1, 1, [0, '#7B5BB0'], [0.45, '#2A1840'], [1, '#120820']),
  lin('gRebozo', 0, 0, 0, 1, [0, '#F0408F'], [1, '#A5125A']),
  lin('gBlusa', 0, 0, 0, 1, [0, '#FFF9EA'], [1, '#DCCBA8']),
  lin('gPaja', 0, 0, 0, 1, [0, '#FFE9A8'], [1, '#DDAE56']),
  lin('gHawai', 0, 0, 0, 1, [0, '#2CC0C0'], [1, '#0E7F8C']),
  lin('gGorro', 0, 0, 0, 1, [0, '#A6E26A'], [1, '#5FA833']),
  lin('gSudadera', 0, 0, 0, 1, [0, '#4CC78F'], [1, '#16785A']),
  '<clipPath id="cMordida"><path clip-rule="evenodd" d="M-60 -60H60V40H-60zM0 -36m0 0a9 9 0 1 0 0.010 0M-13 -32a8 8 0 1 0 0.010 0M12 -32a8 8 0 1 0 0.010 0z"/></clipPath>',
].join('');

export const T = '#2B120A';
export const l = (d, c = T, w = 1.8, extra = '') =>
  `<path d="${d}" fill="none" stroke="${c}" stroke-width="${w}" stroke-linecap="round" stroke-linejoin="round"${extra}/>`;

/// Cara completa centrada entre los ojos. [emo]: feliz, espera, enojo,
/// muerde, fiesta. [ex] separación de los ojos, [k] tamaño de los ojos.
export function cara(emo, { ex = 8, k = 1, ceja = '#3A2015', piel = 'a', boca = 12, labios = null, sinOjos = false } = {}) {
  const [, , dp, lp] = PIEL[piel];
  const ojo = (s) => {
    const x = ex * s;
    if (emo === 'muerde' || emo === 'fiesta') {
      return l(`M${x - 5.4 * k} ${1.8 * k}Q${x} ${-6 * k} ${x + 5.4 * k} ${1.8 * k}`, T, 2.6);
    }
    const ry = { feliz: 6.8, espera: 6.2, enojo: 5, triste: 6.6 }[emo] * k;
    const dx = { feliz: 1.3, espera: 1.7, enojo: -0.6 * s, triste: -0.8 }[emo];
    const dy = { feliz: 0, espera: 0.8, enojo: 0.6, triste: 1.6 }[emo];
    const r = (emo === 'enojo' ? 2.5 : 3.5) * k;
    let o = `<ellipse cx="${x}" rx="${5.5 * k}" ry="${ry}" fill="#FFF"/><circle cx="${x + dx}" cy="${dy}" r="${r}" fill="${T}"/><circle cx="${x + dx + 1.1 * k}" cy="${dy - 1.4 * k}" r="${1.25 * k}" fill="#FFF"/>`;
    if (emo === 'espera') o += `<path d="M${x - 5.8 * k} ${-0.4 * k}A${5.8 * k} ${6.6 * k} 0 0 1 ${x + 5.8 * k} ${-0.4 * k}z" fill="${PIEL[piel][1]}"/>` + l(`M${x - 5.6 * k} ${-0.4 * k}H${x + 5.6 * k}`, T, 1.8);
    else if (emo === 'enojo') o += l(`M${x - 5.6 * k} ${-ry * 0.45}Q${x} ${-ry * 1.35} ${x + 5.6 * k} ${-ry * 0.45}`, T, 1.8);
    else o += l(`M${x - 5.5 * k} ${-1.4 * k}A${5.5 * k} ${ry} 0 0 1 ${x + 5.5 * k} ${-1.4 * k}`, T, 1.5);
    return o;
  };
  const cejas = {
    feliz: [[-6, -11.5, -1, -16.5, 6, -14.5], [-6, -14.5, 1, -16.5, 6, -11.5]],
    espera: [[-6, -10, 0, -11, 6, -10], [-6, -12.5, 0, -16, 6, -13.5]],
    triste: [[-6, -9.5, 0, -13, 6, -16], [-6, -16, 0, -13, 6, -9.5]],
    enojo: [[-6.500, -12, 0, -8.500, 6.500, -5.500], [-6.500, -5.500, 0, -8.500, 6.500, -12]],
    muerde: [[-6, -9, -1, -14, 6, -12.5], [-6, -12.5, 1, -14, 6, -9]],
    fiesta: [[-6, -10, -1, -15.5, 6, -14], [-6, -14, 1, -15.5, 6, -10]],
  }[emo];
  const ceja1 = (s, [a, b, c, d, e, h]) => l(`M${ex * s + a * k} ${b * k}Q${ex * s + c * k} ${d * k} ${ex * s + e * k} ${h * k}`, ceja, 2.7);
  const by = boca;
  const lengua = `<path d="M-3.800 ${by + 6.600}Q0 ${by + 3.800} 3.800 ${by + 6.600}Q0 ${by + 8.900} -3.800 ${by + 6.600}z" fill="#FF7D7D"/>`;
  const bocas = {
    feliz: `<path d="M-7.500 ${by - 0.500}Q0 ${by + 2.500} 7.500 ${by - 0.500}C7 ${by + 6} 4 ${by + 8.500} 0 ${by + 8.500}S-7 ${by + 6} -7.500 ${by - 0.500}z" fill="#6E1420" stroke="${labios ?? T}" stroke-width="1.700" stroke-linejoin="round"/>${lengua}<path d="M-6 ${by + 0.700}Q0 ${by + 3} 6 ${by + 0.700}L5.400 ${by + 2.600}Q0 ${by + 4.500} -5.400 ${by + 2.600}z" fill="#FFF"/>`,
    espera: l(`M-5.500 ${by + 3}Q-1 ${by - 0.500} 6.500 ${by + 1.800}`, labios ?? T, 2.300),
    triste: l(`M-5.500 ${by + 5}Q0 ${by - 0.5} 5.500 ${by + 5}`, labios ?? T, 2.300),
    enojo: `<path d="M-8 ${by + 6}Q-8.500 ${by} 0 ${by - 0.500}T8 ${by + 6}Q0 ${by + 3.500} -8 ${by + 6}z" fill="#FFF" stroke="${labios ?? T}" stroke-width="1.900" stroke-linejoin="round"/>` + l(`M-3.500 ${by + 0.200}V${by + 4.400}M0 ${by - 0.300}V${by + 4}M3.500 ${by + 0.200}V${by + 4.400}`, T, 1),
    muerde: `<g fill="${PIEL[piel][0]}" stroke="${PIEL[piel][2]}" stroke-width="1"><circle cx="${-ex - 2}" cy="${by + 0.5}" r="6"/><circle cx="${ex + 2}" cy="${by + 0.5}" r="6"/></g>` + l(`M-6 ${by + 1}Q0 ${by + 6} 6 ${by + 1}`, labios ?? T, 2.200),
    fiesta: `<path d="M-10 ${by - 2}Q0 ${by + 1.500} 10 ${by - 2}Q9 ${by + 12} 0 ${by + 12}T-10 ${by - 2}z" fill="#6E1420" stroke="${labios ?? T}" stroke-width="1.700" stroke-linejoin="round"/><path d="M-5.500 ${by + 8.500}Q0 ${by + 4} 5.500 ${by + 8.500}Q0 ${by + 12.500} -5.500 ${by + 8.500}z" fill="#FF7D7D"/><path d="M-8 ${by - 0.600}Q0 ${by + 2.300} 8 ${by - 0.600}L7.300 ${by + 2}Q0 ${by + 4.400} -7.300 ${by + 2}z" fill="#FFF"/>`,
  }[emo];
  const rubor = emo === 'enojo' ? '#E8412C' : '#FF6B5E';
  return (
    `<g fill="${rubor}" opacity="${emo === 'enojo' ? 0.42 : 0.32}"><ellipse cx="${-ex - 4.500}" cy="${by - 3.500}" rx="${emo === 'muerde' ? 6 : 4.800}" ry="3.300"/><ellipse cx="${ex + 4.500}" cy="${by - 3.500}" rx="${emo === 'muerde' ? 6 : 4.800}" ry="3.300"/></g>` +
    (sinOjos ? '' : ojo(-1) + ojo(1)) +
    ceja1(-1, cejas[0]) + ceja1(1, cejas[1]) +
    l(`M-1.800 ${by - 4.600}Q0 ${by - 2.600} 2.200 ${by - 4.600}`, lp, 1.900) +
    bocas
  );
}

export const mano = (x, y, piel, r = 0) =>
  g(x, y, 1, `<path d="M-8 2C-9 -5 -4 -7.500 1 -7.500S9 -4 8.500 2C8 6 -7 6 -8 2z" fill="url(#gPiel${piel})" stroke="${PIEL[piel][3]}" stroke-width="1.500"/>` + l('M-2.500 -1V4M2.500 -1V4', PIEL[piel][2], 1.300), r);

export const cabeza = (rx, ry, piel, menton = 1) =>
  `<ellipse cx="${-rx}" cy="2" rx="4.500" ry="6" fill="url(#gPiel${piel})" stroke="${PIEL[piel][3]}" stroke-width="1.500"/><ellipse cx="${rx}" cy="2" rx="4.500" ry="6" fill="url(#gPiel${piel})" stroke="${PIEL[piel][3]}" stroke-width="1.500"/>` +
  `<path d="M${-rx} -2C${-rx} ${-ry} ${-rx * 0.6} ${-ry} 0 ${-ry}S${rx} ${-ry} ${rx} -2C${rx} ${ry * 0.55} ${rx * 0.55 * menton} ${ry} 0 ${ry}S${-rx} ${ry * 0.55} ${-rx} -2z" fill="url(#gPiel${piel})" stroke="${PIEL[piel][3]}" stroke-width="1.700"/>`;
export const cuello = (w, y, piel) => `<path d="M${-w} ${y}V${y + 16}Q0 ${y + 21} ${w} ${y + 16}V${y}z" fill="${PIEL[piel][1]}"/><path d="M${-w} ${y + 3}Q0 ${y + 11} ${w} ${y + 3}V${y}H${-w}z" fill="${PIEL[piel][3]}" opacity=".35"/>`;
export const torso = (d, relleno, borde) => `<path d="${d}" fill="${relleno}" stroke="${borde}" stroke-width="1.800" stroke-linejoin="round"/>`;

const TIPOS = {
  oficinista: {
    piel: 'a', y: -66, ancho: 27, giro: 3,
    cuerpo: () =>
      cuello(6.500, -50, 'a') +
      torso('M-30 6C-31 -14 -30 -28 -20 -33L-7 -37Q0 -29 7 -37L20 -33C30 -28 31 -14 30 6z', 'url(#gCamisa)', '#4D6C92') +
      l('M-19 -20C-17 -12 -18 -4 -18 4M19 -20C17 -12 18 -4 18 4', '#7F9FC6', 1.500) +
      `<path d="M-7.500 -38L-12 -27L-1 -29zM7.500 -38L12 -27L1 -29z" fill="#FFF" stroke="#4D6C92" stroke-width="1.500" stroke-linejoin="round"/>` +
      `<path d="M-4 -31H5L3.500 -25L8 0L2 7L-4 1L-1.500 -25z" fill="url(#gCorbata)" stroke="#6E0F08" stroke-width="1.500" stroke-linejoin="round"/>` + l('M-1 -15L5 -18M-1.500 -7L6 -10.500', '#FFB9A6', 1.700),
    cabeza: (e) =>
      cabeza(17.5, 22, 'a', 0.95) + g(0, -1, 1, cara(e, { ex: 7.2, k: 0.95, piel: 'a' })) +
      `<path d="M-18.500 -4C-21 -16 -18 -26 -8 -28C2 -33 18 -28 19 -14C20 -9 19 -6 18.500 -3C16 -8 15 -13 14 -17C5 -16.500 -4 -18 -8 -22C-10 -16 -15 -11 -18.500 -4z" fill="url(#gPelo1)" stroke="#170B06" stroke-width="1.500" stroke-linejoin="round"/>` + l('M-5 -25C2 -28 10 -26 13 -21', '#A5785A', 2.200, ' opacity=".8"'),
  },
  luchador: {
    piel: 'b', y: -60, ancho: 47, giro: 0,
    cuerpo: () =>
      `<path d="M-44 4C-50 -26 -42 -52 -24 -56H24C42 -52 50 -26 44 4z" fill="url(#gCapa)" stroke="#5E0C06" stroke-width="1.800"/>` +
      torso('M-51 6C-55 -20 -46 -39 -25 -42H25C46 -39 55 -20 51 6z', 'url(#gPielb)', PIEL.b[3]) +
      torso('M-27 6L-24 -40L-14 -42C-12 -28 12 -28 14 -42L24 -40L27 6z', 'url(#gMascara)', '#2B0A45') +
      `<path d="M0 -21L3 -14.500L10 -14L4.500 -9.500L6.500 -2.500L0 -6.500L-6.500 -2.500L-4.500 -9.500L-10 -14L-3 -14.500z" fill="#FFC229" stroke="#8A5A00" stroke-width="1.400" stroke-linejoin="round"/>` +
      l('M-38 -14C-36 -8 -36 -2 -37 4M38 -14C36 -8 36 -2 37 4', PIEL.b[2], 2) + l('M-45 -20C-44 -27 -39 -32 -33 -34', '#FFE0BC', 2.200, ' opacity=".6"'),
    cabeza: (e) => {
      const abierto = e === 'muerde' || e === 'fiesta';
      return (
        `<path d="M-20 0C-21 -18 -13 -25 0 -25S21 -18 20 0C20 14 11 23 0 23S-20 14 -20 0z" fill="url(#gMascara)" stroke="#2B0A45" stroke-width="1.800"/>` +
        `<path d="M0 -25C-5 -19 -4 -13 0 -9C4 -13 5 -19 0 -25z" fill="#FFC229" stroke="#8A5A00" stroke-width="1.200"/>` +
        `<path d="M-17.500 -3C-15 -11 -6 -10 -2 -2C-4 6 -14 7 -17.500 -3zM17.500 -3C15 -11 6 -10 2 -2C4 6 14 7 17.500 -3z" fill="${abierto ? PIEL.b[1] : '#FFF'}" stroke="#FFC229" stroke-width="2.200" stroke-linejoin="round"/>` +
        `<path d="M-9 13C-9 7 9 7 9 13C9 20 -9 20 -9 13z" fill="${PIEL.b[1]}" stroke="#FFC229" stroke-width="2"/>` +
        (abierto ? l('M-13.500 -1Q-9.500 -7 -5.500 -1M5.500 -1Q9.500 -7 13.500 -1', T, 2.300) : `<circle cx="${e === 'enojo' ? -8 : -8}" cy="-2" r="${e === 'enojo' ? 2.3 : 3.2}" fill="${T}"/><circle cx="${e === 'enojo' ? 8 : 10}" cy="-2" r="${e === 'enojo' ? 2.3 : 3.2}" fill="${T}"/><circle cx="-7" cy="-3.300" r="1.100" fill="#FFF"/><circle cx="${e === 'enojo' ? 8.8 : 11}" cy="-3.300" r="1.100" fill="#FFF"/>`) +
        (e === 'enojo' ? l('M-17 -11L-4 -5M17 -11L4 -5', '#2B0A45', 3.600) + `<path d="M-6 15.500Q0 9.500 6 15.500z" fill="#FFF" stroke="${T}" stroke-width="1.600"/>` : '') +
        (e === 'espera' ? `<path d="M-17 -5C-14 -11 -6 -10 -2.500 -4zM17 -5C14 -11 6 -10 2.500 -4z" fill="#6E2BA0"/>` + l('M-4.500 13.500Q0 11.500 5 13', T, 2) : '') +
        (e === 'feliz' ? l('M-5.500 12Q0 17 5.500 12', T, 2.200) : '') +
        (e === 'fiesta' ? `<path d="M-6 10.500Q0 12 6 10.500Q5 18 0 18T-6 10.500z" fill="#6E1420" stroke="${T}" stroke-width="1.400"/>` : '') +
        l('M-13 -17C-10 -20.500 -7 -21.500 -5 -22', '#E2B6FF', 2.400, ' opacity=".8"')
      );
    },
  },
  nina: {
    piel: 'c', y: -38, ancho: 19, giro: 5, brazo: 32,
    cuerpo: () =>
      torso('M-21 6C-22 -8 -18 -16 -9 -18H9C18 -16 22 -8 21 6z', 'url(#gVestido)', '#A86408') +
      `<path d="M-10 -18Q0 -8 10 -18" fill="#FFF" stroke="#C98A1A" stroke-width="1.400"/>`,
    cabeza: (e) =>
      `<path d="M-21 -2C-31 -2 -34 8 -31 17C-33 21 -30 26 -26 24C-22 18 -20 10 -19 5zM21 -2C31 -2 34 8 31 17C33 21 30 26 26 24C22 18 20 10 19 5z" fill="url(#gPelo2)" stroke="#120818" stroke-width="1.500" stroke-linejoin="round"/>` +
      cabeza(20.5, 20, 'c', 1.15) + g(0, 2, 1, cara(e, { ex: 8.6, k: 1.16, piel: 'c', ceja: '#1D0F18', boca: 9.5 })) +
      `<path d="M-21.500 0C-25 -18 -14 -27 0 -27S25 -18 21.500 0C19 -8 16 -12 12 -14C9 -9 2 -9 0 -14C-3 -9 -9 -9 -12 -14C-16 -12 -19 -8 -21.500 0z" fill="url(#gPelo2)" stroke="#120818" stroke-width="1.500" stroke-linejoin="round"/>` + l('M-12 -21C-6 -24 2 -24 7 -23', '#9A7BA8', 2.200, ' opacity=".8"') +
      [-1, 1].map((s) => g(s * 24, -4, 1, `<path d="M0 0C-9 -8 -11 1 -9 5C-6 7 -2 4 0 0C9 -8 11 1 9 5C6 7 2 4 0 0z" fill="#F0408F" stroke="#8A0E4B" stroke-width="1.400"/><circle r="2.600" fill="#FF8CC2" stroke="#8A0E4B" stroke-width="1.200"/>`)).join(''),
  },
  vip: {
    piel: 'd', y: -62, ancho: 28, giro: -4, brazo: 40,
    atras: () => `<path d="M-14 -88C-40 -92 -45 -62 -36 -48C-45 -36 -36 -20 -24 -24H24C36 -20 45 -36 36 -48C45 -62 40 -92 14 -88C6 -96 -6 -96 -14 -88z" fill="url(#gPelo4)" stroke="#3B1A06" stroke-width="1.700"/>` + l('M-32 -72C-36 -62 -31 -52 -29 -46M32 -72C36 -62 31 -52 29 -46M-28 -82C-31 -78 -33 -76 -34 -72', '#D98B4A', 2.200, ' opacity=".75"'),
    cuerpo: () =>
      cuello(6, -46, 'd') + torso('M-29 6C-30 -14 -26 -26 -14 -31Q0 -20 14 -31C26 -26 30 -14 29 6z', 'url(#gDiva)', '#260E40') +
      [[-31, -6, 9], [-29, -18, 9.500], [-20, -27, 9], [-9, -30, 7.500], [9, -30, 7.500], [20, -27, 9], [29, -18, 9.500], [31, -6, 9]].map(([x, y, r]) => `<circle cx="${x}" cy="${y}" r="${r}" fill="url(#gBoa)" stroke="#96195A" stroke-width="1.200"/>`).join(''),
    cabeza: (e) =>
      cabeza(17.5, 21, 'd', 0.85) + g(0, -1, 1, cara(e, { ex: 8, k: 0.95, piel: 'd', ceja: '#5B2C10', labios: '#C4124F', sinOjos: true })) +
      `<path d="M-18.500 -8Q-9 -11 -1.500 -7Q0 -8.500 1.500 -7Q9 -11 18.500 -8C19 4 14 8.500 9 8C4 8 2 3 0 -1.500C-2 3 -4 8 -9 8C-14 8.500 -19 4 -18.500 -8z" fill="url(#gLentes)" stroke="#FFC229" stroke-width="1.700" stroke-linejoin="round"/>` + l('M-14 -4.500L-9 4M-10 -5.500L-6.500 1M7 -5L11 3', '#FFF', 2, ' opacity=".55"') +
      `<path d="M-19 -5C-19 -20 -11 -26 1 -26C12 -26 20 -18 19 -5C16 -13 10 -18 2 -18C-6 -18 -14 -14 -19 -5z" fill="url(#gPelo4)" stroke="#3B1A06" stroke-width="1.500" stroke-linejoin="round"/>` +
      `<path d="M-11 -23L-8 -33L-3 -26L0 -36L3 -26L8 -33L11 -23Q0 -27 -11 -23z" fill="#FFC229" stroke="#9A6200" stroke-width="1.500" stroke-linejoin="round"/><circle cy="-29" r="1.900" fill="#F0408F"/>` +
      `<circle cx="-19" cy="11" r="4" fill="none" stroke="#FFC229" stroke-width="2.200"/><circle cx="19" cy="11" r="4" fill="none" stroke="#FFC229" stroke-width="2.200"/>`,
  },
  senora: {
    piel: 'b', y: -49, ancho: 36, giro: 4,
    cuerpo: () =>
      torso('M-41 6C-44 -16 -32 -30 -14 -32H14C32 -30 44 -16 41 6z', 'url(#gBlusa)', '#8C7344') +
      `<path d="M-41 6C-44 -14 -32 -30 -15 -32C-10 -18 10 -8 34 6z" fill="url(#gRebozo)" stroke="#6B0A39" stroke-width="1.700" stroke-linejoin="round"/><path d="M41 6C44 -14 32 -30 15 -32C10 -20 -2 -12 -14 -7L4 3L10 6z" fill="url(#gRebozo)" stroke="#6B0A39" stroke-width="1.700" stroke-linejoin="round"/>` +
      l('M-36 -8C-24 -8 -8 -2 6 5M-30 -20C-18 -16 -4 -8 10 -1M36 -8C30 -10 22 -9 14 -5', '#FFC229', 2, ' stroke-dasharray="1 5"') +
      [[-9, -28], [-4.500, -25.500], [0, -24.700], [4.500, -25.500], [9, -28]].map(([x, y]) => `<circle cx="${x}" cy="${y}" r="2.500" fill="#FFF" stroke="#BFAF93" stroke-width=".9"/>`).join(''),
    cabeza: (e) =>
      `<circle cy="-25" r="10.500" fill="url(#gPelo2)" stroke="#120818" stroke-width="1.600"/>` + l('M-6 -29Q0 -33 6 -29', '#9A7BA8', 2) +
      cabeza(20.5, 19, 'b', 1.2) + g(0, 0, 1, cara(e, { ex: 8.4, k: 0.95, piel: 'b', ceja: '#1D0F18', boca: 9.5, labios: '#A81E3C' })) +
      `<path d="M-21.500 1C-23 -14 -14 -22 0 -22S23 -14 21.500 1C18 -8 10 -14 0 -14S-18 -8 -21.500 1z" fill="url(#gPelo2)" stroke="#120818" stroke-width="1.600" stroke-linejoin="round"/>` + l('M-13 -15C-8 -18.500 0 -19.500 6 -18.500', '#9A7BA8', 2.200) +
      g(15, -19, 1, [0, 72, 144, 216, 288].map((r) => `<ellipse cy="-4.500" rx="3.400" ry="4.600" fill="#FF6FA8" stroke="#A8124F" stroke-width="1" transform="rotate(${r})"/>`).join('') + '<circle r="2.600" fill="#FFC229"/>') +
      `<circle cx="-22" cy="11.500" r="3.400" fill="none" stroke="#FFC229" stroke-width="2"/><circle cx="22" cy="11.500" r="3.400" fill="none" stroke="#FFC229" stroke-width="2"/>`,
  },
  abuelito: {
    piel: 'c', y: -52, ancho: 34, giro: 4, brazo: 38,
    cuerpo: () =>
      cuello(7, -38, 'c') +
      torso('M-37 6C-39 -14 -31 -26 -18 -30L-8 -33Q0 -26 8 -33L18 -30C31 -26 39 -14 37 6z', 'url(#gBlusa)', '#8C7344') +
      `<path d="M-8 -34L-13 -24L-1 -26zM8 -34L13 -24L1 -26z" fill="#FFFDF5" stroke="#8C7344" stroke-width="1.500" stroke-linejoin="round"/>` + l('M0 -25V6M-13 -20V6M13 -20V6M-9 -20V6M9 -20V6', '#C9B583', 1.300) +
      [-17, -8, 1].map((y) => `<circle cy="${y}" r="1.700" fill="#8C7344"/>`).join('') + `<rect x="16" y="-14" width="13" height="12" rx="2" fill="none" stroke="#C9B583" stroke-width="1.400"/>`,
    cabeza: (e) =>
      cabeza(19, 20, 'c', 1.05) +
      `<path d="M-20 -8C-24 -4 -23 5 -19 7L-17 -6zM20 -8C24 -4 23 5 19 7L17 -6z" fill="url(#gPelo3)" stroke="#6E6377" stroke-width="1.400"/>` +
      g(0, 0, 1, cara(e, { ex: 8, k: 0.92, piel: 'c', ceja: '#F3EEF5', boca: 11 })) +
      `<path d="M0 7.500C-4 4 -13 5 -16 11.500C-11 12.500 -5 12.500 0 9.800C5 12.500 11 12.500 16 11.500C13 5 4 4 0 7.500z" fill="url(#gPelo3)" stroke="#6E6377" stroke-width="1.400" stroke-linejoin="round"/>` +
      `<path d="M-15 -14C-14 -32 14 -32 15 -14z" fill="url(#gPaja)" stroke="#7A5316" stroke-width="1.700"/><path d="M-15.500 -14C-15 -19 -14.500 -20 -14 -21H14C14.500 -20 15 -19 15.500 -14z" fill="#D8301F" stroke="#7A140A" stroke-width="1.300"/>` +
      `<path d="M-36 -13C-30 -19 30 -19 36 -13C30 -5 -30 -5 -36 -13z" fill="url(#gPaja)" stroke="#7A5316" stroke-width="1.700"/>` + l('M-30 -13.500C-20 -16.500 0 -17 12 -16.500', '#FFF6D8', 2, ' opacity=".9"') + l('M-9 -25C-6 -28 0 -28.500 4 -28', '#FFF6D8', 2, ' opacity=".9"'),
  },
  turista: {
    piel: 'a', y: -60, ancho: 31, giro: -4, brazo: 34,
    cuerpo: () =>
      cuello(6.500, -45, 'a') +
      torso('M-34 6C-35 -14 -30 -26 -18 -30L-9 -33Q0 -22 9 -33L18 -30C30 -26 35 -14 34 6z', 'url(#gHawai)', '#0B5E66') +
      `<g fill="#FFC229">${[[-22, -14], [22, -16], [-20, 1], [25, 0], [-12, -24]].map(([x, y]) => `<circle cx="${x}" cy="${y}" r="4"/>`).join('')}</g><g fill="#FF6F6F">${[[-26, -5], [15, -6], [14, -25]].map(([x, y]) => `<circle cx="${x}" cy="${y}" r="3.400"/>`).join('')}</g>` +
      l('M-12 -31L-7 -12M12 -31L7 -12', '#3A2430', 2.600) +
      `<rect x="-14" y="-14" width="28" height="18" rx="4" fill="#2E2836" stroke="#120C18" stroke-width="1.600"/><rect x="-6" y="-18" width="10" height="5" rx="1.500" fill="#2E2836"/><circle cy="-5" r="7" fill="#C6D2D8" stroke="#120C18" stroke-width="1.400"/><circle cy="-5" r="4.400" fill="#2D8FB5"/><circle cx="-1.500" cy="-6.500" r="1.400" fill="#FFF"/><rect x="8" y="-11.500" width="4" height="2.600" rx="1" fill="#FFC229"/>`,
    cabeza: (e) =>
      cabeza(18.5, 20.5, 'a') + `<path d="M-18 4C-10 1 10 1 18 4C14 12 -14 12 -18 4z" fill="#F0604A" opacity=".22"/>` +
      `<path d="M-19.500 -8C-22 -2 -21 4 -18 6L-16 -8zM19.500 -8C22 -2 21 4 18 6L16 -8z" fill="#E9A23B" stroke="#8A5410" stroke-width="1.400"/>` +
      g(0, 1, 1, cara(e, { ex: 7.8, piel: 'a', ceja: '#A8681C' })) +
      `<path d="M-17 -10C-18 -30 18 -30 17 -10z" fill="url(#gGorro)" stroke="#3E6B1C" stroke-width="1.700"/><path d="M-27 -5C-22 -15 22 -15 27 -5C16 -10 -16 -10 -27 -5z" fill="url(#gGorro)" stroke="#3E6B1C" stroke-width="1.700" stroke-linejoin="round"/>` + l('M-17 -13C-8 -15.500 8 -15.500 17 -13', '#FFF6D8', 2.600) + l('M-10 -20C-7 -23.500 -2 -24.500 3 -24', '#FFF', 2.200, ' opacity=".7"'),
  },
  estudiante: {
    piel: 'd', y: -61, ancho: 30, giro: -4,
    cuerpo: () =>
      cuello(6.500, -46, 'd') +
      torso('M-33 6C-34 -14 -30 -26 -18 -31L-9 -34Q0 -22 9 -34L18 -31C30 -26 34 -14 33 6z', 'url(#gSudadera)', '#0A4A36') +
      `<path d="M-15 -36C-22 -30 -12 -20 0 -19S22 -30 15 -36C10 -28 -10 -28 -15 -36z" fill="#2FA477" stroke="#0A4A36" stroke-width="1.600" stroke-linejoin="round"/>` + l('M-6 -20V-9M6 -20V-7', '#EFFFF6', 2) +
      `<path d="M-23 -28L-18 -30C-17 -16 -17 -4 -18 6H-25C-25 -8 -25 -18 -23 -28zM23 -28L18 -30C17 -16 17 -4 18 6H25C25 -8 25 -18 23 -28z" fill="#F0792B" stroke="#8A3A08" stroke-width="1.500"/>`,
    cabeza: (e) =>
      cabeza(18.5, 20.5, 'd') + g(0, 1, 1, cara(e, { ex: 7.8, piel: 'd', ceja: '#4A230D' })) +
      `<path d="M-20 0C-24 -14 -18 -27 -4 -28C10 -31 22 -22 20.500 -1C18 -6 17 -9 16.500 -12L11 -6L8 -14L1 -7L-3 -15L-9 -7L-12 -13C-15 -9 -17 -5 -20 0z" fill="url(#gPelo4)" stroke="#3B1A06" stroke-width="1.500" stroke-linejoin="round"/>` + l('M-10 -23C-4 -26 4 -26 9 -24', '#E09A5C', 2.200, ' opacity=".85"') +
      `<path d="M-21 -2C-23 -34 23 -34 21 -2" fill="none" stroke="#2B1B3D" stroke-width="5"/><path d="M-20 -6C-21 -31 21 -31 20 -6" fill="none" stroke="#7D5BB0" stroke-width="1.800"/>` +
      [-1, 1].map((s) => `<rect x="${s * 21 - 5}" y="-7" width="10" height="17" rx="5" fill="#E4157A" stroke="#6B0A39" stroke-width="1.600"/><path d="M${s * 21 - 1.500} -3V4" stroke="#FFB3DA" stroke-width="2" stroke-linecap="round"/>`).join(''),
  },
};

/// Un cliente asomado a la ventanilla: (0, 0) es la barra. Regresa lo que
/// va detrás de la barra y las manos, que van encima.
export function cliente(tipo, emo = 'feliz') {
  const t = TIPOS[tipo];
  const pose = { feliz: [t.giro, 0], espera: [-t.giro - 5, 2], enojo: [0, 1], muerde: [0, 0], fiesta: [t.giro * 2, -5] }[emo];
  let detras = (t.atras ? g(0, pose[1], 1, t.atras()) : '') + t.cuerpo() + g(0, t.y + pose[1], 1, t.cabeza(emo), pose[0]);
  let manos = '';
  if (emo === 'muerde') {
    const y = Math.min(t.y + 46, -20);
    const m = t.y > -45 ? 0.4 : 0.5;
    detras += g(0, y, m, `<ellipse cy="-27" rx="24" ry="14" fill="#FBE0AE" stroke="#C98A45" stroke-width="1.500"/><g clip-path="url(#cMordida)">${hamburguesa(['carne', 'lechuga', 'jitomate'])}</g>`) +
      mano(-32 * m, y - 1, t.piel, 60) + mano(32 * m, y - 1, t.piel, -60) +
      `<g fill="#F2B55A" stroke="#9A5A16" stroke-width=".8"><circle cx="-14" cy="${y - 27}" r="1.800"/><circle cx="13" cy="${y - 25}" r="1.500"/><circle cx="19" cy="${y - 18}" r="1.300"/></g>`;
  } else if (emo === 'fiesta') {
    const h = t.brazo ?? t.ancho;
    const y = t.y - 6;
    detras = [-1, 1].map((s) => l(`M${s * (h - 5)} -22Q${s * (h + 12)} -28 ${s * (h + 7)} ${y + 6}`, PIEL[t.piel][3], 13) + l(`M${s * (h - 5)} -22Q${s * (h + 12)} -28 ${s * (h + 7)} ${y + 6}`, PIEL[t.piel][1], 10)).join('') + detras + mano(-h - 7, y, t.piel, 20) + mano(h + 7, y, t.piel, -20);
  } else {
    manos = mano(-t.ancho + 5, 1, t.piel) + mano(t.ancho - 5, 1, t.piel);
  }
  if (emo === 'enojo') {
    detras += [-1, 1].map((s) => g(s * 24, t.y - 18, 1, `<g fill="#FFF" opacity=".92"><circle r="6"/><circle cx="${s * 7}" cy="-3" r="4.600"/><circle cx="${s * 3}" cy="-7" r="4.200"/></g>`)).join('');
  }
  return { detras, manos };
}

export const corazon = (s = 1, c = '#F0408F') => `<path transform="scale(${s})" d="M0 9C-14 -1 -9 -11 -3 -9C-1 -8.500 0 -6.500 0 -5.500C0 -6.500 1 -8.500 3 -9C9 -11 14 -1 0 9z" fill="${c}" stroke="#FFF" stroke-width="1.800" stroke-linejoin="round"/>`;
export { destello };

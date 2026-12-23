import * as A from './arte.mjs';
import * as P from './gente.mjs';
import { lin, rad, g, f, sombra, destello } from './arte-extra.mjs';

export const W = 844, H = 390;
export const BARRA = 151; // donde se apoyan los clientes
export const PARED = 165;
export const MESA = 292; // orilla de la barra de madera

// ---------------------------------------------------------------- defs

export const defsEscena = (fiesta) => [
  A.defsComida, P.defsGente,
  fiesta
    ? lin('eCielo', 0, 0, 0, 1, [0, '#2A0F52'], [0.55, '#8C1D7A'], [1, '#FF7A4D'])
    : lin('eCielo', 0, 0, 0, 1, [0, '#5EC6DC'], [0.55, '#B9E6DF'], [1, '#FFE6B3']),
  rad('eSol', 0.5, 0.5, 0.5, [0, '#FFF7D1', 0.95], [0.3, '#FFE9A0', 0.55], [1, '#FFE9A0', 0]),
  fiesta
    ? lin('ePared', 0, 0, 0, 1, [0, '#5B1C78'], [1, '#3B0F57'])
    : lin('ePared', 0, 0, 0, 1, [0, '#1C6A67'], [1, '#13504F']),
  rad('eLuz', 0.5, 0.05, 0.5, [0, fiesta ? '#FF9AE0' : '#FFE9B0', fiesta ? 0.5 : 0.42], [0.55, fiesta ? '#FF6FC8' : '#FFE0A0', 0.14], [1, '#FFE0A0', 0]),
  lin('eMadera', 0, 0, 0, 1, [0, '#E0A060'], [0.12, '#C98245'], [1, '#8E4E22']),
  lin('eTabla', 0, 0, 0, 1, [0, '#8E4C28'], [1, '#5F2D14']),
  lin('eBarra', 0, 0, 0, 1, [0, '#F3C98F'], [0.35, '#D99A55'], [1, '#A2602B']),
  lin('eMarco', 0, 0, 1, 0, [0, '#0F8F86'], [0.5, '#2CC7BA'], [1, '#0F8F86']),
  lin('eAcero', 0, 0, 0, 1, [0, '#F7FBFC'], [0.5, '#C6D2D8'], [1, '#8696A0']),
  lin('eAceroH', 0, 0, 1, 0, [0, '#8FA0AA'], [0.2, '#EEF4F6'], [0.7, '#C2CED5'], [1, '#83939D']),
  lin('eHueco', 0, 0, 0, 1, [0, '#6F7F89'], [0.25, '#A9B7BF'], [1, '#C9D4DA']),
  rad('eBrasa', 0.5, 0.75, 0.8, [0, '#FF9A3D'], [0.35, '#D9481C'], [0.75, '#5E1B0E'], [1, '#2A0D08']),
  lin('eFrente', 0, 0, 0, 1, [0, '#FF6A4D'], [0.5, '#E23B26'], [1, '#A31F12']),
  rad('eAceite', 0.45, 0.35, 0.8, [0, '#FFF0A0'], [0.5, '#FFC93C'], [1, '#D98A12']),
  lin('eToldoS', 0, 0, 0, 1, [0, '#2A0D08', 0.5], [1, '#2A0D08', 0]),
  lin('eAgua1', 0, 0, 1, 0, [0, '#E9D3A6'], [0.35, '#FFF9EA'], [1, '#DCC190']),
  lin('eAgua2', 0, 0, 1, 0, [0, '#A3174F'], [0.35, '#E54586'], [1, '#7E0D3D']),
  lin('eBurbuja', 0, 0, 0, 1, [0, '#FFFFFF'], [1, '#FFF3DC']),
  rad('eFoco', 0.5, 0.5, 0.5, [0, '#FFFDE8', 1], [0.25, '#FFE27A', 0.75], [1, '#FFC229', 0]),
  lin('eRayo', 0, 0, 0, 1, [0, '#FFF', 0.32], [1, '#FFF', 0]),
  lin('eVin', 0, 0, 0, 1, [0, '#1A0A05', 0], [1, '#1A0A05', 0.32]),
  `<pattern id="eTal" width="30" height="30" patternUnits="userSpaceOnUse"><g fill="${fiesta ? '#7A2C98' : '#2A8580'}" opacity=".55"><circle cx="15" cy="9" r="3.600"/><circle cx="15" cy="21" r="3.600"/><circle cx="9" cy="15" r="3.600"/><circle cx="21" cy="15" r="3.600"/></g><path d="M0 0H30M0 0V30" stroke="${fiesta ? '#2E0A45' : '#0F4746'}" stroke-width="1.200" opacity=".55"/></pattern>`,
  `<pattern id="eCenefa" width="22" height="13" patternUnits="userSpaceOnUse" patternTransform="translate(0 165)"><rect width="22" height="13" fill="#FFF6E2"/><path d="M11 1L17 6.500L11 12L5 6.500z" fill="#2D8FB5"/><circle cx="11" cy="6.500" r="2" fill="#FFC229"/><circle cx="0" cy="6.500" r="2.600" fill="#E4157A"/><circle cx="22" cy="6.500" r="2.600" fill="#E4157A"/></pattern>`,
].join('');

// ---------------------------------------------------------------- calle

export const ventanas = (x, y, cols, filas, dx, dy, c, o) => {
  let s = '';
  for (let i = 0; i < cols; i++) for (let j = 0; j < filas; j++) s += `<path d="M${x + i * dx} ${y + j * dy + 15}v-10a5 5 0 0 1 10 0v10z" fill="${c}" opacity="${o}"/>`;
  return s;
};

export function calle(fiesta) {
  const lejos = fiesta ? '#5A1A70' : '#A9D9D6';
  const cerca = fiesta
    ? ['#7A2484', '#94297F', '#6C1F82', '#A5327A', '#7A2484', '#8C2A86']
    : ['#F2B7C6', '#FBD79B', '#A8DDCF', '#F6BE93', '#CDB6E0', '#C5DFA4'];
  const v = fiesta ? '#FFD35C' : '#6E8F96';
  const casas = [[14, 74, 126], [140, 52, 118], [258, 80, 130], [388, 60, 122], [510, 76, 138], [648, 54, 184]];
  return (
    `<rect width="${W}" height="${PARED}" fill="url(#eCielo)"/>` +
    (fiesta ? '' : `<circle cx="600" cy="58" r="120" fill="url(#eSol)"/>`) +
    // La parroquia, a lo lejos.
    `<g fill="${lejos}" opacity=".85"><path d="M330 150V62l16 -16 16 16V150zM442 150V62l16 -16 16 16V150zM362 150V84Q402 40 442 84V150z"/><circle cx="346" cy="42" r="3"/><circle cx="458" cy="42" r="3"/><path d="M400 50h4v18h-4zM395 54h14v4h-14z"/></g>` +
    casas.map(([x, y, w], i) => `<rect x="${x}" y="${y}" width="${w}" height="${150 - y}" fill="${cerca[i]}"/><rect x="${x}" y="${y}" width="${w}" height="7" fill="#FFF" opacity="${fiesta ? 0.12 : 0.35}"/><rect x="${x + w - 10}" y="${y}" width="10" height="${150 - y}" fill="#5A2A3A" opacity=".1"/>` + ventanas(x + 14, y + 18, Math.floor((w - 12) / 27), 2, 27, 30, v, fiesta ? 0.85 : 0.5)).join('') +
    `<rect y="138" width="${W}" height="30" fill="${fiesta ? '#4A1660' : '#EAD6B0'}"/>`
  );
}

export const picado = (x, y, c, k = 1) => {
  const w = 24 * k, h = 22 * k, p = w / 6;
  let d = `M0 0H${f(w)}V${f(h)}`;
  for (let i = 5; i >= 0; i--) d += `L${f(i * p + p / 2)} ${f(h - 4 * k)}L${f(i * p)} ${f(h)}`;
  return g(x, y, 1, `<path d="${d}z" fill="${c}"/><g fill="#FFF" opacity=".35"><circle cx="${f(w / 2)}" cy="${f(h * 0.42)}" r="${f(3.4 * k)}"/><circle cx="${f(w * 0.2)}" cy="${f(h * 0.25)}" r="${f(1.6 * k)}"/><circle cx="${f(w * 0.8)}" cy="${f(h * 0.25)}" r="${f(1.6 * k)}"/><circle cx="${f(w * 0.2)}" cy="${f(h * 0.62)}" r="${f(1.6 * k)}"/><circle cx="${f(w * 0.8)}" cy="${f(h * 0.62)}" r="${f(1.6 * k)}"/></g>`);
};
export const PAPEL = ['#E4157A', '#FFC229', '#17B2A6', '#FF8A1F', '#7D3BB0', '#6CBF3A'];

export function guirnalda(y0, comba, n, k, desde = 24, hasta = 820) {
  let s = `<path d="M${desde} ${y0}Q${(desde + hasta) / 2} ${y0 + comba * 2} ${hasta} ${y0}" stroke="#FFF" stroke-width="1" fill="none" opacity=".7"/>`;
  for (let i = 0; i < n; i++) {
    const t = (i + 0.5) / n;
    s += picado(desde + (hasta - desde) * t - 12 * k, y0 + comba * 4 * t * (1 - t), PAPEL[i % 6], k);
  }
  return s;
}
export function focos(y0, comba, n) {
  let s = `<path d="M22 ${y0}Q422 ${y0 + comba * 2} 822 ${y0}" stroke="#2A0F52" stroke-width="1.600" fill="none"/>`;
  for (let i = 0; i < n; i++) {
    const t = (i + 0.5) / n;
    const x = 22 + 800 * t, y = y0 + comba * 4 * t * (1 - t) + 5;
    s += `<circle cx="${f(x)}" cy="${f(y)}" r="15" fill="url(#eFoco)"/><circle cx="${f(x)}" cy="${f(y)}" r="3.800" fill="${['#FFF3B0', '#FF9AD5', '#9CF0E6'][i % 3]}"/>`;
  }
  return s;
}

export function toldo() {
  let s = '';
  for (let i = 0; i < 22; i++) {
    const x = 22 + i * 36.4;
    s += `<path d="M${f(x)} 0h36.400v12a18.200 10 0 0 1 -36.400 0z" fill="${i % 2 ? '#FFF6E2' : '#E8412C'}"/>`;
  }
  return s + `<rect x="22" width="800" height="16" fill="url(#eToldoS)"/><path d="M22 23Q422 27 822 23" stroke="#2A0D08" stroke-width="7" opacity=".1" fill="none"/>`;
}
export const marco = () =>
  [0, 822].map((x) => `<rect x="${x}" width="22" height="${PARED}" fill="url(#eMarco)"/><path d="M${x ? 822.8 : 21.2} 0V${PARED}" stroke="#0A4F4A" stroke-width="1.800"/>${[26, 58, 90, 122].map((y) => `<circle cx="${x + 11}" cy="${y}" r="3.400" fill="#FFF6E2"/><circle cx="${x + 11}" cy="${y}" r="1.400" fill="#E4157A"/>`).join('')}`).join('');
export const barra = () =>
  `<rect y="${BARRA}" width="${W}" height="14" fill="url(#eBarra)"/><path d="M0 ${BARRA + 1.2}H${W}" stroke="#FFF1D6" stroke-width="1.800" opacity=".9"/><rect y="${BARRA + 14}" width="${W}" height="9" fill="#1A0A05" opacity=".22"/>`;

// ---------------------------------------------------------------- pedidos

const ICONO = {
  lechuga: () => g(0, 0, 0.54, A.hojaLechuga()),
  aguacate: () => g(0, 0.5, 0.58, A.mitadAguacate()),
  mostaza: () => g(0, 2, 0.44, A.botella()),
  jitomate: () => g(0, -1, 0.72, `<circle cy="1" r="18" fill="#A81C14"/><circle r="17.500" fill="url(#gJit)" stroke="#9E1A12" stroke-width="1.500"/><circle r="13" fill="#FF9A7C" opacity=".75"/><g fill="#D8301F" opacity=".8"><ellipse cx="-5.500" cy="-4" rx="3.600" ry="4.600" transform="rotate(-40 -5.500 -4)"/><ellipse cx="5.500" cy="-4" rx="3.600" ry="4.600" transform="rotate(40 5.500 -4)"/><ellipse cy="6" rx="4.600" ry="3.600"/></g><path d="M-11 -9C-7 -13.500 -2 -15 3 -14.500" stroke="#FFF" stroke-width="2.200" fill="none" stroke-linecap="round" opacity=".75"/>`),
  queso: () => g(0, 0, 0.74, `<path d="M-17 4L8 -13C14 -11 17 -5 17 3V14H-17z" fill="#FFB21C" stroke="#B56E00" stroke-width="1.900" stroke-linejoin="round"/><path d="M-17 4L8 -13C14 -11 17 -5 17 3z" fill="#FFE070" stroke="#B56E00" stroke-width="1.500" stroke-linejoin="round"/><g fill="#E39400"><circle cx="-8" cy="9" r="2.600"/><circle cx="4" cy="10" r="1.900"/><circle cx="12" cy="8" r="2.300"/></g>`),
  papas: () => g(0, -1, 0.62, A.papasEnVaso()),
  jamaica: () => g(0, 1, 0.56, A.vaso('gJam')),
  horchata: () => g(0, 1, 0.56, A.vaso('gHorch', 1, '#17B2A6')),
  carne: () => g(0, 0, 0.5, A.carne()),
};

/// Burbuja compacta: la comida grande, con qué va, los extras en la orilla
/// y la paciencia como la base del globo.
export function burbuja(x, y, { capas, extras = [], hecho = false, paciencia = 1 }) {
  const con = [...new Set(capas.filter((c) => c !== 'carne'))];
  const doble = capas.filter((c) => c === 'carne').length > 1;
  const iconos = [...con, ...(doble ? ['carne'] : [])];
  const w = iconos.length ? 92 : 64;
  const h = 72;
  const color = paciencia > 0.6 ? '#6CBF3A' : paciencia > 0.4 ? '#FFC229' : paciencia > 0.2 ? '#FF8A1F' : '#E8412C';
  const alto = A.altoPila(capas);
  let s =
    `<rect x="1" y="4" width="${w}" height="${h}" rx="15" fill="#2A0D08" opacity=".25"/>` +
    `<path d="M4 40L-9 50L6 56z" fill="#FFF7E6"/>` +
    `<rect width="${w}" height="${h}" rx="15" fill="url(#eBurbuja)"/>` +
    `<g${hecho ? ' opacity=".35"' : ''}>${g(31, 43, 0.66, A.hamburguesa(capas))}</g>`;
  iconos.forEach((c, i) => (s += g(74, iconos.length > 1 ? 17 + i * 27 : 31, 1, `<g${hecho ? ' opacity=".35"' : ''}>${ICONO[c]()}</g>`)));
  if (hecho) s += g(32, 32, 1, A.palomita(12));
  s += `<rect x="9" y="${h - 12.5}" width="${w - 18}" height="7" rx="3.500" fill="#E4D3B4"/><rect x="9" y="${h - 12.5}" width="${f((w - 18) * paciencia)}" height="7" rx="3.500" fill="${color}"/><rect x="11" y="${h - 11.3}" width="${f(Math.max(0, (w - 22) * paciencia))}" height="2" rx="1" fill="#FFF" opacity=".55"/>`;
  extras.forEach(([c, listo], i) => {
    const yy = extras.length > 1 ? 14 + i * 34 : 30;
    s += g(w + 3, yy, 1, `<circle cy="2" r="17" fill="#2A0D08" opacity=".22"/><circle r="17" fill="#FFF" stroke="#E9D9BC" stroke-width="1.200"/><g${listo ? ' opacity=".35"' : ''}>${ICONO[c]()}</g>${listo ? g(9, 9, 1, A.palomita(7)) : ''}`);
  });
  return g(x, y, 1, s);
}

// ---------------------------------------------------------------- cocina

export function pared(fiesta) {
  return (
    `<rect y="${PARED}" width="${W}" height="${MESA - PARED}" fill="url(#ePared)"/><rect y="${PARED}" width="${W}" height="${MESA - PARED}" fill="url(#eTal)"/>` +
    `<rect y="${PARED}" width="${W}" height="13" fill="url(#eCenefa)" opacity="${fiesta ? 0.8 : 1}"/><rect y="${PARED}" width="${W}" height="8" fill="url(#eToldoS)" opacity=".7"/><rect y="${PARED + 13}" width="${W}" height="1.500" fill="#1A0A05" opacity=".35"/>` +
    [150, 422, 694].map((x) => `<rect x="${x - 170}" y="${PARED}" width="340" height="${MESA - PARED}" fill="url(#eLuz)"/>`).join('') +
    `<rect y="${MESA - 34}" width="${W}" height="34" fill="url(#eVin)"/>`
  );
}
export const mesa = () => {
  let s = `<rect y="${MESA}" width="${W}" height="${H - MESA}" fill="url(#eMadera)"/><path d="M0 ${MESA + 1.2}H${W}" stroke="#FFE0AE" stroke-width="2.200" opacity=".9"/>`;
  s += `<g stroke="#7A3F1A" stroke-width="1.200" opacity=".4" fill="none"><path d="M0 322H844M0 352H844"/><path d="M60 307q40 6 90 0t120 2M420 337q60 -6 120 0t160 -2M150 368q70 7 140 0M560 372q60 -6 130 0"/></g>`;
  return s;
};

function freidora(x, y, listo) {
  return (
    g(x, y, 1,
      sombra(52, 120, 66, 10) +
      `<rect x="0" y="4" width="104" height="116" rx="13" fill="url(#eAceroH)" stroke="#4B5C66" stroke-width="1.800"/><rect x="3" y="6.500" width="98" height="3" rx="1.500" fill="#FFF" opacity=".9"/>` +
      `<rect x="9" y="26" width="86" height="82" rx="10" fill="#4E3A1C"/><rect x="12" y="30" width="80" height="76" rx="8" fill="url(#eAceite)"/>` +
      `<g fill="#FFF8CF" opacity=".85"><circle cx="24" cy="44" r="3"/><circle cx="82" cy="52" r="4"/><circle cx="76" cy="96" r="3"/><circle cx="26" cy="92" r="4"/><circle cx="52" cy="99" r="2.400"/><circle cx="86" cy="76" r="2.200"/></g>` +
      g(52, 70, 1.3, A.papas()) +
      `<g stroke="#5C6C75" stroke-width="2" opacity=".85" fill="none"><rect x="19" y="42" width="66" height="54" rx="9" stroke="#DCE6EA" stroke-width="3.600"/><path d="M35 43V95M52 43V95M69 43V95M20 60H84M20 78H84" stroke="#E6EEF1" stroke-width="1.500"/></g>` +
      `<path d="M52 42V12" stroke="#4B5C66" stroke-width="8" stroke-linecap="round"/><path d="M52 42V14" stroke="#DCE6EA" stroke-width="4.500" stroke-linecap="round"/><rect x="44" y="-3" width="16" height="22" rx="7" fill="url(#eFrente)" stroke="#7A140A" stroke-width="1.600"/>` +
      `<circle cx="88" cy="16" r="3.600" fill="#8EE04A"/><circle cx="16" cy="16" r="3.600" fill="#F0B429"/>`) +
    (listo ? g(x + 92, y + 32, 1, A.palomita(12)) : '')
  );
}

export const LUGARES = [[48, 32], [120, 32], [47, 77], [121, 77]];
/// Plancha de fonda: 168 × 124. [carnes] = [estado, aro, tono] por lugar.
export function plancha(x, y, carnes) {
  let s =
    sombra(84, 121, 98, 11) +
    `<path d="M12 2H156L166 100H2z" fill="url(#eAcero)" stroke="#4B5C66" stroke-width="1.800" stroke-linejoin="round"/>` +
    `<path d="M17 9H151L158 94H10z" fill="url(#eBrasa)" stroke="#2A0D08" stroke-width="1.500" stroke-linejoin="round"/>`;
  for (let i = 0; i <= 10; i++) {
    const a = 17 + i * 13.4, b = 10 + i * 14.8;
    s += `<path d="M${f(a)} 9L${f(b)} 94" stroke="#1B0E0A" stroke-width="3.600"/><path d="M${f(a - 0.9)} 10L${f(b - 1)} 93" stroke="#B7A79C" stroke-width=".9" opacity=".7"/>`;
  }
  s += `<path d="M2 100H166V114a8 8 0 0 1 -8 8H10a8 8 0 0 1 -8 -8z" fill="url(#eFrente)" stroke="#7A140A" stroke-width="1.800"/><path d="M8 104H160" stroke="#FFC4B4" stroke-width="2" stroke-linecap="round" opacity=".8"/>`;
  s += [50, 84, 118].map((k) => `<circle cx="${k}" cy="112" r="5.500" fill="#2A1410"/><path d="M${k} 112V108" stroke="#FFF" stroke-width="1.800" stroke-linecap="round"/>`).join('');
  carnes.forEach((c, i) => {
    const [cx, cy] = LUGARES[i];
    if (!c) return;
    const [estado, p, tono] = c;
    s += (tono === 'oro' ? `<ellipse cx="${cx}" cy="${cy + 2}" rx="50" ry="32" fill="url(#gOro)"/>` : '') + sombra(cx, cy + 9, 37, 12, 0.9);
    s += g(cx, cy, 1, A.aro(p, tono, 33, 16.5) + g(0, -3, 1, A.carne(estado, 27)));
  });
  return g(x, y, 1, s);
}

const fichas = (x, y, cs) => cs.map((c, i) => g(x, y - i * 23, 1, `<circle cy="1.500" r="11.500" fill="#1A0A05" opacity=".35"/><circle r="11.500" fill="#FFF"/><g transform="scale(.66)">${ICONO[c]()}</g>`)).join('');

function tabla(x, y, platos) {
  let s =
    sombra(104, 124, 124, 10) +
    `<rect width="208" height="123" rx="14" fill="url(#eTabla)" stroke="#3B1A0B" stroke-width="1.800"/><rect x="2.500" y="2.500" width="203" height="4" rx="2" fill="#D69561" opacity=".65"/>` +
    `<g stroke="#4A210D" stroke-width="1.200" opacity=".55" fill="none"><path d="M3 32H205M3 62H205M3 92H205"/><path d="M20 18q30 5 60 0M120 47q30 -4 60 0M30 78q40 5 70 0M110 108q40 -5 80 0"/></g>`;
  platos.forEach(({ capas, cerrada, aro }, i) => {
    const px = 57 + (i % 2) * 101, py = 45 + Math.floor(i / 2) * 58;
    s += g(px, py, 0.86, A.plato(aro) + g(0, 0, cerrada ? 0.8 : 0.9, A.hamburguesa(capas, { cerrada })));
    s += fichas(px - 40, py + 2, [...new Set(capas.filter((c) => c !== 'carne'))]);
    if (aro === 'listo') s += g(px + 32, py - 27, 1, A.palomita(10));
  });
  return g(x, y, 1, s);
}

function aguas(x, y, niveles) {
  let s = sombra(70, 122, 84, 9);
  s += `<rect x="0" y="113" width="140" height="10" rx="4" fill="url(#eAcero)" stroke="#4B5C66" stroke-width="1.500"/><rect x="0" y="62" width="140" height="8" rx="3.500" fill="url(#eAcero)" stroke="#4B5C66" stroke-width="1.500"/>`;
  [['eAgua1', '#17B2A6', 'gHorch'], ['eAgua2', '#E8412C', 'gJam']].forEach(([liq, tapa, v], i) => {
    const cx = 36 + i * 68;
    s += g(cx, 0, 1,
      `<path d="M-23 14Q-28 18 -28 26V48Q-28 60 -16 60H16Q28 60 28 48V26Q28 18 23 14z" fill="#E9F8FA" opacity=".5"/>` +
      `<path d="M-27 26Q0 30 27 26V48Q27 59 16 59H-16Q-27 59 -27 48z" fill="url(#${liq})"/><ellipse cy="26.500" rx="27" ry="3.600" fill="#FFF" opacity=".45"/>` +
      `<g opacity=".7" fill="#FFF"><rect x="-14" y="30" width="10" height="9" rx="2" transform="rotate(-14 -9 34)"/><rect x="5" y="34" width="10" height="9" rx="2" transform="rotate(12 10 38)"/></g>` +
      `<path d="M-23 14Q-28 18 -28 26V48Q-28 60 -16 60H16Q28 60 28 48V26Q28 18 23 14z" fill="none" stroke="#5A7F8A" stroke-width="1.700"/><path d="M-21 22V48" stroke="#FFF" stroke-width="4" stroke-linecap="round" opacity=".75"/>` +
      `<rect x="-24" y="3" width="48" height="12" rx="4.500" fill="${tapa}" stroke="#3A1420" stroke-width="1.500"/><path d="M-18 7H4" stroke="#FFF" stroke-width="2" stroke-linecap="round" opacity=".7"/>` +
      `<rect x="-4" y="57" width="8" height="12" rx="2" fill="url(#eAceroH)" stroke="#4B5C66" stroke-width="1.200"/>` +
      (niveles[i] < 1 ? `<path d="M0 69V${f(108 - 26 * niveles[i])}" stroke="${i ? '#D8357A' : '#FFF3D6'}" stroke-width="3" stroke-linecap="round"/>` : '') +
      g(0, 88, 0.92, A.vaso(v, niveles[i], tapa)));
  });
  return g(x, y, 1, s);
}

/// La piñata: siete picos que se prenden con cada entrega. [n] = prendidos.
export function pinata(n, { rota = false } = {}) {
  const c = ['#E4157A', '#FFC229', '#17B2A6', '#FF8A1F', '#7D3BB0', '#6CBF3A', '#E8412C'];
  const osc = ['#8A0E4B', '#B07400', '#0B6F67', '#B24E00', '#481C6E', '#387A17', '#8E170B'];
  let s = `<path d="M0 -80V-20" stroke="#F3E2C0" stroke-width="1.800"/>`;
  if (n >= 7) s += `<circle r="62" fill="url(#eFoco)"/>`;
  for (let i = 0; i < 7; i++) {
    const on = i < n;
    s += g(0, 0, 1,
      `<path d="M-9.500 -13L0 -41L9.500 -13z" fill="${on ? c[i] : '#8D8478'}" stroke="${on ? osc[i] : '#5C5449'}" stroke-width="1.500" stroke-linejoin="round"/>` +
      `<path d="M-7 -19.500L7 -19.500M-4.800 -26H4.800" stroke="${on ? '#FFF' : '#B7AEA1'}" stroke-width="2.400" opacity=".75"/>` +
      `<path d="M0 -40l-3.500 -8M0 -40v-9.500M0 -40l3.500 -8" stroke="${on ? c[(i + 2) % 7] : '#A79E91'}" stroke-width="1.700" stroke-linecap="round"/>`, (360 / 7) * i);
  }
  const lleno = n >= 7;
  s += `<circle r="17" fill="${n ? '#F0408F' : '#8D8478'}" stroke="${n ? '#8A0E4B' : '#5C5449'}" stroke-width="1.600"/>`;
  s += [13.500, 9.500, 5.500].map((r, i) => `<circle r="${r}" fill="none" stroke="${n ? ['#FFC229', '#FFF', '#17B2A6'][i] : '#B7AEA1'}" stroke-width="2.600" stroke-dasharray="3.200 1.600"/>`).join('');
  if (lleno) s += g(20, -26, 1, destello(9)) + g(-27, 6, 1, destello(6)) + g(12, 30, 1, destello(5));
  return s;
}

function charolas() {
  const caja = (x, w, dentro) => g(x, 303, 1, sombra(w / 2, 78, w * 0.6, 9, 0.8) + `<rect width="${w}" height="76" rx="13" fill="url(#eAcero)" stroke="#4B5C66" stroke-width="1.700"/><rect x="7" y="7" width="${w - 14}" height="62" rx="9" fill="url(#eHueco)"/><path d="M12 8.500H${w - 12}" stroke="#3E4C55" stroke-width="2.500" opacity=".35" stroke-linecap="round"/>${dentro}`);
  const tazon = (x, dentro) => g(x, 341, 1, sombra(0, 30, 40, 10) + `<ellipse cy="4" rx="34" ry="33" fill="#0E6D66"/><circle r="34" fill="#17B2A6"/><circle r="34" fill="none" stroke="#0E6D66" stroke-width="1.600"/><circle r="29.500" fill="none" stroke="#FFF" stroke-width="2.400" stroke-dasharray="1 6.700" stroke-linecap="round"/><circle r="26" fill="#FFF8E8"/><path d="M-23 -12A26 26 0 0 1 23 -12A28 28 0 0 0 -23 -12z" fill="#8C7A5C" opacity=".35"/>${dentro}`);
  return (
    caja(47, 108, g(32, 40, 0.74, A.papasEnVaso()) + `<ellipse cx="77" cy="58" rx="18" ry="5" fill="#4E5D66" opacity=".3"/>`) +
    caja(196, 132, sombra(66, 54, 52, 12, 0.7) + g(40, 34, 0.95, A.carne('cruda', 29)) + g(92, 34, 0.95, A.carne('cruda', 29)) + g(66, 43, 0.95, A.carne('cruda', 29))) +
    tazon(405, g(0, 0, 0.8, A.hojaLechuga())) + tazon(481, g(0, 1, 0.92, A.mitadAguacate())) +
    g(548, 345, 1.04, sombra(0, 27, 22, 7) + A.botella()) +
    g(597, 303, 1, sombra(56, 78, 66, 9, 0.8) + `<rect width="112" height="76" rx="13" fill="#A9622F" stroke="#4E250D" stroke-width="1.700"/><rect x="6" y="6" width="100" height="64" rx="9" fill="#7E4319"/><ellipse cx="31" cy="54" rx="21" ry="8" fill="#4E250D" opacity=".7"/><ellipse cx="81" cy="54" rx="21" ry="8" fill="#4E250D" opacity=".7"/>` + g(31, 35, 0.92, A.vaso('gJam'))) +
    g(766, 345, 1, sombra(0, 35, 30, 7) + `<path d="M-20 -22H20L16 34H-16z" fill="url(#eAceroH)" stroke="#4B5C66" stroke-width="1.700"/><path d="M-9 -14L-7 28M0 -14V28M9 -14L7 28" stroke="#74858F" stroke-width="2" stroke-linecap="round"/><rect x="-26" y="-33" width="52" height="12" rx="6" fill="#6CBF3A" stroke="#2F6A12" stroke-width="1.700"/><path d="M-19 -29.500H6" stroke="#FFF" stroke-width="2" stroke-linecap="round" opacity=".6"/>`)
  );
}

const confeti = (n, semilla = 7, y1 = H) => {
  let r = semilla, s = '';
  const az = () => ((r = (r * 16807) % 2147483647) / 2147483647);
  for (let i = 0; i < n; i++) {
    const x = az() * W, y = az() * y1, k = 2.4 + az() * 3, c = PAPEL[Math.floor(az() * 6)];
    s += az() > 0.4 ? `<rect x="${f(-k)}" y="${f(-k / 2)}" width="${f(k * 2)}" height="${f(k)}" fill="${c}" transform="translate(${f(x)} ${f(y)}) rotate(${Math.round(az() * 180)})"/>` : `<circle cx="${f(x)}" cy="${f(y)}" r="${f(k * 0.7)}" fill="${c}"/>`;
  }
  return s;
};
export { confeti };

/// La escena completa. [clientes] = [{tipo, emo, pedido}], [picos] de la
/// piñata, [carnes] y [platos].
export function escena({ fiesta = false, clientes, carnes, platos, picos = 4, aguasN = [0.45, 1], encima = '' }) {
  const xs = [76, 252, 438, 626];
  const gente = clientes.map((c, i) => (c ? [xs[i], P.cliente(c.tipo, c.emo), c] : null)).filter(Boolean);
  let s = calle(fiesta);
  s += fiesta ? guirnalda(30, 8, 26, 1.05) + focos(56, 8, 15) : '';
  if (fiesta) s += [120, 300, 540, 720].map((x, i) => `<path d="M${x - 8} 0L${x - 90 + i * 40} 390L${x + 30 + i * 40} 390L${x + 8} 0z" fill="url(#eRayo)"/>`).join('');
  s += gente.map(([x, c]) => g(x, BARRA, 1.02, c.detras)).join('');
  s += toldo() + marco() + barra();
  s += gente.map(([x, c]) => sombra(x, BARRA + 7, 40, 4, 0.5) + g(x, BARRA, 1.02, c.manos)).join('');
  s += gente.map(([x, , c]) => (c.pedido ? burbuja(x + (c.dx ?? 46), 66, c.pedido) : '')).join('');
  s += pared(fiesta) + mesa();
  s += freidora(47, 171, true) + plancha(180, 170, carnes) + tabla(371, 170, platos) + aguas(592, 171, aguasN);
  s += g(778, 236, fiesta ? 0.01 : 0.92, fiesta ? '' : pinata(picos));
  s += charolas();
  s += encima;
  return `<svg width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" style="position:absolute;left:0;top:0;display:block" role="img" aria-label="${fiesta ? 'La cocina en plena Hora de fiesta' : 'La cocina del food truck durante la partida'}"><defs>${defsEscena(fiesta)}</defs>${s}</svg>`;
}

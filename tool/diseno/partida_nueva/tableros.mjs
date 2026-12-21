import { writeFileSync } from 'fs';
import * as A from './arte.mjs';
import * as P from './gente.mjs';
import * as E from './escena.mjs';
import { g, sombra, destello } from './arte.mjs';

const f = (v) => Number(v.toFixed(1));
const { W, H } = E;

/// Cada tablero con sus propios ids, para que no se crucen en el canvas.
const barraOscura = (y, h) =>
  `<rect y="${y}" width="${W}" height="${h}" fill="url(#eTabla)"/><path d="M0 ${y + 1.2}H${W}" stroke="#E6A566" stroke-width="2.400"/><g stroke="#3B1A0B" stroke-width="1.200" opacity=".45" fill="none"><path d="M0 ${y + 34}H844M0 ${y + 68}H844M0 ${y + 102}H844"/><path d="M60 ${y + 17}q40 6 90 0t120 2M420 ${y + 50}q60 -6 120 0t160 -2M150 ${y + 85}q70 7 140 0"/></g>`;
const conIds = (html, k) =>
  html.replace(/\bid="([A-Za-z]\w*)"/g, `id="$1_${k}"`).replace(/url\(#([A-Za-z]\w*)\)/g, `url(#$1_${k})`);

function tablero(nombre, k, titulo, w, h, cuerpo, { css = '', script = 'class Component extends DCLogic {\n  renderVals() {\n    return {};\n  }\n}' } = {}) {
  const html = `<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<title>${titulo}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@500;600;700&amp;family=Lilita+One&amp;display=swap" rel="stylesheet">
<style>
body{margin:0}
button{font-family:inherit;cursor:pointer;padding:0}
${css}</style>
</helmet>
<div style="width:${w}px;height:${h}px;position:relative;overflow:hidden;font-family:'Fredoka',sans-serif;color:#3B1F14">
${cuerpo}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${w},"height":${h}}}'>
${script}
</script>
</body>
</html>
`;
  writeFileSync(`project/${nombre}.dc.html`, conIds(html, k));
}

const svg = (w, h, c, aria, extra = '') =>
  `<svg width="${w}" height="${h}" viewBox="0 0 ${w} ${h}" ${aria ? `role="img" aria-label="${aria}"` : 'aria-hidden="true"'} style="position:absolute;left:0;top:0;display:block${extra}">${c}</svg>`;

/// Letrero con contorno, como los del juego (TextoContorno).
const letrero = (x, y, t, tam, c = '#FFC229', { giro = 0, borde = '#4A1206', ancla = 'middle' } = {}) =>
  `<g transform="translate(${x} ${y})${giro ? ` rotate(${giro})` : ''}"><text y="${f(tam * 0.1)}" text-anchor="${ancla}" font-family="'Lilita One',sans-serif" font-size="${tam}" fill="${borde}" stroke="${borde}" stroke-width="${f(tam * 0.26)}" stroke-linejoin="round">${t}</text><text text-anchor="${ancla}" font-family="'Lilita One',sans-serif" font-size="${tam}" fill="${c}" stroke="${borde}" stroke-width="${f(tam * 0.2)}" stroke-linejoin="round" paint-order="stroke">${t}</text></g>`;

const rayos = (r1, r2, n, c, o = 1) => {
  let d = '';
  for (let i = 0; i < n * 2; i++) {
    const a = (i * Math.PI) / n, r = i % 2 ? r1 : r2;
    d += `${i ? 'L' : 'M'}${f(r * Math.cos(a))} ${f(r * Math.sin(a) * 0.72)}`;
  }
  return `<path d="${d}z" fill="${c}" opacity="${o}"/>`;
};

const corazonVida = (lleno) =>
  `<svg width="20" height="18" viewBox="0 0 20 18" aria-hidden="true"><path d="M10 17C-1 9 1 1 6 1C8.500 1 10 3 10 4.500C10 3 11.500 1 14 1C19 1 21 9 10 17z" fill="${lleno ? '#FF5A48' : '#6B3A86'}" stroke="${lleno ? '#FFD0C6' : '#8E60A8'}" stroke-width="1.400"/></svg>`;
const estrella = (on, x) =>
  `<svg width="24" height="24" viewBox="0 0 24 24" aria-hidden="true" style="position:absolute;top:50%;left:${x}%;transform:translate(-50%,-50%)"><path d="M12 1.800L15 8.700L22.500 9.400L16.800 14.300L18.500 21.700L12 17.800L5.500 21.700L7.200 14.300L1.500 9.400L9 8.700z" fill="${on ? '#FFD53D' : '#8E60A8'}" stroke="${on ? '#8A4B00' : '#3A1052'}" stroke-width="1.600" stroke-linejoin="round"/></svg>`;

const PILDORA = "height:38px;box-sizing:border-box;border-radius:19px;background:#4B1766;border:2px solid #F7DDA6;display:flex;align-items:center;gap:7px;padding:0 13px;color:#FFFFFF;font-family:'Lilita One',sans-serif;font-size:19px;flex-shrink:0";
const hud = ({ tiempo, monedas, avance, estrellas, vidas, reto }) => `<div style="position:absolute;left:30px;top:5px;display:flex;align-items:center;gap:7px">
  <button type="button" aria-label="Pausa" style="width:44px;height:44px;border-radius:50%;background:#4B1766;border:2px solid #F7DDA6;display:flex;align-items:center;justify-content:center;flex-shrink:0"><svg width="14" height="16" viewBox="0 0 14 16" aria-hidden="true"><rect x="1" y="1" width="4.500" height="14" rx="1.800" fill="#FFFFFF"/><rect x="8.500" y="1" width="4.500" height="14" rx="1.800" fill="#FFFFFF"/></svg></button>
  <div style="${PILDORA}"><svg width="18" height="20" viewBox="0 0 18 20" aria-hidden="true"><rect x="6.500" y="0" width="5" height="3" rx="1" fill="#FFC229"/><circle cx="9" cy="11.500" r="8" fill="#FFC229"/><path d="M9 7v4.500l3 2" stroke="#4B1766" stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"/></svg><span>${tiempo}</span></div>
  <div style="${PILDORA};padding:0 18px 0 6px"><svg width="28" height="28" viewBox="-14 -14 28 28" aria-hidden="true">${A.moneda(12)}</svg><span>${monedas}</span><div style="position:relative;width:150px;height:14px;border-radius:7px;background:#2C0A40"><div style="width:${avance}%;height:14px;border-radius:7px;background:#FFC229"></div>${[40, 70, 100].map((x, i) => estrella(i < estrellas, x)).join('')}</div></div>
  <div style="${PILDORA};gap:5px" role="img" aria-label="Te quedan ${vidas} de 3 vidas">${[0, 1, 2].map((i) => corazonVida(i < vidas)).join('')}</div>
  ${reto ? `<div style="${PILDORA}"><svg width="17" height="20" viewBox="0 0 17 20" aria-hidden="true"><circle cx="8.500" cy="5" r="4.500" fill="#FFC229"/><path d="M0 20C0 9 17 9 17 20z" fill="#FFC229"/></svg><span>${reto}</span></div>` : ''}
</div>`;

const fondoPared = (fiesta, w = W, h = H, mesa = h) => {
  const k = h / 127;
  return `<rect width="${w}" height="${h}" fill="url(#ePared)"/><rect width="${w}" height="${h}" fill="url(#eTal)"/><rect width="${w}" height="${mesa}" fill="url(#eLuz)"/>`;
};

// ------------------------------------------------------------- 1. partida

const cliente = (tipo, emo, dx, pedido) => ({ tipo, emo, dx, pedido });
const enSuPuntoChico = g(300, 172, 1, letrero(0, 0, '¡En su punto!', 19, '#FFF1A8', { giro: -4 }));
const monedasVolando = [[150, 60, 9], [205, 46, 8], [172, 84, 7]]
  .map(([x, y, r]) => g(x, y, 1, A.moneda(r)))
  .join('');

tablero('Partida', 'pa', 'La partida nueva', W, H,
  E.escena({
    clientes: [
      cliente('oficinista', 'feliz', 40, { capas: ['carne', 'lechuga', 'aguacate'], paciencia: 0.9 }),
      cliente('luchador', 'espera', 47, { capas: ['carne', 'carne'], extras: [['papas', false]], hecho: true, paciencia: 0.55 }),
      cliente('nina', 'feliz', 34, { capas: ['carne', 'mostaza'], extras: [['papas', true], ['horchata', false]], paciencia: 0.78 }),
      cliente('vip', 'enojo', 48, { capas: ['carne', 'aguacate', 'mostaza'], paciencia: 0.16 }),
    ],
    carnes: [['media', 0.55, 'verde'], ['lista', 1, 'oro'], ['lista', 1, 'verde'], null],
    platos: [
      { capas: ['carne', 'lechuga', 'aguacate'], cerrada: true, aro: 'listo' },
      { capas: ['carne', 'aguacate'], cerrada: false },
      { capas: [], cerrada: false, aro: 'elegido' },
      { capas: ['carne', 'mostaza'], cerrada: false },
    ],
    picos: 5,
    encima: letrero(716, 40, '¡Combo x3!', 27, '#FFC229', { giro: -4 }),
  }) + '\n' + hud({ tiempo: '0:38', monedas: '$146', avance: 52, estrellas: 1, vidas: 3, reto: '4/8' }));

// -------------------------------------------------------------- 2. fiesta

const dulce = (x, y, c, r, k = 1) =>
  g(x, y, k, `<path d="M-9 0L-18 -6.500L-16 0L-18 6.500zM9 0L18 -6.500L16 0L18 6.500z" fill="${c}" stroke="#4A1230" stroke-width="1.300" stroke-linejoin="round"/><ellipse rx="10" ry="7.500" fill="${c}" stroke="#4A1230" stroke-width="1.300"/><path d="M-3 -6.500Q1 0 -3 6.500M3.500 -6.500Q7.500 0 3.500 6.500" stroke="#FFF" stroke-width="2" fill="none" opacity=".85"/>`, r);
const DULCES = ['#FF5FA2', '#FFC229', '#2CC7BA', '#FF8A1F', '#9B5BD6', '#7BD14A'];

const pinataRota = () => {
  const c = ['#E4157A', '#FFC229', '#17B2A6', '#FF8A1F', '#7D3BB0', '#6CBF3A', '#E8412C'];
  let s = `<circle r="66" fill="url(#eFoco)"/>` + rayos(26, 60, 12, '#FFE27A', 0.75);
  c.forEach((k, i) => {
    const a = (i / 7) * Math.PI * 2 - 1.2;
    s += g(38 * Math.cos(a), 34 * Math.sin(a), 1, `<path d="M-9 11L0 -15L9 11z" fill="${k}" stroke="#4A1230" stroke-width="1.400" stroke-linejoin="round"/><path d="M-6 3H6M-4 -4H4" stroke="#FFF" stroke-width="2.200" opacity=".75"/>`, (i * 77) % 360);
  });
  [[0, -8, 0], [-14, 8, 40], [15, 10, -30], [2, 22, 80], [-4, -26, 120]].forEach(([x, y, r], i) => (s += dulce(x, y, DULCES[i], r, 0.85)));
  return s;
};
const lluvia = [[60, 188, 11], [170, 150, 9], [352, 196, 10], [365, 60, 8], [470, 172, 11], [586, 60, 9], [590, 186, 10], [742, 182, 9], [34, 300, 10], [170, 306, 9], [350, 300, 11], [578, 300, 9], [724, 306, 10], [812, 200, 8], [806, 330, 11], [724, 60, 9]]
  .map(([x, y, r]) => g(x, y, 1, A.moneda(r))).join('');
const caen = [[108, 296, 20], [238, 300, -30], [440, 298, 70], [520, 296, -15], [650, 298, 35], [716, 340, -50], [364, 360, 15], [176, 366, -20]]
  .map(([x, y, r], i) => dulce(x, y, DULCES[i % 6], r, 0.8)).join('');

tablero('Fiesta', 'fi', 'Hora de fiesta', W, H,
  E.escena({
    fiesta: true,
    clientes: ['senora', 'luchador', 'estudiante', 'vip'].map((t, i) => cliente(t, 'fiesta', [47, 58, 45, 48][i], { capas: [['carne', 'jitomate'], ['carne', 'carne'], ['carne', 'queso', 'lechuga'], ['carne', 'mostaza']][i], paciencia: 1 })),
    carnes: [['lista', 1, 'oro'], ['lista', 1, 'oro'], ['lista', 1, 'oro'], null],
    platos: [
      { capas: ['carne', 'jitomate'], cerrada: true, aro: 'listo' },
      { capas: ['carne', 'mostaza'], cerrada: true, aro: 'listo' },
      { capas: ['carne'], cerrada: false },
      { capas: ['carne', 'queso', 'lechuga'], cerrada: true, aro: 'listo' },
    ],
    aguasN: [1, 1],
    encima: E.confeti(90) + g(778, 236, 0.95, pinataRota()) + caen + lluvia,
  }) +
  `\n<div style="position:absolute;left:30px;right:30px;top:5px;display:flex;align-items:center;gap:7px">
  <button type="button" aria-label="Pausa" style="width:44px;height:44px;border-radius:50%;background:#4B1766;border:2px solid #F7DDA6;display:flex;align-items:center;justify-content:center;flex-shrink:0"><svg width="14" height="16" viewBox="0 0 14 16" aria-hidden="true"><rect x="1" y="1" width="4.500" height="14" rx="1.800" fill="#FFFFFF"/><rect x="8.500" y="1" width="4.500" height="14" rx="1.800" fill="#FFFFFF"/></svg></button>
  <div style="${PILDORA}"><span>0:21</span></div>
  <div style="${PILDORA};padding:0 14px 0 6px"><svg width="28" height="28" viewBox="-14 -14 28 28" aria-hidden="true">${A.moneda(12)}</svg><span>$312</span></div>
  <div style="flex-grow:1;height:42px;box-sizing:border-box;border-radius:21px;background:#E4157A;border:3px solid #FFE27A;display:flex;align-items:center;gap:14px;padding:0 18px;color:#FFFFFF;font-family:'Lilita One',sans-serif"><span style="font-size:24px;white-space:nowrap">¡Hora de fiesta!</span><div style="flex-grow:1;height:14px;border-radius:7px;background:#7A0B40"><div style="width:68%;height:14px;border-radius:7px;background:#FFD53D"></div></div><span style="font-size:19px;white-space:nowrap">4 s</span></div>
  <div style="${PILDORA};background:#FFC229;border-color:#FFF6D8;color:#4A1206">Monedas x2</div>
</div>`);

// -------------------------------------------------------- 3. en su punto

const parrillaLarga = () => {
  let s = sombra(W / 2, 270, 430, 16) +
    `<path d="M34 96H810L836 256H8z" fill="url(#eAcero)" stroke="#4B5C66" stroke-width="2.200" stroke-linejoin="round"/><path d="M46 106H798L820 246H24z" fill="url(#eBrasa)" stroke="#2A0D08" stroke-width="2"/>`;
  for (let i = 0; i <= 26; i++) {
    const a = 46 + i * 28.92, b = 24 + i * 30.62;
    s += `<path d="M${f(a)} 106L${f(b)} 246" stroke="#1B0E0A" stroke-width="6"/><path d="M${f(a - 1.600)} 107L${f(b - 1.800)} 245" stroke="#B7A79C" stroke-width="1.400" opacity=".7"/>`;
  }
  return s;
};
const COL = [118, 356, 588, 746];
const paso = (x, k, estado, p, tono) =>
  sombra(x, 192, 38 * k, 15 * k, 0.9) + g(x, 180, k, A.aro(p, tono, 36, 18) + g(0, -3, 1, A.carne(estado, 27)));

tablero('EnSuPunto', 'ep', '¡En su punto!', W, H,
  svg(W, H,
    `<defs>${E.defsEscena(false)}</defs>` + fondoPared(false, W, H, 270) + barraOscura(274, 116) + parrillaLarga() +
    `<ellipse cx="${COL[1]}" cy="178" rx="170" ry="104" fill="url(#gOro)"/>` + g(COL[1], 178, 1, rayos(74, 116, 16, '#FFE27A', 0.55)) +
    paso(COL[0], 1.35, 'media', 0.62, 'verde') + paso(COL[1], 2.2, 'lista', 1, 'oro') + paso(COL[2], 1.35, 'lista', 1, 'verde') + paso(COL[3], 1.35, 'lista', 0.45, 'naranja') +
    [[248, 118, 13], [462, 108, 16], [474, 222, 11], [240, 226, 10], [356, 92, 9]].map(([x, y, r]) => g(x, y, 1, destello(r, '#FFF6C2'))).join('') +
    `<path d="M196 178h26M208 170l16 8l-16 8" stroke="#FFF1D6" stroke-width="5" fill="none" stroke-linecap="round" stroke-linejoin="round" opacity=".9"/>` +
    `<path d="M496 178h20M502 170l16 8l-16 8" stroke="#FFF1D6" stroke-width="5" fill="none" stroke-linecap="round" stroke-linejoin="round" opacity=".9"/><path d="M656 178h16M660 171l13 7l-13 7" stroke="#FFF1D6" stroke-width="5" fill="none" stroke-linecap="round" stroke-linejoin="round" opacity=".9"/>` +
    letrero(COL[1], 62, '¡En su punto!', 42, '#FFD53D', { giro: -3 }) +
    g(492, 78, 1, A.moneda(15)) + letrero(528, 86, '+$5', 25, '#FFF6D8', { ancla: 'middle', giro: 4 }),
    'La carne en cuatro momentos: se dora, en su punto, lista y se quema') +
  `\n${[
    [COL[0], 'Se dora', '0 a 3.5 s', 'El aro verde se va cerrando.', 150],
    [COL[1], 'En su punto', '3.5 a 4.5 s', 'Tócala aquí: propina extra y 2 picos de la piñata.', 250],
    [COL[2], 'Lista', '4.5 a 7.5 s', 'Vale lo normal y 1 pico.', 130],
    [COL[3], 'Se quema', 'desde 7.5 s', 'El aro naranja se vacía.', 130],
  ].map(([x, t, s, d, w], i) => `<div style="position:absolute;left:${x - w / 2}px;width:${w}px;top:290px;display:flex;flex-direction:column;align-items:center;gap:2px;text-align:center;color:#FFFFFF"><span style="font-family:'Lilita One',sans-serif;font-size:${i === 1 ? 26 : 21}px;color:${i === 1 ? '#FFE27A' : '#FFFFFF'}">${t}</span><span style="font-size:15px;font-weight:700;color:#FFE9C4">${s}</span><span style="font-size:15px;font-weight:600;line-height:1.200;text-wrap:balance">${d}</span></div>`).join('\n')}`);

// ----------------------------------------------------- 4. combo y piñata

const PX = [84, 236, 392, 562, 742];
tablero('Pinata', 'pi', 'El combo llena la piñata', W, H,
  svg(W, H,
    `<defs>${E.defsEscena(false)}</defs>` + fondoPared(false, W, 236, 236) + barraOscura(236, 154) +
    `<rect width="${W}" height="13" fill="#E0A060"/><rect y="13" width="${W}" height="6" fill="#1A0A05" opacity=".25"/>` +
    [...PX.slice(0, 3)].map((x) => `<path d="M${x} 13V40" stroke="#F3E2C0" stroke-width="1.800"/>`).join('') + [0, 3, 5].map((n, i) => g(PX[i], 100, 0.98, E.pinata(n))).join('') + g(PX[3], 104, 1.2, E.pinata(7)) + g(PX[4], 100, 1.05, pinataRota()) +
    [160, 314, 470, 656].map((x) => `<path d="M${x - 9} 100h14M${x - 1} 92.500l9 7.500l-9 7.500" stroke="#FFF1D6" stroke-width="4.500" fill="none" stroke-linecap="round" stroke-linejoin="round" opacity=".85"/>`).join('') +
    letrero(116, 294, 'x2', 34, '#FFF1D6', { giro: -4 }) + letrero(252, 293, 'x3', 46, '#FFC229', { giro: -4 }) + letrero(412, 292, 'x4', 60, '#FF8A1F', { giro: -4, borde: '#4A1206' }) +
    `<ellipse cx="620" cy="280" rx="160" ry="56" fill="url(#gOro)" opacity=".8"/>` + letrero(620, 294, '¡x5!', 68, '#FF4FA3', { giro: -4, borde: '#4A0A2A' }) + [[520, 252, 10], [722, 250, 13], [734, 304, 8]].map(([x, y, r]) => g(x, y, 1, destello(r, '#FFF6C2'))).join(''),
    'La piñata se llena de cero a siete picos y se rompe; abajo, el combo crece de x2 a x5') +
  `\n${[
    [PX[0], 'Vacía', '', 120], [PX[1], '3 picos', '', 120], [PX[2], '5 picos', '', 120],
    [PX[3], '¡Llena!', 'Tócala cuando quieras', 170], [PX[4], 'Hora de fiesta', '6 segundos', 160],
  ].map(([x, t, d, w]) => `<div style="position:absolute;left:${x - w / 2}px;width:${w}px;top:178px;display:flex;flex-direction:column;align-items:center;gap:1px;color:#FFFFFF;text-align:center"><span style="font-family:'Lilita One',sans-serif;font-size:19px">${t}</span>${d ? `<span style="font-size:15px;font-weight:600;color:#FFE9C4">${d}</span>` : ''}</div>`).join('\n')}
<div style="position:absolute;left:40px;right:40px;top:334px;display:flex;justify-content:space-between;gap:40px;text-wrap:balance;color:#FFFFFF;font-size:16px;font-weight:600;line-height:1.250"><span style="flex:1 1 0">Cada entrega prende 1 pico; con carne en su punto, prende 2.</span><span style="flex:1 1 0">El combo suena un tono más arriba en cada entrega y su letrero crece.</span></div>`);

// ------------------------------------------------------------ 5. clientes

const TIPOS = [['oficinista', 'Oficinista'], ['senora', 'Señora del mercado'], ['estudiante', 'Estudiante'], ['abuelito', 'Abuelito'], ['luchador', 'Luchador'], ['nina', 'Niña'], ['turista', 'Turista'], ['vip', 'VIP']];
const EMOS = [['feliz', 'Recién llega'], ['espera', 'Se impacienta'], ['enojo', 'Furioso'], ['muerde', 'Recibe su comida'], ['fiesta', 'Hora de fiesta']];
{
  const w = 1190, h = 720, x0 = 176, dx = 126, y0 = 160, dy = 134;
  const cx = (i) => x0 + 40 + i * dx;
  let s = `<defs>${E.defsEscena(false)}<linearGradient id="fClientes" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#BDE7E3"/><stop offset="1" stop-color="#FFE9C2"/></linearGradient></defs><rect width="${w}" height="${h}" fill="url(#fClientes)"/>`;
  EMOS.forEach(([e], j) => {
    const y = y0 + j * dy;
    if (e === 'fiesta') s += `<rect y="${y - dy + 14}" width="${w}" height="${dy}" fill="#7A2484"/>`;
    TIPOS.forEach(([t], i) => (s += g(cx(i), y, 1, P.cliente(t, e).detras)));
    s += `<rect y="${y}" width="${w}" height="14" fill="url(#eBarra)"/><path d="M0 ${y + 1.200}H${w}" stroke="#FFF1D6" stroke-width="1.800"/>`;
    TIPOS.forEach(([t], i) => (s += g(cx(i), y, 1, P.cliente(t, e).manos)));
  });
  s += `<rect y="${y0 + 4 * dy + 14}" width="${w}" height="${h}" fill="#8E4E22"/>`;
  tablero('Clientes', 'cl', 'Clientes con vida', w, h,
    svg(w, h, s, 'Los ocho clientes con cinco expresiones cada uno') +
    `\n${TIPOS.map(([, n], i) => `<div style="position:absolute;left:${cx(i) - 62}px;width:124px;top:12px;text-align:center;font-family:'Lilita One',sans-serif;font-size:17px;line-height:1.050">${n}</div>`).join('\n')}\n${EMOS.map(([e, n], j) => `<div style="position:absolute;left:18px;width:118px;top:${y0 + j * dy - 66}px;font-weight:700;font-size:17px;line-height:1.150;color:${e === 'fiesta' ? '#FFFFFF' : '#3B1F14'}">${n}</div>`).join('\n')}`);
}

// ------------------------------------------------------------ 6. pruébalo

{
  const K = 2.05, X0 = 34, Y0 = 60;
  const gentePrueba = ['oficinista', 'nina', 'luchador', 'senora', 'abuelito', 'vip'];
  const EMO3 = [['feliz', 'f'], ['muerde', 'm'], ['fiesta', 'p']];
  const plancha = E.plancha(0, 0, []);
  const fondo = (fi) =>
    `<rect width="${W}" height="${H}" fill="url(#ePared${fi})"/><rect width="${W}" height="${H}" fill="url(#eTal${fi})"/><rect width="${W}" height="300" fill="url(#eLuz${fi})"/>`;
  const sufijo = (html, k) => html.replace(/\bid="(\w+)"/g, `id="$1${k}"`);
  const ventana = (fi) => `<g transform="translate(404 48)"><clipPath id="cVen${fi}"><rect width="270" height="150" rx="14"/></clipPath><g clip-path="url(#cVen${fi})"><g transform="translate(-300 0)">${fi ? E.calle(true).replaceAll('url(#eCielo)', 'url(#eCieloF)') : E.calle(false)}</g>${fi ? `<g transform="translate(-286 0)">${E.guirnalda(14, 8, 22, 1)}${E.focos(40, 8, 13)}</g>` : ''}</g></g>`;
  const defsF = E.defsEscena(true).match(/<(linearGradient|radialGradient|pattern) id="(eCielo|ePared|eLuz|eTal)".*?<\/\1>/g).join('');
  const defsCuerpo = `<defs>${E.defsEscena(false)}${sufijo(defsF, 'F')}</defs>`;

  const carneEn = (e) => g(0, -3, 1, A.carne(e, 27));
  const anillo = 'M0 -16.5A33 16.5 0 1 1 -0.01 -16.5';
  const LARGO = 160;
  const lugarSvg = `<svg width="152" height="104" viewBox="-37 -25 74 50.600" aria-hidden="true" style="display:block;overflow:visible">
<sc-if value="{{ l.oro }}" hint-placeholder-val="{{ false }}"><ellipse cy="2" rx="50" ry="32" fill="url(#gOro)"></ellipse></sc-if>
<sc-if value="{{ l.hay }}" hint-placeholder-val="{{ true }}"><ellipse cy="9" rx="37" ry="12" fill="url(#gSombra)"></ellipse><path d="${anillo}" fill="none" stroke="#1A0A05" stroke-width="6.500" opacity=".5"></path></sc-if>
<sc-if value="{{ l.dorando }}" hint-placeholder-val="{{ true }}"><path d="${anillo}" fill="none" stroke="#8EE04A" stroke-width="4.200" stroke-linecap="round" stroke-dasharray="${LARGO}" stroke-dashoffset="0" style="animation:aro {{ l.dura }}s linear both"></path></sc-if>
<sc-if value="{{ l.oro }}" hint-placeholder-val="{{ false }}"><path d="${anillo}" fill="none" stroke="#FFD53D" stroke-width="5"></path></sc-if>
<sc-if value="{{ l.lista }}" hint-placeholder-val="{{ false }}"><path d="${anillo}" fill="none" stroke="#8EE04A" stroke-width="4.200"></path></sc-if>
<sc-if value="{{ l.quemandose }}" hint-placeholder-val="{{ false }}"><path d="${anillo}" fill="none" stroke="#FF7A1F" stroke-width="4.600" stroke-linecap="round" stroke-dasharray="${LARGO}" stroke-dashoffset="0" style="animation:vacia 3s linear both"></path></sc-if>
<sc-if value="{{ l.cruda }}" hint-placeholder-val="{{ true }}"><g style="animation:cae .22s ease-out">${carneEn('cruda')}</g></sc-if>
<sc-if value="{{ l.media }}" hint-placeholder-val="{{ false }}">${carneEn('media')}</sc-if>
<sc-if value="{{ l.dorada }}" hint-placeholder-val="{{ false }}">${carneEn('lista')}</sc-if>
<sc-if value="{{ l.quemada }}" hint-placeholder-val="{{ false }}">${carneEn('quemada')}</sc-if>
</svg>`;

  const cerrar = (s) => s.replace(/<(ellipse|path|circle|rect|stop)((?:\s[^<>]*?)?)\/>/g, '<$1$2></$1>');
  const quien = gentePrueba.map((t, i) => EMO3.map(([e, k]) => {
    const c = P.cliente(t, e);
    return `<sc-if value="{{ q${i}${k} }}" hint-placeholder-val="{{ ${i === 0 && k === 'f'} }}"><g transform="scale(1.120)">${c.detras}</g></sc-if>`;
  }).join('\n')).join('\n');
  const manos = gentePrueba.map((t, i) => `<sc-if value="{{ q${i}f }}" hint-placeholder-val="{{ ${i === 0} }}"><g transform="scale(1.120)">${P.cliente(t, 'feliz').manos}</g></sc-if>`).join('\n');

  const pin = E.pinata(0);
  const colores = E.pinata(7);
  // Un pico prendido por capa, encima de la piñata gris.
  const picosOn = colores.match(/<g transform="translate\(0 0\)[^>]*>.*?<\/g>/g).slice(0, 7);
  const centro = colores.slice(colores.indexOf('<circle r="17"')).split('<g transform')[0];

  const css = `@keyframes aro{from{stroke-dashoffset:${LARGO}}to{stroke-dashoffset:0}}
@keyframes vacia{from{stroke-dashoffset:0}to{stroke-dashoffset:${LARGO}}}
@keyframes cae{from{transform:translateY(-14px) scale(1.150)}to{transform:none}}
@keyframes flotaA{0%{transform:translateY(8px) scale(.5);opacity:0}18%{transform:translateY(0) scale(1.150);opacity:1}30%{transform:scale(1)}75%{opacity:1}100%{transform:translateY(-34px);opacity:0}}
@keyframes flotaB{0%{transform:translateY(8px) scale(.5);opacity:0}18%{transform:translateY(0) scale(1.150);opacity:1}30%{transform:scale(1)}75%{opacity:1}100%{transform:translateY(-34px);opacity:0}}
@keyframes estallaA{0%{transform:scale(.3);opacity:1}100%{transform:scale(1.350);opacity:0}}
@keyframes estallaB{0%{transform:scale(.3);opacity:1}100%{transform:scale(1.350);opacity:0}}
@keyframes entraA{from{transform:translateX(120px)}to{transform:none}}
@keyframes entraB{from{transform:translateX(120px)}to{transform:none}}
@keyframes comboA{0%{transform:scale(1.600) rotate(-9deg)}60%{transform:scale(.940) rotate(-3deg)}100%{transform:rotate(-4deg)}}
@keyframes comboB{0%{transform:scale(1.600) rotate(-9deg)}60%{transform:scale(.940) rotate(-3deg)}100%{transform:rotate(-4deg)}}
@keyframes mece{0%,100%{transform:rotate(-7deg)}50%{transform:rotate(7deg)}}
@keyframes baila{0%,100%{transform:translateY(0) rotate(-3deg)}50%{transform:translateY(-7px) rotate(3deg)}}
@keyframes cuenta{from{width:100%}to{width:0%}}
@keyframes papelito{from{transform:translateY(-420px) rotate(0)}to{transform:translateY(0) rotate(200deg)}}
.lugar{background:none;border:0;position:absolute;width:152px;height:104px;border-radius:52px;-webkit-tap-highlight-color:transparent;touch-action:manipulation}
button:focus-visible{outline:4px solid #FFFFFF;outline-offset:2px}
@media (prefers-reduced-motion:reduce){*{animation-duration:.01s!important;animation-iteration-count:1!important}}
`;

  const cuerpo = `
${svg(W, H, defsCuerpo + fondo('') + ventana(''), '')}
<div aria-hidden="true" style="position:absolute;inset:0;opacity:{{ fiestaOp }};transition:opacity .35s">${svg(W, H, fondo('F') + ventana('F'), '')}</div>
<div style="position:absolute;left:404px;top:48px;width:270px;height:164px;overflow:hidden;border-radius:14px 14px 0 0"><svg width="270" height="164" viewBox="0 0 270 164" role="img" aria-label="Cliente en la ventanilla" style="position:absolute;left:0;top:0"><g transform="translate(135 150)"><g style="animation:{{ entra }} .35s ease-out"><g style="animation:{{ baile }}">
${cerrar(quien)}
</g></g></g></svg></div>
${svg(W, H,
    `<rect x="396" y="196" width="286" height="16" rx="6" fill="url(#eBarra)"/><path d="M402 198H676" stroke="#FFF1D6" stroke-width="1.800"/>` +
    `<path d="M398 200V62a20 20 0 0 1 20 -20H660a20 20 0 0 1 20 20V200" fill="none" stroke="url(#eMarco)" stroke-width="13"/>` +
    barraOscura(300, 90) + g(X0, Y0, K, plancha) +
    sombra(210, 381, 190, 9, 0.8), '')}
<svg width="270" height="40" viewBox="0 0 270 40" aria-hidden="true" style="position:absolute;left:404px;top:184px;overflow:hidden"><g transform="translate(135 14)"><g style="animation:{{ entra }} .35s ease-out">
${cerrar(manos)}
</g></g></svg>
<sc-for list="{{ lugares }}" as="l" hint-placeholder-count="4"><button type="button" class="lugar" aria-label="{{ l.etiqueta }}" onClick="{{ l.tocar }}" style="left:{{ l.x }}px;top:{{ l.y }}px">
${cerrar(lugarSvg)}
</button></sc-for>
<button type="button" onClick="{{ poner }}" aria-label="Poner una carne cruda en la plancha" style="position:absolute;left:52px;top:322px;width:316px;height:60px;border-radius:16px;border:2px solid #4B5C66;background:#DCE5E9;overflow:hidden;display:flex;align-items:center;justify-content:center;gap:16px;color:#3B1F14"><svg width="130" height="52" viewBox="-65 -28 130 52" aria-hidden="true">${cerrar(g(-30, -4, 1, A.carne('cruda', 27)) + g(30, -4, 1, A.carne('cruda', 27)) + g(0, 3, 1, A.carne('cruda', 27)))}</svg><span style="font-family:'Lilita One',sans-serif;font-size:20px">Carne cruda</span></button>

<button type="button" onClick="{{ romper }}" aria-label="{{ etiquetaPinata }}" style="position:absolute;left:692px;top:84px;width:148px;height:148px;border-radius:50%;border:0;background:none"><svg width="148" height="148" viewBox="-56 -56 112 112" aria-hidden="true" style="overflow:visible;display:block"><g style="animation:{{ mece }}">
<g opacity="{{ halo }}"><circle r="62" fill="url(#eFoco)"></circle></g>
${cerrar(pin.replace(/^<path d="M0 -80V-20"[^>]*>/, '<path d="M0 -120V-20" stroke="#F3E2C0" stroke-width="1.800"/>'))}
${picosOn.map((p, i) => `<g opacity="{{ p${i} }}">${cerrar(p)}</g>`).join('\n')}
<g opacity="{{ p0 }}">${cerrar(centro)}</g>
</g></svg></button>

<div style="position:absolute;left:30px;right:30px;top:5px;display:flex;align-items:center;gap:8px">
  <div style="${PILDORA};padding:0 16px 0 6px"><svg width="28" height="28" viewBox="-14 -14 28 28" aria-hidden="true">${cerrar(A.moneda(12))}</svg><span aria-live="polite">{{ monedas }}</span></div>
  <sc-if value="{{ enFiesta }}" hint-placeholder-val="{{ false }}"><div style="order:2;width:360px;height:40px;box-sizing:border-box;border-radius:20px;background:#E4157A;border:3px solid #FFE27A;display:flex;align-items:center;gap:12px;padding:0 16px;color:#FFFFFF;font-family:'Lilita One',sans-serif;font-size:21px"><span style="white-space:nowrap">¡Hora de fiesta!</span><div style="flex-grow:1;height:12px;border-radius:6px;background:#7A0B40"><div style="width:100%;height:12px;border-radius:6px;background:#FFD53D;animation:cuenta 6s linear both"></div></div><span>x2</span></div></sc-if>
  <button type="button" onClick="{{ sonar }}" style="order:1;height:44px;border-radius:22px;background:#4B1766;border:2px solid #F7DDA6;color:#FFFFFF;font-family:'Lilita One',sans-serif;font-size:16px;padding:0 16px">{{ textoSonido }}</button>
</div>

<sc-if value="{{ hayCombo }}" hint-placeholder-val="{{ false }}"><div style="position:absolute;left:252px;top:0;width:170px;height:56px;display:flex;align-items:center;justify-content:center"><div style="animation:{{ comboAnim }} .35s ease-out both;font-family:'Lilita One',sans-serif;font-size:{{ comboTam }}px;color:{{ comboColor }};-webkit-text-stroke:7px #4A1206;paint-order:stroke fill;white-space:nowrap">{{ combo }}</div></div></sc-if>

<sc-for list="{{ lugares }}" as="l" hint-placeholder-count="4"><div style="position:absolute;left:{{ l.x }}px;top:{{ l.y }}px;width:152px;height:104px;pointer-events:none">
<sc-if value="{{ l.estalla }}" hint-placeholder-val="{{ false }}"><svg width="260" height="190" viewBox="-130 -95 260 190" aria-hidden="true" style="position:absolute;left:-54px;top:-43px;animation:{{ l.estallaAnim }} .55s ease-out both">${cerrar(rayos(66, 122, 14, '#FFE27A', 0.9) + rayos(44, 84, 14, '#FFFFFF', 0.9))}</svg></sc-if>
<sc-if value="{{ l.aviso }}" hint-placeholder-val="{{ false }}"><div style="position:absolute;left:-40px;right:-40px;top:-6px;text-align:center;animation:{{ l.avisoAnim }} 1.100s ease-out both;font-family:'Lilita One',sans-serif;font-size:{{ l.avisoTam }}px;line-height:1;color:{{ l.avisoColor }};-webkit-text-stroke:6px #4A1206;paint-order:stroke fill;white-space:pre-line">{{ l.aviso }}</div></sc-if>
</div></sc-for>

<sc-if value="{{ enFiesta }}" hint-placeholder-val="{{ false }}"><svg width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" aria-hidden="true" style="position:absolute;left:0;top:0;pointer-events:none;animation:papelito 1.200s ease-out both">${cerrar(E.confeti(46, 11))}</svg></sc-if>

<div style="position:absolute;left:404px;width:408px;top:300px;height:82px;display:flex;flex-direction:column;justify-content:center;gap:3px;color:#FFFFFF" aria-live="polite"><span style="font-family:'Lilita One',sans-serif;font-size:23px;line-height:1.100">{{ ayuda }}</span><span style="font-size:16px;font-weight:600;line-height:1.200;color:#FFF1D6">{{ detalle }}</span></div>`;

  const script = `class Component extends DCLogic {
  constructor(props) {
    super(props);
    this.relojes = {};
    this.fin = null;
    this.ultima = 0;
    this.state = {
      lugares: [0, 1, 2, 3].map(() => ({ fase: 'vacio', dura: 3.5, aviso: '', tam: 24, color: '#FFFFFF', par: false, estalla: false })),
      monedas: 0, picos: 0, combo: 0, comboPar: false, fiesta: false,
      cliente: 0, muerde: false, entra: false, sonido: true, perfectas: 0, puestas: 0,
    };
  }
  componentWillUnmount() {
    Object.values(this.relojes).forEach((r) => r.forEach(clearTimeout));
    clearTimeout(this.fin);
    clearTimeout(this.come);
  }
  nota(hz, dura, cuando = 0, tipo = 'triangle', vol = 0.16) {
    if (!this.state.sonido) return;
    try {
      this.audio = this.audio || new (window.AudioContext || window.webkitAudioContext)();
      const a = this.audio, o = a.createOscillator(), v = a.createGain(), t = a.currentTime + cuando;
      o.type = tipo;
      o.frequency.value = hz;
      v.gain.setValueAtTime(vol, t);
      v.gain.exponentialRampToValueAtTime(0.001, t + dura);
      o.connect(v);
      v.connect(a.destination);
      o.start(t);
      o.stop(t + dura);
    } catch (e) {
      this.audio = null;
    }
  }
  escala(n) {
    const pasos = [0, 2, 4, 7, 9];
    return 392 * Math.pow(2, (pasos[n % 5] + 12 * Math.floor(Math.min(n, 9) / 5)) / 12);
  }
  cambiar(i, datos) {
    this.setState((s) => ({ lugares: s.lugares.map((l, j) => (j === i ? { ...l, ...datos } : l)) }));
  }
  limpiar(i) {
    (this.relojes[i] || []).forEach(clearTimeout);
    this.relojes[i] = [];
  }
  poner() {
    const i = this.state.lugares.findIndex((l) => l.fase === 'vacio');
    if (i < 0) return;
    this.limpiar(i);
    this.nota(150, 0.12, 0, 'sine', 0.2);
    const k = this.state.fiesta ? 0.1 : 1;
    this.setState((s) => ({ puestas: s.puestas + 1 }));
    this.cambiar(i, { fase: 'cruda', dura: 3.5 * k, aviso: '', estalla: false });
    const pasos = [[1.6, 'media'], [3.5, 'oro'], [4.6, 'lista'], [7.5, 'quemandose'], [10.5, 'quemada']];
    this.relojes[i] = pasos.map(([t, fase]) => setTimeout(() => {
      if (this.state.fiesta && ['lista', 'quemandose', 'quemada'].includes(fase)) return;
      this.cambiar(i, { fase });
      if (fase === 'oro') this.nota(1175, 0.12, 0, 'sine', 0.1);
      if (fase === 'quemada') this.setState({ combo: 0 });
    }, 1000 * (t <= 3.5 ? t * k : 3.5 * k + (t - 3.5))));
  }
  avisar(i, texto, tam, color, estalla) {
    this.setState((s) => ({ lugares: s.lugares.map((l, j) => (j === i ? { ...l, aviso: texto, tam, color, estalla, par: !l.par } : l)) }));
  }
  tocar(i) {
    const s = this.state, fase = s.lugares[i].fase;
    if (fase === 'vacio') return this.poner();
    if (fase === 'cruda' || fase === 'media') {
      this.nota(180, 0.09, 0, 'square', 0.05);
      return this.avisar(i, 'Todavía no', 21, '#FFF1D6', false);
    }
    this.limpiar(i);
    this.cambiar(i, { fase: 'vacio' });
    if (fase === 'quemada') {
      this.nota(110, 0.3, 0, 'sawtooth', 0.08);
      this.setState({ combo: 0 });
      return this.avisar(i, 'Se quemó', 23, '#FF9A5C', false);
    }
    const ahora = Date.now();
    const combo = ahora - this.ultima < 6000 ? s.combo + 1 : 1;
    this.ultima = ahora;
    const perfecta = fase === 'oro';
    const pago = (24 + (perfecta ? 5 : 0) + 6 * (Math.min(combo, 3) - 1)) * (s.fiesta ? 2 : 1);
    const base = this.escala(combo - 1);
    this.nota(base, 0.22);
    if (perfecta) {
      this.nota(base * 1.26, 0.22, 0.07);
      this.nota(base * 1.5, 0.34, 0.14);
    }
    this.avisar(i, perfecta ? '¡En su punto!\\n+$' + pago : '+$' + pago, perfecta ? 27 : 25, perfecta ? '#FFD53D' : '#FFFFFF', perfecta);
    const llenaba = s.picos < 7;
    const picos = s.fiesta ? 0 : Math.min(7, s.picos + (perfecta ? 2 : 1));
    if (llenaba && picos === 7) [0, 0.1, 0.2, 0.3].forEach((t, k) => this.nota([523, 659, 784, 1047][k], 0.3, 0.3 + t));
    this.setState({ monedas: s.monedas + pago, combo, comboPar: !s.comboPar, picos, muerde: true, perfectas: s.perfectas + (perfecta ? 1 : 0) });
    clearTimeout(this.come);
    this.come = setTimeout(() => this.setState((e) => ({ muerde: false, cliente: (e.cliente + 1) % ${gentePrueba.length}, entra: !e.entra })), 850);
  }
  romper() {
    if (this.state.picos < 7 || this.state.fiesta) return;
    [523, 659, 784, 1047, 1319].forEach((h, k) => this.nota(h, 0.35, k * 0.08, 'triangle', 0.18));
    this.setState((s) => ({ fiesta: true, picos: 0, lugares: s.lugares.map((l) => (l.fase === 'vacio' ? l : { ...l, fase: 'oro' })) }));
    [0, 1, 2, 3].forEach((i) => this.limpiar(i));
    this.fin = setTimeout(() => {
      this.setState({ fiesta: false });
      [0, 1, 2, 3].forEach((i) => {
        if (this.state.lugares[i].fase === 'oro') this.cambiar(i, { fase: 'lista' });
      });
    }, 6000);
  }
  renderVals() {
    const s = this.state, x = [${E.LUGARES.map(([a]) => Math.round(X0 + a * K - 76)).join(', ')}], y = [${E.LUGARES.map(([, b]) => Math.round(Y0 + b * K - 52)).join(', ')}];
    const nombre = { vacio: 'Lugar libre', cruda: 'Carne cruda', media: 'Carne dorándose', oro: 'Carne en su punto', lista: 'Carne lista', quemandose: 'Carne quemándose', quemada: 'Carne quemada' };
    const llena = s.picos >= 7;
    let ayuda = 'Toca la carne cruda', detalle = 'Pon dos o tres a la vez para hacer combo.';
    if (s.puestas > 0) { ayuda = 'Sácala cuando el aro sea dorado'; detalle = 'Tienes un segundo para que quede en su punto.'; }
    if (s.perfectas > 0) { ayuda = 'Llena los siete picos de la piñata'; detalle = 'En su punto prende 2. Lista, 1.'; }
    if (llena) { ayuda = '¡Pégale a la piñata!'; detalle = 'Tú eliges cuándo: conviene con la plancha llena.'; }
    if (s.fiesta) { ayuda = '¡Todo sale al instante!'; detalle = 'Pon y saca carne sin parar: pagan doble.'; }
    const v = {
      lugares: s.lugares.map((l, i) => ({
        x: x[i], y: y[i], dura: l.dura, etiqueta: nombre[l.fase], tocar: () => this.tocar(i),
        hay: l.fase !== 'vacio', dorando: l.fase === 'cruda' || l.fase === 'media',
        cruda: l.fase === 'cruda', media: l.fase === 'media', oro: l.fase === 'oro', lista: l.fase === 'lista',
        quemandose: l.fase === 'quemandose', quemada: l.fase === 'quemada', dorada: ['oro', 'lista', 'quemandose'].includes(l.fase),
        aviso: l.aviso, avisoTam: l.tam, avisoColor: l.color, avisoAnim: l.par ? 'flotaA' : 'flotaB',
        estalla: l.estalla, estallaAnim: l.par ? 'estallaA' : 'estallaB',
      })),
      poner: () => this.poner(), romper: () => this.romper(),
      sonar: () => this.setState({ sonido: !s.sonido }), textoSonido: s.sonido ? 'Sonido: sí' : 'Sonido: no',
      monedas: '$' + s.monedas, enFiesta: s.fiesta, fiestaOp: s.fiesta ? 1 : 0,
      hayCombo: s.combo > 1 && !s.fiesta, combo: '¡Combo x' + s.combo + '!', comboAnim: s.comboPar ? 'comboA' : 'comboB',
      comboTam: Math.min(30, 20 + s.combo * 2), comboColor: ['#FFF1D6', '#FFF1D6', '#FFF1D6', '#FFC229', '#FF9A3D'][s.combo] || '#FF6FB5',
      entra: s.entra ? 'entraA' : 'entraB', baile: s.fiesta ? 'baila .45s ease-in-out infinite' : 'none',
      halo: llena ? 1 : 0, mece: llena ? 'mece .8s ease-in-out infinite' : 'none',
      etiquetaPinata: llena ? 'Romper la piñata' : 'Piñata: ' + s.picos + ' de 7 picos',
      ayuda, detalle,
    };
    for (let i = 0; i < 7; i++) v['p' + i] = i < s.picos ? 1 : 0;
    for (let i = 0; i < ${gentePrueba.length}; i++) {
      const yo = s.cliente === i;
      v['q' + i + 'm'] = yo && s.muerde;
      v['q' + i + 'p'] = yo && !s.muerde && s.fiesta;
      v['q' + i + 'f'] = yo && !s.muerde && !s.fiesta;
    }
    return v;
  }
}`;
  tablero('Pruebalo', 'pr', 'Pruébalo: en su punto, combo y fiesta', W, H, cuerpo, { css, script });
}

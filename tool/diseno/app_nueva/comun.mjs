import { writeFileSync } from 'fs';
import * as A from './arte.mjs';
import * as P from './gente.mjs';
import * as E from './escena.mjs';
import { defsChef, chef, retrato } from './chef.mjs';
import { defsTruck, truck } from './truck.mjs';
import { g, lin, rad, sombra, destello } from './arte.mjs';
export { A, P, E, g, lin, rad, sombra, destello, chef, retrato, truck, defsTruck, defsChef };
export const f = (v) => Number(v.toFixed(1));
export const W = 844, H = 390;

const conIds = (html, k) => html.replace(/\bid="([A-Za-z]\w*)"/g, `id="$1_${k}"`).replace(/url\(#([A-Za-z]\w*)\)/g, `url(#$1_${k})`);
/// Solo los degradados que el dibujo usa.
export const soloUsados = (defs, cuerpo) => {
  const usados = new Set([...cuerpo.matchAll(/url\(#(\w+)\)/g)].map((m) => m[1]));
  return [...defs.matchAll(/<(linearGradient|radialGradient|clipPath|pattern)\b[^>]*\bid="(\w+)"[\s\S]*?<\/\1>/g)].filter((m) => usados.has(m[2])).map((m) => m[0]).join('');
};
export const DEFS = (p, fiesta = false) => A.defsComida + P.defsGente + defsChef + defsTruck(p) + E.defsEscena(fiesta).replace(A.defsComida, '').replace(P.defsGente, '') + defsLugar;

export const defsLugar = [
  lin('lCielo', 0, 0, 0, 1, [0, '#3FB4D6'], [0.42, '#A5DDE0'], [0.72, '#FFE3AE'], [1, '#FFC98A']),
  lin('lNoche', 0, 0, 0, 1, [0, '#1B1046'], [0.5, '#5B2380'], [1, '#D7517F']),
  rad('lSol', 0.5, 0.5, 0.5, [0, '#FFFBE0', 1], [0.25, '#FFEBA6', 0.7], [1, '#FFE3A0', 0]),
  lin('lCalle', 0, 0, 0, 1, [0, '#B79A8C'], [1, '#8D7280']),
  lin('lBanq', 0, 0, 0, 1, [0, '#F6E3C4'], [1, '#D9BE98']),
  lin('lSombraA', 0, 0, 0, 1, [0, '#2A1030', 0], [1, '#2A1030', 0.35]),
  lin('lLuzV', 0, 0, 0, 1, [0, '#FFF', 0.4], [1, '#FFF', 0]),
  lin('lLamina', 0, 0, 1, 0, [0, '#FFF', 0.16], [0.5, '#000', 0], [1, '#000', 0.16]),
].join('');

export function tablero(nombre, k, titulo, cuerpo, { css = '', script, w = W, h = H, fondo = '#3B1F14', pintura = 'talavera', fiesta = false, props = '' } = {}) {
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
a{color:inherit;text-decoration:none}a:hover{color:inherit}
button{font-family:inherit;cursor:pointer;margin:0}
${css}</style>
</helmet>
<div style="width:${w}px;height:${h}px;position:relative;overflow:hidden;font-family:'Fredoka',sans-serif;font-weight:600;color:#3B1F14;background:${fondo}">
${cuerpo}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{${props}"$preview":{"width":${w},"height":${h}}}'>
${script ?? 'class Component extends DCLogic {\n  renderVals() {\n    return {};\n  }\n}'}
</script>
</body>
</html>
`;
  writeFileSync(`project/${nombre}.dc.html`, conIds(html, k));
  return html.length;
}
let _n = 0;
/// Cada dibujo con sus propios ids: dos trucks de distinto color caben juntos.
const propio = (s) => { const u = `d${_n++}`; return s.replace(/\bid="([A-Za-z]\w*)"/g, `id="$1${u}"`).replace(/url\(#([A-Za-z]\w*)\)/g, `url(#$1${u})`); };
/// Un svg suelto con sus degradados, colocado en (x, y).
export const dibujo = (x, y, w, h, vb, c, { p = 'talavera', aria, fiesta = false, extra = '' } = {}) =>
  `<svg width="${w}" height="${h}" viewBox="${vb}" ${aria ? `role="img" aria-label="${aria}"` : 'aria-hidden="true"'} style="position:absolute;left:${x}px;top:${y}px;display:block;overflow:visible${extra}">${propio(`<defs>${soloUsados(DEFS(p, fiesta), c)}</defs>${c}`)}</svg>`;
export const enLinea = (w, h, vb, c, { p = 'talavera', fiesta = false } = {}) =>
  `<svg width="${w}" height="${h}" viewBox="${vb}" aria-hidden="true" style="display:block;flex-shrink:0;overflow:visible">${propio(`<defs>${soloUsados(DEFS(p, fiesta), c)}</defs>${c}`)}</svg>`;

// --------------------------------------------------------------- tipografía
const LIL = "font-family:'Lilita One',sans-serif;font-weight:400";
export const borde = (c, w = 2) => {
  const o = [];
  for (let i = 0; i < 12; i++) o.push(`${f(w * Math.cos((i * Math.PI) / 6))}px ${f(w * Math.sin((i * Math.PI) / 6))}px 0 ${c}`);
  return `text-shadow:${o.join(',')},0 ${f(w + 1.6)}px 0 ${c}`;
};
export const letras = (t, tam, { c = '#FFFFFF', b = '#3A1052', w, extra = '', el = 'span' } = {}) =>
  `<${el} style="${LIL};font-size:${tam}px;line-height:1.1;color:${c};${borde(b, w ?? Math.max(1.4, f(tam * 0.08)))};margin:0;${extra}">${t}</${el}>`;
export const lil = (t, tam, c = '#3B1F14', extra = '') => `<span style="${LIL};font-size:${tam}px;line-height:1.1;color:${c};${extra}">${t}</span>`;
export const txt = (t, tam, c = '#6B4A3A', extra = '') => `<span style="font-size:${tam}px;line-height:1.25;color:${c};${extra}">${t}</span>`;

// --------------------------------------------------------------- piezas
export const COLOR = {
  verde: ['#93DA5C', '#5DB52E', '#3F8A1B', '#22500B'],
  rojo: ['#FF8468', '#E8412C', '#B92A17', '#5E0C06'],
  talavera: ['#4FE0D2', '#17B2A6', '#0D8179', '#083F3B'],
  rosa: ['#FF7DBB', '#E4157A', '#A80C57', '#4E0428'],
  oro: ['#FFE680', '#FFC229', '#D98E0A', '#6B3E00'],
  morado: ['#8E4DBA', '#5E2388', '#43155F', '#220634'],
  crema: ['#FFFFFF', '#FFF3DC', '#E2C79C', '#8A5A2A'],
  gris: ['#E9E1DA', '#CFC3B8', '#A79788', '#5C4C42'],
};
export const estiloBoton = (c, h, r) => {
  const [a, b, d, l] = COLOR[c];
  return `box-sizing:border-box;border:2px solid ${l};border-radius:${r ?? Math.min(20, h / 2.6)}px;background:linear-gradient(180deg,${a} 0%,${b} 46%,${b} 78%,${d} 100%);box-shadow:inset 0 2px 0 rgba(255,255,255,.55),inset 0 -3px 0 ${d},0 4px 0 ${l},0 7px 10px rgba(26,10,5,.28)`;
};
/// Botón: un enlace si lleva a otro tablero.
export const boton = (t, c, { w, h = 48, tam = 20, href, icono = '', x, y, r, extra = '', aria } = {}) => {
  const l = COLOR[c][3];
  const claro = c === 'crema' || c === 'oro' || c === 'gris';
  const s = `${estiloBoton(c, h, r)};display:flex;align-items:center;justify-content:center;gap:8px;flex-shrink:0;height:${h}px;${w ? `width:${w}px;` : 'padding:0 18px;'}${x !== undefined ? `position:absolute;left:${x}px;top:${y}px;` : ''}${extra}`;
  const cont = `${icono}${t ? (claro ? lil(t, tam, l) : letras(t, tam, { b: l })) : ''}`;
  return href ? `<a href="${href}.dc.html"${aria ? ` aria-label="${aria}"` : ''} style="${s}">${cont}</a>` : `<button type="button"${aria ? ` aria-label="${aria}"` : ''} style="${s}">${cont}</button>`;
};
const PILL = "box-sizing:border-box;background:#4B1766;border:2px solid #F7DDA6;display:flex;align-items:center;color:#FFFFFF;box-shadow:0 3px 6px rgba(26,10,5,.3)";
export const pildora = (icono, t, { mas = false, h = 38 } = {}) =>
  `<div style="${PILL};height:${h}px;border-radius:${h / 2}px;gap:6px;padding:0 ${mas ? 4 : 13}px 0 7px">${icono}${lil(t, 18, '#FFFFFF')}${mas ? `<svg width="26" height="26" viewBox="0 0 26 26" aria-hidden="true"><circle cx="13" cy="13" r="12" fill="#5DB52E" stroke="#22500B" stroke-width="1.500"/><path d="M13 7v12M7 13h12" stroke="#FFF" stroke-width="3" stroke-linecap="round"/></svg>` : ''}</div>`;
export const redondo = (icono, aria, { href, tam = 44, x, y } = {}) => {
  const s = `${PILL};width:${tam}px;height:${tam}px;border-radius:50%;justify-content:center;padding:0;flex-shrink:0;${x !== undefined ? `position:absolute;left:${x}px;top:${y}px` : ''}`;
  return href ? `<a href="${href}.dc.html" aria-label="${aria}" style="${s}">${icono}</a>` : `<button type="button" aria-label="${aria}" style="${s}">${icono}</button>`;
};
export const papel = (x, y, w, h, c, { pad = 14, extra = '' } = {}) =>
  `<div style="position:absolute;left:${x}px;top:${y}px;width:${w}px;height:${h}px;box-sizing:border-box;padding:${pad}px;border-radius:18px;background:linear-gradient(180deg,#FFFDF6,#FFF1D8);border:2px solid #A9682F;box-shadow:inset 0 0 0 3px #FFFFFF,0 5px 0 #7A4319,0 10px 16px rgba(26,10,5,.3);${extra}">${c}</div>`;

// --------------------------------------------------------------- íconos
export const estrella = (tam = 20, on = true) =>
  `<svg width="${tam}" height="${tam}" viewBox="0 0 24 24" aria-hidden="true" style="flex-shrink:0;display:block"><path d="M12 1.600L15.100 8.500L22.600 9.300L17 14.300L18.600 21.700L12 17.900L5.400 21.700L7 14.300L1.400 9.300L8.900 8.500z" fill="${on ? '#FFC929' : '#D9C6AE'}" stroke="${on ? '#A86400' : '#A48C72'}" stroke-width="1.500" stroke-linejoin="round"/>${on ? '<path d="M8 10.500L10.500 9.900L12 6.500" stroke="#FFF6C8" stroke-width="1.700" fill="none" stroke-linecap="round" stroke-linejoin="round"/>' : ''}</svg>`;
export const tresEstrellas = (n, tam = 16) => `<span style="display:flex;gap:1px">${[0, 1, 2].map((i) => estrella(tam, i < n)).join('')}</span>`;
export const iMoneda = (t = 26) => `<svg width="${t}" height="${t}" viewBox="-14 -14 28 28" aria-hidden="true" style="flex-shrink:0;display:block">${A.moneda(12)}</svg>`;
const chilePath = `<path d="M-10 -7C-13 4 -6 13 9 13C13 13 14 11 11 10C3 8 1 2 2 -6C1 -11 -8 -12 -10 -7z" fill="#FFC229" stroke="#8A4B00" stroke-width="1.700" stroke-linejoin="round"/><path d="M-7 -4C-8 3 -4 8 1 10" stroke="#FFF3B0" stroke-width="2.200" fill="none" stroke-linecap="round"/><path d="M-9 -8C-6 -12 0 -12 2 -7C-1 -5 -6 -5 -9 -8z" fill="#5DB52E" stroke="#22500B" stroke-width="1.400" stroke-linejoin="round"/><path d="M-4 -11Q-4 -15 0 -16" stroke="#3F8A1B" stroke-width="2.600" fill="none" stroke-linecap="round"/>`;
export const chileSvg = chilePath;
export const iChile = (t = 26) => `<svg width="${t}" height="${t}" viewBox="-16 -18 32 34" aria-hidden="true" style="flex-shrink:0;display:block">${chilePath}</svg>`;
export const engrane = (t = 24, c = '#FFC229') => `<svg width="${t}" height="${t}" viewBox="-12 -12 24 24" aria-hidden="true">${[0, 45, 90, 135, 180, 225, 270, 315].map((a) => `<rect x="-2.600" y="-11.500" width="5.200" height="6" rx="1.500" fill="${c}" transform="rotate(${a})"/>`).join('')}<circle r="8" fill="${c}"/><circle r="3.400" fill="#4B1766"/></svg>`;
export const flecha = `<svg width="18" height="20" viewBox="0 0 18 20" aria-hidden="true"><path d="M13 3L5 10L13 17" stroke="#FFFFFF" stroke-width="4" fill="none" stroke-linecap="round" stroke-linejoin="round"/></svg>`;
export const candado = (t = 18, c = '#8A7A6C') => `<svg width="${t}" height="${t}" viewBox="0 0 20 20" aria-hidden="true" style="flex-shrink:0"><path d="M6 9V6a4 4 0 0 1 8 0v3" stroke="${c}" stroke-width="2.600" fill="none"/><rect x="3.500" y="8.500" width="13" height="10" rx="2.500" fill="${c}"/></svg>`;

export const barraArriba = (titulo, { volver = 'Main', derecha = '' } = {}) =>
  `<div style="position:absolute;left:40px;right:40px;top:12px;display:flex;align-items:center;gap:12px">${redondo(flecha, 'Volver', { href: volver })}${letras(titulo, 27, { el: 'h1', b: '#2A0A3C' })}<div style="margin-left:auto;display:flex;gap:7px">${derecha}</div></div>`;
export const saldo = () => pildora(iMoneda(), '$1,250', { mas: true }) + pildora(iChile(), '14', { mas: true });

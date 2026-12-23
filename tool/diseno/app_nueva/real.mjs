// Dibujos exportados del juego (SVG generado por la app).
import { readFileSync } from 'fs';
let n = 0;
/// El dibujo real [nombre] dentro de un cuadro w×h, en HTML.
export function real(nombre, w, h, extra = '') {
  const s = readFileSync(`svg/${nombre}.svg`, 'utf8'), p = `r${n++}`;
  const vb = s.match(/viewBox="([^"]+)"/)[1];
  const c = s.slice(s.indexOf('>') + 1, s.lastIndexOf('</svg>')).replace(/id="(\w+)"/g, `id="$1${p}"`).replace(/url\(#(\w+)\)/g, `url(#$1${p})`);
  return `<svg width="${w}" height="${h}" viewBox="${vb}" aria-hidden="true" style="display:block;overflow:visible;${extra}">${c}</svg>`;
}
/// Igual, como grupo para meterlo en otro svg.
export function realG(nombre, x, y, w) {
  const s = readFileSync(`svg/${nombre}.svg`, 'utf8'), p = `r${n++}`;
  const [x0, y0, a] = s.match(/viewBox="([^"]+)"/)[1].split(' ').map(Number), k = w / a;
  const c = s.slice(s.indexOf('>') + 1, s.lastIndexOf('</svg>')).replace(/id="(\w+)"/g, `id="$1${p}"`).replace(/url\(#(\w+)\)/g, `url(#$1${p})`);
  return `<g transform="translate(${x} ${y}) scale(${k.toFixed(4)}) translate(${-x0} ${-y0})">${c}</g>`;
}

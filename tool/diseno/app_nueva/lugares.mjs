// Los lugares de la colonia: cada pantalla pasa en uno.
import { A, P, E, g, sombra, destello, f, W, H } from './comun.mjs';
import { l } from './gente.mjs';

const nube = (x, y, s, o = 0.9) => g(x, y, s, `<g fill="#FFF" opacity="${o}"><ellipse rx="34" ry="11"/><circle cx="-12" cy="-8" r="13"/><circle cx="8" cy="-12" r="17"/><circle cx="24" cy="-4" r="10"/></g>`);

/// Una casa: [x, techo, ancho, color, detalle].
function casa(x, y, w, c, pie, tipo, noche) {
  const v = noche ? '#FFD87A' : '#5F8C98', m = noche ? '#FFF0C0' : '#FFF8EA';
  let s = `<rect x="${x}" y="${y}" width="${w}" height="${pie - y}" fill="${c}"/><rect x="${x}" y="${y}" width="${w}" height="${pie - y}" fill="url(#lLuzV)" opacity=".5"/><rect x="${x + w - 9}" y="${y}" width="9" height="${pie - y}" fill="#5A1E3A" opacity=".12"/>` +
    `<rect x="${x - 3}" y="${y - 5}" width="${w + 6}" height="9" rx="2" fill="#FFF6E2"/><rect x="${x - 3}" y="${y + 4}" width="${w + 6}" height="4" fill="#5A1E3A" opacity=".16"/><rect x="${x}" y="${pie - 20}" width="${w}" height="20" fill="#5A1E3A" opacity=".18"/>`;
  const n = Math.max(1, Math.floor((w - 14) / 38)), sep = w / n;
  for (let i = 0; i < n; i++) {
    const cx = x + sep * (i + 0.5);
    s += `<path d="M${f(cx - 10)} ${y + 48}v-19a10 10 0 0 1 20 0v19z" fill="${m}"/><path d="M${f(cx - 7)} ${y + 46}v-17a7 7 0 0 1 14 0v17z" fill="${v}"/><path d="M${f(cx)} ${y + 22}V${y + 46}M${f(cx - 7)} ${y + 34}H${f(cx + 7)}" stroke="${m}" stroke-width="1.500"/>`;
    if (tipo === 'balcon') s += `<path d="M${f(cx - 14)} ${y + 48}h28v3h-28z" fill="#3B2A44"/><path d="M${f(cx - 12)} ${y + 51}v9M${f(cx - 7)} ${y + 51}v9M${f(cx - 2)} ${y + 51}v9M${f(cx + 3)} ${y + 51}v9M${f(cx + 8)} ${y + 51}v9M${f(cx + 12)} ${y + 51}v9M${f(cx - 14)} ${y + 60}h28" stroke="#3B2A44" stroke-width="1.500"/><g fill="#6CBF3A"><circle cx="${f(cx - 7)}" cy="${y + 47}" r="4"/><circle cx="${f(cx + 6)}" cy="${y + 47}" r="4"/></g><g fill="#F0408F"><circle cx="${f(cx - 8)}" cy="${y + 44}" r="2.200"/><circle cx="${f(cx + 6)}" cy="${y + 44}" r="2.200"/><circle cx="${f(cx)}" cy="${y + 47}" r="2"/></g>`;
  }
  return s;
}
const farol = (x, pie, noche) => g(x, pie, 1, `<circle cy="-128" r="${noche ? 52 : 26}" fill="url(#eFoco)" opacity="${noche ? 0.9 : 0.6}"/><path d="M0 0V-112" stroke="#2F2440" stroke-width="5"/><path d="M-7 0H7L4 -14H-4z" fill="#2F2440"/><path d="M-9 -116L-6 -138H6L9 -116z" fill="#FFF0B8" stroke="#2F2440" stroke-width="2.600" stroke-linejoin="round"/><path d="M-11 -138H11L0 -148z" fill="#2F2440"/>`);
export const maceta = (x, y, s = 1) => g(x, y, s, sombra(0, 1, 22, 4) + `<g fill="#5DB52E" stroke="#2A5A10" stroke-width="1.300"><ellipse cx="-9" cy="-30" rx="6" ry="11" transform="rotate(-22 -9 -30)"/><ellipse cx="9" cy="-31" rx="6" ry="11" transform="rotate(22 9 -31)"/><ellipse cy="-36" rx="6.500" ry="13"/></g><g fill="#F0408F" stroke="#8A0E4B" stroke-width="1"><circle cx="-10" cy="-40" r="4"/><circle cx="10" cy="-41" r="4"/><circle cy="-48" r="4.500"/></g><path d="M-14 -20H14L10 0H-10z" fill="#D9743A" stroke="#7A3304" stroke-width="1.500" stroke-linejoin="round"/><rect x="-16" y="-24" width="32" height="6" rx="2" fill="#F09A5C" stroke="#7A3304" stroke-width="1.400"/>`);

/// La calle de tu colonia. [pie] es donde empieza la banqueta.
export function calle({ noche = false, pie = 292, papel = true, sol = [150, 150], luna = 700 } = {}) {
  const lejos = noche ? '#4A2276' : '#8FCFD2';
  const C = noche ? ['#8A3E8E', '#A8508E', '#5E3A94', '#B0567A', '#7A3E96', '#95458C'] : ['#F7A8BC', '#FFD079', '#7FD3C4', '#FFB07C', '#C3A2E0', '#B5DD8A'];
  let s = `<rect width="${W}" height="${H}" fill="url(#${noche ? 'lNoche' : 'lCielo'})"/>`;
  s += noche ? Array.from({ length: 34 }, (_, i) => `<circle cx="${(i * 137) % 844}" cy="${(i * 53) % 130 + 6}" r="${0.8 + (i % 3) * 0.5}" fill="#FFF" opacity="${0.4 + (i % 4) * 0.15}"/>`).join('') + `<circle cx="${luna}" cy="62" r="60" fill="url(#lSol)" opacity=".7"/><circle cx="${luna}" cy="62" r="20" fill="#FFF6D6"/>` : `<circle cx="${sol[0]}" cy="${sol[1]}" r="150" fill="url(#lSol)"/><circle cx="${sol[0]}" cy="${sol[1]}" r="26" fill="#FFFBE6"/>` + nube(330, 70, 0.9) + nube(560, 48, 0.7, 0.8) + nube(770, 92, 1, 0.85) + nube(60, 60, 0.6, 0.7);
  // cerros y parroquia
  s += `<path d="M0 ${pie - 80}Q90 ${pie - 150} 190 ${pie - 96}T400 ${pie - 110}T640 ${pie - 100}T844 ${pie - 120}V${pie}H0z" fill="${lejos}" opacity=".55"/>`;
  s += g(372, pie, 1, `<g fill="${lejos}"><path d="M-62 0V-126l17 -20 17 20V0zM28 0V-126l17 -20 17 20V0zM-28 0V-104Q0 -156 28 -104V0z"/><circle cx="-45" cy="-149" r="3.500"/><circle cx="45" cy="-149" r="3.500"/><path d="M-2 -148h4v-18h-4zM-7 -160h14v4h-14z"/></g><g fill="#FFF" opacity=".35"><path d="M-51 -108a6 6 0 0 1 12 0v14h-12zM39 -108a6 6 0 0 1 12 0v14h-12z"/><circle cy="-92" r="9"/></g>`);
  const casas = [[-8, 128, 96, 0, 'balcon'], [92, 98, 118, 1, ''], [214, 142, 100, 2, 'balcon'], [424, 116, 104, 3, 'balcon'], [532, 88, 126, 4, ''], [662, 126, 92, 5, 'balcon'], [758, 102, 100, 0, '']];
  s += casas.map(([x, y, w, c, t]) => casa(x, y + pie - 292, w, C[c], pie, t, noche)).join('');
  // banqueta y calle
  s += `<rect y="${pie - 14}" width="${W}" height="18" fill="url(#lSombraA)"/><rect y="${pie}" width="${W}" height="30" fill="${noche ? '#8E5A86' : 'url(#lBanq)'}"/><path d="M0 ${pie + 1}H${W}" stroke="#FFF" stroke-width="2" opacity=".5"/>` +
    Array.from({ length: 15 }, (_, i) => `<path d="M${i * 62 - 6} ${pie}l-12 30" stroke="#8A6242" stroke-width="1.200" opacity=".35"/>`).join('') +
    `<rect y="${pie + 30}" width="${W}" height="7" fill="${noche ? '#5E3A66' : '#C2A17C'}"/><rect y="${pie + 37}" width="${W}" height="${H - pie - 37}" fill="${noche ? '#4A2C5E' : 'url(#lCalle)'}"/>` +
    Array.from({ length: 3 }, (_, j) => Array.from({ length: 24 }, (_, i) => { const y = pie + 48 + j * 17; return y < H + 8 ? `<rect x="${i * 37 - 14 + (j % 2) * 18}" y="${y}" width="31" height="11" rx="5" fill="#FFF" opacity="${0.05 + ((i * 7 + j * 3) % 3) * 0.02}"/>` : ''; }).join('')).join('');
  if (papel) s += E.guirnalda(-2, 14, 21, 0.86, -10, 854);
  return s;
}
export { nube, farol, casa };

/// El taller: lámina, tablero de herramientas y piso de cemento.
export function taller({ pie = 300, tablero = true } = {}) {
  let s = `<rect width="${W}" height="${H}" fill="#2F5B78"/>`;
  for (let i = 0; i < 43; i++) s += `<rect x="${i * 20}" width="10" height="${pie}" fill="#FFF" opacity=".05"/><rect x="${i * 20 + 10}" width="3" height="${pie}" fill="#0E2536" opacity=".25"/>`;
  s += `<rect width="${W}" height="${pie}" fill="url(#lLuzV)" opacity=".14"/><rect y="${pie - 60}" width="${W}" height="60" fill="url(#lSombraA)"/>`;
  if (tablero) s += `<g opacity=".95"><rect x="24" y="70" width="0" height="0"/></g>`;
  s += `<rect y="${pie}" width="${W}" height="${H - pie}" fill="#8E8798"/><rect y="${pie}" width="${W}" height="${H - pie}" fill="url(#lSombraA)" opacity=".8"/><rect y="${pie}" width="${W}" height="8" fill="#F2B21C"/>` + Array.from({ length: 36 }, (_, i) => `<path d="M${i * 25} ${pie}h11l-8 8h-11z" fill="#2A2230"/>`).join('') + `<path d="M0 ${pie + 40}H${W}M210 ${pie + 8}L170 ${H}M430 ${pie + 8}V${H}M650 ${pie + 8}L690 ${H}" stroke="#5E5668" stroke-width="1.500" opacity=".6"/>`;
  return s;
}
export const lampara = (x, y, r = 120) => g(x, y, 1, `<path d="M-14 26L${-r} ${H}H${r}L14 26z" fill="url(#eRayo)" opacity=".55"/><path d="M0 -60V0" stroke="#1A2A36" stroke-width="3"/><path d="M-26 26Q-24 2 0 0Q24 2 26 26z" fill="#E8412C" stroke="#5E0C06" stroke-width="1.800" stroke-linejoin="round"/><ellipse cy="26" rx="26" ry="5" fill="#FFF3B0" stroke="#5E0C06" stroke-width="1.500"/><path d="M-16 20Q-14 8 -4 5" stroke="#FFF" stroke-width="3" stroke-linecap="round" fill="none" opacity=".6"/>`);
export const llave = (x, y, r = 0, s = 1) => g(x, y, s, `<path d="M-3.500 -10V20a3.500 3.500 0 0 0 7 0V-10A9 9 0 0 0 6 -26V-17H-6V-26A9 9 0 0 0 -3.500 -10z" fill="url(#eAcero)" stroke="#33434D" stroke-width="1.500" stroke-linejoin="round"/>`, r);
export const desarmador = (x, y, c, r = 0) => g(x, y, 1, `<rect x="-1.800" y="-4" width="3.600" height="24" fill="#C6D2D8" stroke="#33434D" stroke-width="1.200"/><rect x="-5" y="-24" width="10" height="22" rx="4" fill="${c}" stroke="#2A1420" stroke-width="1.400"/><path d="M-1.500 -20V-7" stroke="#FFF" stroke-width="2" opacity=".6" stroke-linecap="round"/>`, r);

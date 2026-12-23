// La troca: camioneta de tacos con cofre, cromo, llantas de cara blanca y la
// cocina prendida. viewBox 0 0 460 290, mira a la izquierda, piso en y=262.
import { lin, rad, g, sombra, hamburguesa, papasEnVaso, vaso, botella, carne, destello } from './arte.mjs';
import { l } from './gente.mjs';
import { picado, PAPEL } from './escena.mjs';
const f = (v) => Number(v.toFixed(1));

export const PINTURAS = {
  talavera: ['#4FE0D2', '#17B2A6', '#0C7F77', '#083F3B'],
  jitomate: ['#FF8A6E', '#E8412C', '#A8220F', '#520D04'],
  rosa: ['#FF7DBB', '#E4157A', '#9C0B51', '#4E0428'],
  jamaica: ['#B47BE0', '#7431A6', '#4A1A72', '#250838'],
  aguacate: ['#B4E67C', '#6CBF3A', '#417F1C', '#1C3D08'],
  dorada: ['#FFE48A', '#E9AE2A', '#A97408', '#513500'],
};
export const TOLDOS = { rojo: ['#E8412C', '#FFF6E2', '#6E140A'], talavera: ['#17B2A6', '#FFF6E2', '#0A4F4A'], fiesta: ['#E4157A', '#FFC229', '#6B0A39'], verde: ['#6CBF3A', '#FFF6E2', '#2A5A10'] };

export const defsTruck = (p = 'talavera') => {
  const [c1, c2, c3] = PINTURAS[p];
  return [
    lin('tCuerpo', 0, 0, 0, 1, [0, c1], [0.28, c2], [0.7, c2], [1, c3]),
    lin('tCofre', 0, 0, 0, 1, [0, c1], [0.5, c2], [1, c3]),
    lin('tTecho', 0, 0, 0, 1, [0, '#FFFDF4'], [1, '#D9CDB2']),
    lin('tCromo', 0, 0, 0, 1, [0, '#FFFFFF'], [0.42, '#C9D4DA'], [0.5, '#7D8D97'], [0.62, '#DCE4E8'], [1, '#93A2AB']),
    lin('tVid', 0, 0, 1, 1, [0, '#F2FDFF'], [0.5, '#A9DFEC'], [1, '#5FB3C9']),
    lin('tDentro', 0, 0, 0, 1, [0, '#FFD98A'], [0.45, '#F2A24A'], [1, '#B65A22']),
    lin('tMadera', 0, 0, 0, 1, [0, '#F0BC7E'], [0.4, '#C98245'], [1, '#8E4E22']),
    lin('tLetrero', 0, 0, 0, 1, [0, '#FF6A4D'], [1, '#B4200F']),
    rad('tLuz', 0.5, 0.5, 0.5, [0, '#FFF3B8', 0.95], [0.4, '#FFD45A', 0.45], [1, '#FFC229', 0]),
    lin('tToldoS', 0, 0, 0, 1, [0, '#FFF', 0.35], [0.5, '#FFF', 0], [1, '#2A0D08', 0.22]),
    lin('tPiz', 0, 0, 0, 1, [0, '#2F4A41'], [1, '#1B2E28']),
    '<clipPath id="tHueco"><path d="M176 107H398V182H176z"/></clipPath>',
  ].join('');
};

const llanta = (x) => g(x, 234, 1,
  `<circle r="29" fill="#231A1E" stroke="#0E090B" stroke-width="2"/><circle r="22.500" fill="none" stroke="#FFFDF4" stroke-width="4.600"/><circle r="18" fill="#2B2126"/>` +
  `<circle r="14.500" fill="url(#tCromo)" stroke="#4B5C66" stroke-width="1.600"/>` +
  [0, 60, 120, 180, 240, 300].map((a) => `<path d="M-2 -13.500L0 -5L2 -13.500z" fill="#6E7F89" transform="rotate(${a})"/>`).join('') +
  `<circle r="5" fill="#F7FBFC" stroke="#4B5C66" stroke-width="1.400"/><path d="M-9 -9A13 13 0 0 1 2 -12.500" stroke="#FFF" stroke-width="2" fill="none" stroke-linecap="round"/><path d="M-21 -14A25.500 25.500 0 0 1 -8 -24" stroke="#6B5B62" stroke-width="2.600" fill="none" stroke-linecap="round"/>`);

export const mascota = {
  hamburguesa: () => g(0, -18, 1.22, hamburguesa(['carne', 'lechuga', 'queso'])),
  hotdog: () => `<path d="M-50 -22C-52 -38 -40 -42 -28 -42H28C40 -42 52 -38 50 -22C49 -4 -49 -4 -50 -22z" fill="url(#gPan)" stroke="#6B2C0E" stroke-width="2"/><rect x="-56" y="-36" width="112" height="20" rx="10" fill="#C2542E" stroke="#5E1C0A" stroke-width="2"/><path d="M-50 -32H40" stroke="#F09A70" stroke-width="3" stroke-linecap="round"/>` + l('M-44 -26l8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6', '#8A5A00', 7) + l('M-44 -26l8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6', '#FFD23D', 4.400) + `<path d="M-51 -20C-52 0 -40 4 -28 4H28C40 4 52 0 51 -20C30 -11 -30 -11 -51 -20z" fill="url(#gPanB)" stroke="#6B2C0E" stroke-width="2"/>`,
  taco: () => `<path d="M-42 2C-48 -34 -18 -52 8 -50S48 -26 42 2z" fill="#E0B25E" stroke="#7A5316" stroke-width="2"/><path d="M-46 -8q-3 -13 8 -17q0 -12 14 -13q6 -11 19 -9q10 -7 21 2q14 0 16 12q11 5 9 18l-6 13h-76z" fill="#D45A22" stroke="#6E220A" stroke-width="1.800" stroke-linejoin="round"/>` + l('M-36 -22l10 -6M-14 -36l12 -3M12 -38l11 5M30 -22l7 5', '#FFB27A', 3) + `<g fill="#7CCB4A" stroke="#2F6A12" stroke-width="1"><ellipse cx="-24" cy="-36" rx="6" ry="3.500" transform="rotate(-30 -24 -36)"/><ellipse cx="6" cy="-46" rx="6" ry="3.500"/><ellipse cx="32" cy="-34" rx="6" ry="3.500" transform="rotate(40 32 -34)"/></g><path d="M-18 -42l7 -17l17 12q-8 9 -24 5z" fill="#FFD84A" stroke="#8A5A00" stroke-width="1.600" stroke-linejoin="round"/><path d="M-50 5C-52 -20 -26 -32 2 -32S52 -20 50 5Q0 12 -50 5z" fill="#F6D48C" stroke="#7A5316" stroke-width="2"/><g fill="#C98A3A" opacity=".5"><ellipse cx="-22" cy="-13" rx="9" ry="4.500"/><ellipse cx="14" cy="-19" rx="10" ry="4.500"/><ellipse cx="34" cy="-4" rx="7" ry="4"/><ellipse cx="-2" cy="-1" rx="9" ry="3.500"/></g>` + l('M-42 -6C-34 -20 -18 -26 0 -26.500', '#FFF', 3, ' opacity=".65"'),
};

/// [nombre] va como texto; [dentro] es quien atiende (se dibuja detrás de la
/// barra, con sus pies en 0,0).
export function truck({ pintura = 'talavera', toldo = 'rojo', letrero = 'hamburguesa', nombre = 'Tacos Lupita', dentro = '', noche = false, tamNombre = 21 } = {}) {
  const [c1, c2, c3, cl] = PINTURAS[pintura];
  const [ta, tb, tl] = TOLDOS[toldo];
  const n = 11, x0 = 178, x1 = 396, y0 = 102, bx0 = 168, bx1 = 406, y1 = 124;
  let rayas = '';
  for (let i = 0; i < n; i++) {
    const a = x0 + ((x1 - x0) * i) / n, b = x0 + ((x1 - x0) * (i + 1)) / n, c = bx0 + ((bx1 - bx0) * i) / n, d = bx0 + ((bx1 - bx0) * (i + 1)) / n;
    rayas += `<path d="M${f(a)} ${y0}L${f(b)} ${y0}L${f(d)} ${y1}v5a${f((d - c) / 2)} 8 0 0 1 ${f(c - d)} 0v-5z" fill="${i % 2 ? tb : ta}"/>`;
  }
  let orilla = `M${x0} ${y0}H${x1}L${bx1} ${y1}v5`;
  for (let i = 0; i < n; i++) orilla += `a${f((bx1 - bx0) / n / 2)} 8 0 0 1 ${f(-(bx1 - bx0) / n)} 0`;
  const talavera = (x, y, w) => {
    let s = `<rect x="${x}" y="${y}" width="${w}" height="14" fill="#FFF6E2"/>`;
    const k = Math.round(w / 23), p = w / k;
    for (let i = 0; i < k; i++) s += `<path d="M${f(x + p * (i + 0.5))} ${y + 1.500}l5.500 5.500l-5.500 5.500l-5.500 -5.500z" fill="#2D8FB5"/><circle cx="${f(x + p * (i + 0.5))}" cy="${y + 7}" r="1.900" fill="#FFC229"/>` + (i ? `<circle cx="${f(x + p * i)}" cy="${y + 7}" r="2.500" fill="#E4157A"/>` : '');
    return s;
  };
  return (
    sombra(236, 263, 222, 15) +
    // Techo: salida de humo, letrero y mascota
    g(150, 76, 1, `<rect x="-7" y="-20" width="14" height="24" fill="url(#cAcero)" stroke="#4B5C66" stroke-width="1.600"/><path d="M-13 -20Q0 -33 13 -20z" fill="#DCE5EA" stroke="#4B5C66" stroke-width="1.600" stroke-linejoin="round"/>`) +
    `<g fill="#FFF" opacity=".55"><circle cx="152" cy="36" r="8"/><circle cx="160" cy="22" r="10"/><circle cx="173" cy="8" r="7"/></g>` +
    l('M196 70v14M330 70v14', '#4B5C66', 5) +
    `<rect x="172" y="28" width="182" height="46" rx="14" fill="url(#tLetrero)" stroke="#5E0C06" stroke-width="2"/><path d="M182 32.500H342" stroke="#FFC2B0" stroke-width="2.400" stroke-linecap="round" opacity=".8"/><rect x="180" y="36" width="166" height="31" rx="9" fill="#FFF8E8" stroke="#8A4B00" stroke-width="1.300"/>` +
    Array.from({ length: 12 }, (_, i) => { const [x, y] = i < 6 ? [184 + i * 31.600, 32] : [184 + (i - 6) * 31.600, 70.500]; return `<circle cx="${f(x)}" cy="${y}" r="5.500" fill="url(#tLuz)"/><circle cx="${f(x)}" cy="${y}" r="2" fill="#FFF3B0"/>`; }).join('') +
    `<text x="263" y="${f(51.5 + tamNombre * 0.36)}" text-anchor="middle" font-family="'Lilita One',sans-serif" font-size="${tamNombre}" fill="#5A1408">${nombre}</text>` +
    g(394, 84, 0.98, mascota[letrero]()) +
    // Carrocería: caja y cabina con cofre
    `<path d="M112 88H420Q438 88 438 106V222Q438 230 430 230H112z" fill="url(#tCuerpo)" stroke="${cl}" stroke-width="2.200" stroke-linejoin="round"/>` +
    `<path d="M108 88H424Q436 88 438 99H108z" fill="url(#tTecho)" stroke="#7A6A48" stroke-width="1.600" stroke-linejoin="round"/>` +
    `<path d="M112 90Q92 90 83 104L62 142Q58 149 48 151L30 154Q16 157 14 172L11 214Q11 230 24 230H146V90z" fill="url(#tCofre)" stroke="${cl}" stroke-width="2.200" stroke-linejoin="round"/>` +
    `<path d="M94 97Q100 92 112 92H143" stroke="#FFF" stroke-width="2.600" stroke-linecap="round" fill="none" opacity=".7"/>` + l('M24 163Q38 158 56 157', '#FFF', 3, ' opacity=".65"') +
    // parabrisas y puerta
    `<path d="M91 107L70 145Q68 150 74 150H90V104Q92 105 91 107z" fill="url(#tVid)" stroke="${cl}" stroke-width="1.900" stroke-linejoin="round"/>` +
    `<path d="M97 104H134Q138 104 138 108V146Q138 150 134 150H97z" fill="url(#tVid)" stroke="${cl}" stroke-width="1.900" stroke-linejoin="round"/>` + `<path d="M104 147L122 107H131L113 147z" fill="#FFF" opacity=".5"/><path d="M75 147L88 122V134L82 147z" fill="#FFF" opacity=".5"/>` +
    // espejo y volante
    `<path d="M92 150L82 156" stroke="#4B5C66" stroke-width="3" stroke-linecap="round"/><rect x="72" y="150" width="12" height="18" rx="4" fill="url(#tCromo)" stroke="#4B5C66" stroke-width="1.400"/>` +
    l('M94 156V204Q94 212 100 212H140', cl, 1.500, ' opacity=".6"') + `<rect x="118" y="163" width="15" height="5" rx="2.500" fill="url(#tCromo)" stroke="#4B5C66" stroke-width="1.200"/>` +
    // parrilla del frente, faro y defensa
    `<path d="M14 182H34M13 189H34M13 196H34" stroke="#EAF1F4" stroke-width="3.400" stroke-linecap="round"/><path d="M14 183.500H34M13 190.500H34M13 197.500H34" stroke="${cl}" stroke-width="1" opacity=".5"/>` +
    (noche ? `<path d="M22 172L-70 150V214z" fill="url(#tLuz)" opacity=".5"/>` : '') +
    `<circle cx="26" cy="171" r="22" fill="url(#tLuz)" opacity=".8"/><circle cx="26" cy="171" r="9.500" fill="url(#tCromo)" stroke="#4B5C66" stroke-width="1.500"/><circle cx="25" cy="171" r="6.600" fill="#FFF3B0" stroke="#C99A2A" stroke-width="1"/><circle cx="23" cy="169" r="2" fill="#FFF"/>` +
    `<rect x="42" y="176" width="9" height="6" rx="3" fill="#FF9A2E" stroke="#8A3A08" stroke-width="1.200"/>` +
    // franja de talavera
    talavera(146, 212, 291) + `<path d="M146 211.500H437M146 226.500H437" stroke="${cl}" stroke-width="1.400"/>` +
    `<path d="M11 211L146 211V227L16 227Q11 222 11 211z" fill="${c3}" opacity=".45"/>` +
    // Ventanilla prendida
    `<rect x="172" y="104" width="230" height="78" rx="6" fill="${cl}"/><rect x="176" y="107" width="222" height="75" rx="4" fill="url(#tDentro)"/>` +
    `<path d="M176 146H398M176 164H398M206 107V182M236 107V182M266 107V182M296 107V182M326 107V182M356 107V182" stroke="#8A3E14" stroke-width="1" opacity=".22"/>` +
    // repisa con cosas y la plancha
    `<rect x="318" y="152" width="78" height="4" rx="2" fill="#7A3F1A"/>` + g(332, 143, 0.42, vaso('gHorch', 1, '#17B2A6')) + g(350, 143, 0.42, vaso('gJam', 1)) + g(368, 142, 0.4, botella('gMost')) + g(385, 142, 0.4, papasEnVaso()) +
    `<rect x="184" y="164" width="62" height="16" rx="3" fill="#3A2A2A" stroke="#1A0F0F" stroke-width="1.200"/><path d="M188 166H242" stroke="#FF7A2E" stroke-width="2.600"/>` + g(200, 162, 0.36, carne('lista')) + g(226, 162, 0.36, carne('media')) + `<g stroke="#FFF" stroke-width="2.200" fill="none" stroke-linecap="round" opacity=".6"><path d="M200 154q-4 -5 0 -9t0 -9M226 154q4 -5 0 -9t0 -9"/></g>` +
    `<g clip-path="url(#tHueco)">${g(284, 220, 0.6, dentro)}</g>` +
    // sombra del toldo, foquitos y toldo
    `<path d="M176 107H398V143Q287 137 176 143z" fill="#2A0D08" opacity=".25"/>` +
    `<path d="M178 158Q287 176 396 158" stroke="#5A2A0C" stroke-width="0" fill="none"/>` +
    `<path d="M${bx0 + 3} ${y1 + 9}H${bx1 - 3}V${y1 + 13}H${bx0 + 3}z" fill="#2A0D08" opacity=".18"/>` + rayas + `<path d="${orilla}z" fill="url(#tToldoS)" stroke="${tl}" stroke-width="2" stroke-linejoin="round"/><rect x="${x0 - 3}" y="${y0 - 4}" width="${x1 - x0 + 6}" height="6" rx="3" fill="url(#tCromo)" stroke="#4B5C66" stroke-width="1.300"/>` +
    // barra con salsas
    `<path d="M170 192L176 206M404 192L398 206" stroke="#5A2A0C" stroke-width="4" stroke-linecap="round"/><rect x="162" y="181" width="250" height="12" rx="4" fill="url(#tMadera)" stroke="#5A2A0C" stroke-width="1.700"/><path d="M168 184H406" stroke="#FFE7C2" stroke-width="2" stroke-linecap="round" opacity=".9"/>` +
    g(332, 178, 1, `<path d="M-11 -6H11Q10 4 0 4T-11 -6z" fill="#5E5652" stroke="#26201E" stroke-width="1.400"/><ellipse cy="-6" rx="11" ry="3" fill="#D8301F" stroke="#26201E" stroke-width="1.200"/>`) + g(357, 178, 1, `<path d="M-10 -5H10Q9 4 0 4T-10 -5z" fill="#5E5652" stroke="#26201E" stroke-width="1.400"/><ellipse cy="-5" rx="10" ry="2.800" fill="#6CBF3A" stroke="#26201E" stroke-width="1.200"/>`) + g(384, 171, 0.42, botella('gMost')) +
    // pizarrón del menú
    g(418, 146, 1, `<rect x="-11" y="-4" width="24" height="40" rx="2.500" fill="#8A4A22" stroke="#4A220C" stroke-width="1.300"/><rect x="-8" y="-1" width="18" height="34" rx="1.500" fill="url(#tPiz)"/>` + l('M-5 5H7M-5 11H4M-5 17H6M-5 23H3M-5 29H6', '#F4FFF6', 1.500, ' opacity=".85"')) +
    // salpicaderas, defensas y llantas
    [96, 366].map((x) => `<path d="M${x - 36} 230A36 36 0 0 1 ${x + 36} 230z" fill="${cl}"/><path d="M${x - 37} 230A37 37 0 0 1 ${x + 37} 230" stroke="url(#tCromo)" stroke-width="3.600" fill="none"/>`).join('') +
    `<rect x="4" y="218" width="52" height="13" rx="6.500" fill="url(#tCromo)" stroke="#4B5C66" stroke-width="1.600"/><rect x="410" y="219" width="36" height="12" rx="6" fill="url(#tCromo)" stroke="#4B5C66" stroke-width="1.600"/><rect x="430" y="196" width="7" height="13" rx="2.500" fill="#FF5A48" stroke="#7A140A" stroke-width="1.200"/>` +
    llanta(96) + llanta(366)
  );
}

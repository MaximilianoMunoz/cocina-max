// Íconos ilustrados del menú (48×40, centro en 0,0).
import { A, g, chef, truck } from './comun.mjs';
import { l } from './gente.mjs';
export const ICONO = {
  equipo: `<path d="M-15 8L-19 20M15 8L19 20" stroke="#4B5C66" stroke-width="3.600" stroke-linecap="round"/><path d="M-22 -4H22L18 10H-18z" fill="#3A3036" stroke="#15100F" stroke-width="1.600" stroke-linejoin="round"/><path d="M-15 5L-13 0L-10 5L-7 -1L-4 5L0 -1L3 5L7 0L10 5L13 0L15 5z" fill="#FF8A1F"/><rect x="-24" y="-8" width="48" height="6" rx="3" fill="url(#eAcero)" stroke="#4B5C66" stroke-width="1.500"/>` + g(-9, -12, 0.34, A.carne('lista')) + g(11, -12, 0.34, A.carne('media')) + `<path d="M-9 -18q-3 -3 0 -6M11 -18q3 -3 0 -6" stroke="#FFF" stroke-width="2" fill="none" stroke-linecap="round" opacity=".85"/>`,
  truck: g(-23.5, -17, 0.102, ''),
  menus: g(-8, 12, 0.5, A.hamburguesa(['carne', 'lechuga', 'queso'])) + g(15, 6, 0.5, A.vaso('gJam')),
  tienda: `<path d="M-19 -2H19V17Q19 19 17 19H-17Q-19 19 -19 17z" fill="#FFF3DC" stroke="#8A5A2A" stroke-width="1.500"/><rect x="-14" y="3" width="12" height="16" rx="2" fill="#17B2A6" stroke="#083F3B" stroke-width="1.300"/><rect x="2" y="3" width="13" height="10" rx="2" fill="#BFEAF5" stroke="#083F3B" stroke-width="1.300"/>` + [0, 1, 2, 3, 4].map((i) => `<path d="M${-22 + i * 8.800} -17h8.800v13a4.400 4.400 0 0 1 -8.800 0z" fill="${i % 2 ? '#FFF6E2' : '#E8412C'}" stroke="#6E140A" stroke-width="1.200"/>`).join('') + `<path d="M-22 -16.500H22" stroke="#6E140A" stroke-width="2.200"/>`,
  amigos: g(9, 40, 0.42, chef({ piel: 'd', pelo: 'rizado', tono: 'gPelo4', gorro: 'gorra', mandil: 'naranja', lentes: false, pose: 'brazos' })) + g(-10, 45, 0.45, chef({ piel: 'b', pelo: 'corto', tono: 'gPelo1', gorro: 'toque', mandil: 'talavera', lentes: false, pose: 'brazos' })),
};

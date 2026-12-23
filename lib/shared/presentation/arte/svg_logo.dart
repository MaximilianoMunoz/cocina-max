import 'arte_comun.dart';

/// La hamburguesa cuyo pan de arriba hace la "M" de Max (concepto A del
/// logo del canvas), con el volumen del arte nuevo. viewBox 0 0 100 90. La
/// usan el logo y la pantalla de arranque; el ícono de la app sale de
/// `tool/icono/generar_icono.dart`.
const cuerpoHamburguesaM =
    '<path d="M8 74h84v3c0 8-7 11-14 11H22C15 88 8 85 8 77z" fill="url(#logoPanB)" stroke="#6B2C0E" stroke-width="2.600" stroke-linejoin="round"/>'
    '<path d="M14 80C17 84 22 85 30 85" stroke="#FFD69A" stroke-width="2.600" fill="none" stroke-linecap="round"/>'
    '<rect x="5" y="60" width="90" height="15" rx="7.500" fill="url(#logoCarne)" stroke="#3A150A" stroke-width="2.600"/>'
    '<path d="M12 64.500H60" stroke="#C98A5E" stroke-width="2.600" stroke-linecap="round" opacity=".8"/>'
    '<path d="M6 54h88v5c-4 0-5 8-9 8s-4-8-8-8H40c-2 7-4 9-7 9s-4-9-6-9H6z" fill="url(#logoQueso)" stroke="#9A5A00" stroke-width="2.200" stroke-linejoin="round"/>'
    '<path d="M7 45H93V56H7z" fill="#4E9A26"/>'
    '<path d="M2 47q6 10 12 1t12 0 12 0 12 0 12 0 12 0 12 0 12 -1v8q-6 6-12 0t-12 0-12 0-12 0-12 0-12 0-12 0-12 0z" fill="url(#logoLechuga)" stroke="#2C6A14" stroke-width="2.400" stroke-linejoin="round"/>'
    '<path d="M6 47C6 5 44 2 50 29 56 2 94 5 94 47Q50 53 6 47z" fill="url(#logoPan)" stroke="#6B2C0E" stroke-width="2.800" stroke-linejoin="round"/>'
    '<path d="M15 30c2-10 9-16 16-17M59 24c4-7 10-9 16-9" stroke="#FFF1CF" stroke-width="4.600" fill="none" stroke-linecap="round" opacity=".9"/>'
    '<g fill="#FFF8E4" stroke="#C98A3A" stroke-width=".7"><ellipse cx="27" cy="33" rx="3.200" ry="2" transform="rotate(-20 27 33)"/>'
    '<ellipse cx="38" cy="24" rx="3.200" ry="2" transform="rotate(20 38 24)"/>'
    '<ellipse cx="68" cy="25" rx="3.200" ry="2" transform="rotate(-20 68 25)"/>'
    '<ellipse cx="79" cy="34" rx="3.200" ry="2" transform="rotate(20 79 34)"/>'
    '<ellipse cx="17" cy="42" rx="3.200" ry="2"/>'
    '<ellipse cx="42" cy="39" rx="3.200" ry="2" transform="rotate(-10 42 39)"/>'
    '<ellipse cx="60" cy="40" rx="3.200" ry="2"/>'
    '</g>';

final svgHamburguesaM = documento('0 0 100 92', cuerpoHamburguesaM);

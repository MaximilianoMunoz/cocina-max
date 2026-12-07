import '../../../features/partida/domain/cliente_en_fila.dart';

/// Expresiones que se dibujan: los 5 ánimos de la paciencia más el cliente
/// feliz que deja propina y el que se va enojado.
enum ExpresionCliente {
  contento,
  neutral,
  impaciente,
  enojado,
  furioso,
  feliz,
  saliendo;

  static ExpresionCliente desde(AnimoCliente animo) => switch (animo) {
    AnimoCliente.contento => contento,
    AnimoCliente.neutral => neutral,
    AnimoCliente.impaciente => impaciente,
    AnimoCliente.enojado => enojado,
    AnimoCliente.furioso => furioso,
  };
}

typedef _Paleta = ({String skin, String hair, String shirt, String pants});

const _paletas = <TipoCliente, _Paleta>{
  TipoCliente.oficinista: (
    skin: '#E3A878',
    hair: '#2B1A12',
    shirt: '#FFFFFF',
    pants: '#3D4A6B',
  ),
  TipoCliente.senora: (
    skin: '#B9774A',
    hair: '#3B2416',
    shirt: '#6A2C8F',
    pants: '#17B2A6',
  ),
  TipoCliente.estudiante: (
    skin: '#F0C19A',
    hair: '#8A4B22',
    shirt: '#17B2A6',
    pants: '#3D4A6B',
  ),
  TipoCliente.abuelito: (
    skin: '#A8683F',
    hair: '#EEEEEE',
    shirt: '#FFF3D6',
    pants: '#8C6A4A',
  ),
  TipoCliente.luchador: (
    skin: '#C68653',
    hair: '#6A2C8F',
    shirt: '#E8412C',
    pants: '#3B1F14',
  ),
  TipoCliente.nina: (
    skin: '#7A4A2C',
    hair: '#2B1A12',
    shirt: '#FFC229',
    pants: '#7A4A2C',
  ),
  TipoCliente.turista: (
    skin: '#F6D2B4',
    hair: '#E7C46A',
    shirt: '#6CBF3A',
    pants: '#E9C77B',
  ),
  TipoCliente.vip: (
    skin: '#6B3D22',
    hair: '#1E120B',
    shirt: '#6A2C8F',
    pants: '#3B1F14',
  ),
};

const _t = '#3B1F14';
final _cache = <(TipoCliente, ExpresionCliente), String>{};

/// SVG del cliente (viewBox 90×120), igual al componente "Cliente" del
/// canvas de diseño (primer diseño, el que se eligió).
String svgCliente(TipoCliente tipo, ExpresionCliente e) =>
    _cache.putIfAbsent((tipo, e), () => _construir(tipo, e));

String _construir(TipoCliente tipo, ExpresionCliente e) {
  final c = _paletas[tipo]!;
  final b = StringBuffer(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 90 120">',
  );
  final saliendo = e == ExpresionCliente.saliendo;
  final furia = e == ExpresionCliente.furioso || saliendo;
  final enojo = furia || e == ExpresionCliente.enojado;
  final alegre = e == ExpresionCliente.contento || e == ExpresionCliente.feliz;

  if (saliendo) {
    b.write(
      '<g fill="#EFE3CC" stroke="$_t" stroke-width="2"><circle cx="28" cy="115" r="6"/><circle cx="40" cy="117" r="7"/><circle cx="54" cy="116" r="6"/><circle cx="64" cy="112" r="4"/></g>'
      '<path d="M6 66h10M3 78h12M7 90h8" stroke="$_t" stroke-width="2.5" stroke-linecap="round"/>',
    );
  }
  var cuerpo = tipo == TipoCliente.nina ? 'translate(9 24) scale(.8)' : '';
  if (saliendo) cuerpo = 'rotate(-7 45 115) $cuerpo';
  b.write('<g transform="${cuerpo.isEmpty ? 'translate(0 0)' : cuerpo}">');

  // Piernas.
  final pierna =
      '<rect x="34" y="101" width="9" height="14" rx="3" fill="${c.pants}" stroke="$_t" stroke-width="2.5"/>';
  final pierna2 =
      '<rect x="47" y="101" width="9" height="14" rx="3" fill="${c.pants}" stroke="$_t" stroke-width="2.5"/>';
  b.write('$pierna<ellipse cx="38" cy="116" rx="6.5" ry="3.5" fill="$_t"/>');
  if (saliendo) {
    b.write(
      '<g transform="rotate(-40 51 101)">$pierna2<ellipse cx="52" cy="116" rx="6.5" ry="3.5" fill="$_t"/></g>',
    );
  } else {
    b.write('$pierna2<ellipse cx="52" cy="116" rx="6.5" ry="3.5" fill="$_t"/>');
  }

  // Brazos, manos y torso.
  final luchador = tipo == TipoCliente.luchador;
  final brazoRx = luchador ? 9.5 : 7;
  final brazoC = luchador ? c.skin : c.shirt;
  b.write(
    '<ellipse cx="23" cy="86" rx="$brazoRx" ry="15" fill="$brazoC" stroke="$_t" stroke-width="2.5"/>'
    '<ellipse cx="67" cy="86" rx="$brazoRx" ry="15" fill="$brazoC" stroke="$_t" stroke-width="2.5"/>'
    '<circle cx="22" cy="101" r="5" fill="${c.skin}" stroke="$_t" stroke-width="2.5"/>'
    '<circle cx="68" cy="101" r="5" fill="${c.skin}" stroke="$_t" stroke-width="2.5"/>'
    '<path d="M22 106C22 80 30 66 45 66s23 14 23 40z" fill="${c.shirt}" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
  );

  // Vestuario de cada tipo.
  b.write(switch (tipo) {
    TipoCliente.oficinista =>
      '<path d="M38 66l7 7 7-7" fill="#FFFFFF" stroke="$_t" stroke-width="2"/><path d="M45 72l-4 5 4 18 4-18z" fill="#E8412C" stroke="$_t" stroke-width="2" stroke-linejoin="round"/>',
    TipoCliente.senora =>
      '<path d="M21 88c5-16 43-16 48 0v9c-9-12-39-12-48 0z" fill="#E4157A" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
          '<path d="M25 90c8-9 32-9 40 0" stroke="#FFC229" stroke-width="2" fill="none" stroke-dasharray="3 3"/>'
          '<rect x="62" y="96" width="17" height="15" rx="3" fill="#FFF3D6" stroke="$_t" stroke-width="2.5"/><path d="M62 101h17M62 106h17" stroke="#17B2A6" stroke-width="2.5"/><path d="M65 96c0-6 11-6 11 0" stroke="$_t" stroke-width="2.5" fill="none"/>',
    TipoCliente.estudiante =>
      '<path d="M30 70l-2 34M60 70l2 34" stroke="#FFC229" stroke-width="4" stroke-linecap="round"/><path d="M41 68v9M49 68v9" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/><rect x="35" y="90" width="20" height="10" rx="3" fill="#0F8A80" stroke="$_t" stroke-width="2"/>',
    TipoCliente.abuelito => '<path d="M37 72v32M53 72v32" stroke="#E2D1A8" stroke-width="2"/><rect x="48" y="76" width="9" height="8" rx="1.5" fill="none" stroke="#E2D1A8" stroke-width="2"/>',
    TipoCliente.luchador =>
      '<path d="M45 76l3 6 6 .5-4.5 4 1.5 6-6-3.2-6 3.2 1.5-6-4.5-4 6-.5z" fill="#FFC229" stroke="$_t" stroke-width="1.8" stroke-linejoin="round"/>',
    TipoCliente.nina =>
      '<path d="M38 67q7 8 14 0" stroke="#FFFFFF" stroke-width="3" fill="none"/><path d="M45 92c-3-3-7-1-5 2l5 5 5-5c2-3-2-5-5-2z" fill="#E4157A" stroke="$_t" stroke-width="1.5"/>',
    TipoCliente.turista =>
      '<circle cx="33" cy="80" r="3.5" fill="#E4157A"/><circle cx="57" cy="96" r="3.5" fill="#FFC229"/><circle cx="36" cy="100" r="3" fill="#FFC229"/><path d="M32 68l13 16 13-16" stroke="$_t" stroke-width="2" fill="none"/><rect x="36" y="82" width="18" height="12" rx="2.5" fill="$_t"/><circle cx="45" cy="88" r="4" fill="#17B2A6" stroke="#FFF3D6" stroke-width="1.5"/>',
    TipoCliente.vip =>
      '<path d="M37 67l8 17-4-17zM53 67l-8 17 4-17z" fill="#4A1D66" stroke="$_t" stroke-width="2" stroke-linejoin="round"/><path d="M36 70q9 16 18 0" stroke="#FFC229" stroke-width="2.5" fill="none"/>',
  });

  // Cuello, pelo de atrás, orejas y cabeza.
  b.write(
    '<rect x="40" y="57" width="10" height="11" fill="${c.skin}" stroke="$_t" stroke-width="2.5"/>',
  );
  if (tipo == TipoCliente.senora) {
    b.write(
      '<circle cx="45" cy="21" r="8" fill="${c.hair}" stroke="$_t" stroke-width="2.5"/>',
    );
  }
  if (tipo == TipoCliente.nina) {
    b.write(
      '<circle cx="25" cy="31" r="8" fill="${c.hair}" stroke="$_t" stroke-width="2.5"/><circle cx="65" cy="31" r="8" fill="${c.hair}" stroke="$_t" stroke-width="2.5"/>',
    );
  }
  b.write(
    '<circle cx="26" cy="44" r="5" fill="${c.skin}" stroke="$_t" stroke-width="2.5"/>'
    '<circle cx="64" cy="44" r="5" fill="${c.skin}" stroke="$_t" stroke-width="2.5"/>'
    '<circle cx="45" cy="42" r="19" fill="${c.skin}" stroke="$_t" stroke-width="2.5"/>',
  );
  final tinte = furia ? .42 : (e == ExpresionCliente.enojado ? .18 : 0.0);
  if (tinte > 0) {
    b.write(
      '<circle cx="45" cy="42" r="17.8" fill="#E8412C" opacity="$tinte"/>',
    );
  }

  // Pelo de enfrente (o la máscara).
  b.write(switch (tipo) {
    TipoCliente.oficinista =>
      '<path d="M26 40c-1-15 10-19 21-18 12 1 19 9 17 19-6-9-18-11-26-9-5 1-9 4-12 8z" fill="${c.hair}" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    TipoCliente.senora =>
      '<path d="M26 42c-1-15 9-20 19-20s20 5 19 20c-5-9-33-9-38 0z" fill="${c.hair}" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/><path d="M44 24c-4 2-7 6-8 10" stroke="#D9D9D9" stroke-width="2" fill="none" stroke-linecap="round"/>',
    TipoCliente.estudiante =>
      '<path d="M25 42l-2-12 7 1v-9l8 4 4-8 6 7 7-6 2 8 8-2v17c-7-9-33-9-40 0z" fill="${c.hair}" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    TipoCliente.nina =>
      '<path d="M27 37c1-11 9-15 18-15s17 4 18 15c-7-7-29-7-36 0z" fill="${c.hair}" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/><path d="M15 21l6 3-6 3zM27 21l-6 3 6 3zM63 21l6 3-6 3zM75 21l-6 3 6 3z" fill="#E4157A" stroke="$_t" stroke-width="1.5" stroke-linejoin="round"/>',
    TipoCliente.vip =>
      '<path d="M27 37c1-11 9-15 18-15s17 4 18 15c-7-7-29-7-36 0z" fill="${c.hair}" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    TipoCliente.abuelito =>
      '<circle cx="27" cy="45" r="4.5" fill="#EEEEEE" stroke="$_t" stroke-width="2"/><circle cx="63" cy="45" r="4.5" fill="#EEEEEE" stroke="$_t" stroke-width="2"/>',
    TipoCliente.luchador =>
      '<circle cx="45" cy="42" r="19" fill="${c.hair}" stroke="$_t" stroke-width="2.5"/>'
          '<path d="M31 37c6-7 13-3 12 3-5 6-11 4-12-3zM59 37c-6-7-13-3-12 3 5 6 11 4 12-3z" fill="#FFC229" stroke="$_t" stroke-width="1.8"/>'
          '<path d="M45 24v9" stroke="#FFC229" stroke-width="4" stroke-linecap="round"/>'
          '<ellipse cx="45" cy="52.5" rx="8.5" ry="6" fill="${c.skin}" stroke="$_t" stroke-width="1.8"/>',
    TipoCliente.turista => '',
  });

  // Cara.
  if (alegre) {
    b.write(
      '<path d="M35 43q3.5-4.5 7 0M48 43q3.5-4.5 7 0" stroke="$_t" stroke-width="2.6" fill="none" stroke-linecap="round"/>',
    );
  } else {
    final lado = e == ExpresionCliente.impaciente ? 1.5 : 0;
    final r = furia ? 2 : 2.6;
    b.write(
      '<g fill="$_t"><circle cx="${38 + lado}" cy="42" r="$r"/><circle cx="${52 + lado}" cy="42" r="$r"/></g>',
    );
  }
  if (e == ExpresionCliente.impaciente) {
    b.write(
      '<path d="M34 35.5l7 1M49 36.5l7-1" stroke="$_t" stroke-width="2.4" stroke-linecap="round"/>',
    );
  }
  if (enojo) {
    b.write(
      '<path d="M33 33.5l9 4.5M48 38l9-4.5" stroke="$_t" stroke-width="${furia ? 3.6 : 3}" stroke-linecap="round"/>',
    );
  }
  b.write(switch (e) {
    ExpresionCliente.contento =>
      '<path d="M39 50q6 6 12 0" stroke="$_t" stroke-width="2.6" fill="none" stroke-linecap="round"/>',
    ExpresionCliente.neutral =>
      '<path d="M41 52h8" stroke="$_t" stroke-width="2.6" stroke-linecap="round"/>',
    ExpresionCliente.impaciente =>
      '<path d="M40 53q2.5-2 5 0t5 0" stroke="$_t" stroke-width="2.4" fill="none" stroke-linecap="round"/><path d="M64 29q3.5 5 0 8-3.5-3 0-8z" fill="#8FD3F4" stroke="$_t" stroke-width="1.5"/>',
    ExpresionCliente.enojado =>
      '<path d="M40 55q5-5 10 0" stroke="$_t" stroke-width="2.6" fill="none" stroke-linecap="round"/>',
    ExpresionCliente.furioso || ExpresionCliente.saliendo =>
      '<ellipse cx="45" cy="53.5" rx="6" ry="4.8" fill="$_t"/><path d="M41 51.5h8" stroke="#FFFFFF" stroke-width="1.8" stroke-linecap="round"/>',
    ExpresionCliente.feliz =>
      '<path d="M38 49q7 11 14 0z" fill="$_t" stroke="$_t" stroke-width="2" stroke-linejoin="round"/><path d="M42 54.5q3-2 6 0-3 2.5-6 0z" fill="#E8412C"/>',
  });
  if (alegre) {
    b.write(
      '<g fill="#F28CA0" opacity=".6"><circle cx="34" cy="49" r="3.5"/><circle cx="56" cy="49" r="3.5"/></g>',
    );
  }

  // Sombreros, lentes y bigote van encima de la cara.
  b.write(switch (tipo) {
    TipoCliente.abuelito =>
      '<path d="M36 52c4-4 8-2 9 0 1-2 5-4 9 0-4 4-8 2-9 1-1 1-5 3-9-1z" fill="#EEEEEE" stroke="$_t" stroke-width="1.8" stroke-linejoin="round"/>'
          '<ellipse cx="45" cy="27" rx="29" ry="6" fill="#E9C77B" stroke="$_t" stroke-width="2.5"/>'
          '<path d="M32 27c0-15 26-15 26 0z" fill="#E9C77B" stroke="$_t" stroke-width="2.5"/>'
          '<rect x="32.5" y="21" width="25" height="5" fill="#E8412C"/>',
    TipoCliente.turista =>
      '<circle cx="33" cy="49" r="3.5" fill="#F27A6A" opacity=".55"/><circle cx="57" cy="49" r="3.5" fill="#F27A6A" opacity=".55"/>'
          '<path d="M26 31c1-15 37-15 38 0z" fill="#A8D45A" stroke="$_t" stroke-width="2.5"/>'
          '<path d="M17 32q28-8 56 0-28 8-56 0z" fill="#8DC23F" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    TipoCliente.vip =>
      '<path d="M32 38.5h11v4q-5.5 6-11 0zM47 38.5h11v4q-5.5 6-11 0z" fill="#1E120B" stroke="$_t" stroke-width="1.5"/>'
          '<path d="M43 40h4" stroke="#1E120B" stroke-width="2"/><path d="M35 40.5l3 0M50 40.5l3 0" stroke="#FFFFFF" stroke-width="1.5" stroke-linecap="round"/>'
          '<path d="M36 15l3-9 6 5 6-5 3 9z" fill="#FFC229" stroke="$_t" stroke-width="2" stroke-linejoin="round"/>',
    _ => '',
  });

  if (furia) {
    b.write(
      '<g fill="#FFFFFF" stroke="$_t" stroke-width="1.8"><circle cx="19" cy="37" r="4"/><circle cx="14" cy="31" r="5"/><circle cx="71" cy="37" r="4"/><circle cx="76" cy="31" r="5"/></g>',
    );
  }
  if (enojo) {
    b.write(
      '<path d="M58 20q3 3 0 6M64 20q-3 3 0 6M58 20q3 3 6 0M58 26q3-3 6 0" stroke="#E8412C" stroke-width="2.2" fill="none" stroke-linecap="round"/>',
    );
  }
  if (e == ExpresionCliente.feliz) {
    b.write(
      '<path d="M14 13c0-4 5-4 5-1 0-3 5-3 5 1 0 3-5 6-5 7 0-1-5-4-5-7z" fill="#E4157A" stroke="$_t" stroke-width="1.6"/>'
      '<path d="M66 9c0-4 5-4 5-1 0-3 5-3 5 1 0 3-5 6-5 7 0-1-5-4-5-7z" fill="#E4157A" stroke="$_t" stroke-width="1.6"/>'
      '<circle cx="58" cy="20" r="5" fill="#FFC229" stroke="$_t" stroke-width="1.8"/>',
    );
  }
  b.write('</g></svg>');
  return b.toString();
}

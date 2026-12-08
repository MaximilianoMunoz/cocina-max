/// Revisa que un nombre (del truck o del chef) no tenga groserías. Se
/// compara sin acentos, en minúsculas y con los números que se usan para
/// disfrazar letras (4 = a, 3 = e…). Se buscan raíces al inicio de cada
/// palabra (así "computadora" no cuenta) y algunas muy fuertes en
/// cualquier parte.
abstract final class FiltroNombres {
  static const _raices = [
    'puta',
    'puto',
    'pendej',
    'verga',
    'chinga',
    'cabron',
    'culer',
    'culo',
    'mierda',
    'pinche',
    'joto',
    'marica',
    'mamad',
    'mamon',
    'ojete',
    'panocha',
    'pucha',
    'nalga',
    'teta',
    'coger',
    'cojer',
    'zorra',
    'perra',
    'naco',
    'idiota',
    'estupid',
    'imbecil',
    'malparid',
    'hdp',
    'ptm',
    'fuck',
    'shit',
    'bitch',
    'dick',
    'pussy',
    'nigg',
    'nazi',
    'hitler',
  ];

  static const _fuertes = ['chinga', 'verga', 'pendej', 'culer', 'mierda'];

  static String _normal(String s) {
    const cambios = {
      'á': 'a',
      'é': 'e',
      'í': 'i',
      'ó': 'o',
      'ú': 'u',
      'ü': 'u',
      'ñ': 'n',
      '4': 'a',
      '@': 'a',
      '3': 'e',
      '1': 'i',
      '!': 'i',
      '0': 'o',
      '5': 's',
      '\$': 's',
      '7': 't',
    };
    final b = StringBuffer();
    for (final ch in s.toLowerCase().split('')) {
      b.write(cambios[ch] ?? ch);
    }
    return b.toString();
  }

  static bool esLimpio(String nombre) {
    final n = _normal(nombre);
    final palabras = n.split(RegExp('[^a-z]+')).where((p) => p.isNotEmpty);
    for (final p in palabras) {
      for (final r in _raices) {
        if (p.startsWith(r)) return false;
      }
    }
    final pegado = n.replaceAll(RegExp('[^a-z]'), '');
    return !_fuertes.any(pegado.contains);
  }
}

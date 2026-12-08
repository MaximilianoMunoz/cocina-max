import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

const _svg =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">'
    '<path d="M16.5 6.5c2.6 1.9 3.2 5.6 1.6 9.1-2.1 4.6-6.7 7.2-12.2 7.3-1.6 0-2-1.6-.6-2.3 4.1-1.9 6.9-4.8 7.7-8.4.5-2.3.9-4.6 3.5-5.7z" '
    'fill="#FFB81C" stroke="#3B1F14" stroke-width="1.6" stroke-linejoin="round"/>'
    '<path d="M17.6 9.5c.2 3.4-1.7 7-5.4 9.3" fill="none" stroke="#E08A00" stroke-width="1.6" stroke-linecap="round"/>'
    '<path d="M15.2 9.6c-.5 2.7-2.1 5.1-4.8 6.8" fill="none" stroke="#FFF3B0" stroke-width="1.5" stroke-linecap="round"/>'
    '<path d="M13.2 7.4c.9-2.6 4.4-3 6-.8.4.6-.1 1.4-.8 1.2-1.4-.4-2.9-.3-4.2.4-.8.4-1.3-.2-1-.8z" '
    'fill="#4E9A2F" stroke="#3B1F14" stroke-width="1.2" stroke-linejoin="round"/>'
    '<path d="M16.6 5.6c.3-1.9 1.3-3.1 3-3.7" fill="none" stroke="#3B6E22" stroke-width="2.2" stroke-linecap="round"/>'
    '</svg>';

/// Chile de oro: la moneda que también se compra con dinero.
class ChileDeOro extends StatelessWidget {
  const ChileDeOro({super.key, this.tam = 24});

  final double tam;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.string(_svg, width: tam, height: tam);
}

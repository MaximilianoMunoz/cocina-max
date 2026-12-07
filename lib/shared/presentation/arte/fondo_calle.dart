import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';

/// Calle de fondo con fachadas de colores, papel picado y banqueta (igual al
/// componente "Fondo de calle" del canvas). En la partida va desenfocada
/// para no competir con el juego.
class FondoCalle extends StatelessWidget {
  const FondoCalle({super.key, this.desenfocado = false, this.focos = true});

  final bool desenfocado;
  final bool focos;

  static const _casas = [
    (flex: 11, alto: .62, color: Color(0xFFF58BBE), ventanas: 4, flores: true),
    (flex: 11, alto: .72, color: Color(0xFFFFD166), ventanas: 6, flores: false),
    (flex: 10, alto: .58, color: Color(0xFF5FD3C9), ventanas: 4, flores: false),
    (flex: 13, alto: .74, color: Color(0xFFFFAA5C), ventanas: 6, flores: true),
    (flex: 11, alto: .62, color: Color(0xFF9C6BC0), ventanas: 4, flores: false),
    (flex: 10, alto: .68, color: Color(0xFF9ED66A), ventanas: 4, flores: false),
    (flex: 10, alto: .58, color: Color(0xFFFF8A7A), ventanas: 4, flores: true),
    (flex: 8, alto: .66, color: Color(0xFFFFD166), ventanas: 2, flores: false),
  ];

  @override
  Widget build(BuildContext context) {
    final casas = LayoutBuilder(
      builder: (context, c) {
        final altoCasas = c.maxHeight * .85;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final casa in _casas)
              Expanded(
                flex: casa.flex,
                child: _Casa(
                  alto: altoCasas * casa.alto,
                  color: casa.color,
                  ventanas: casa.ventanas,
                  flores: casa.flores,
                ),
              ),
          ],
        );
      },
    );
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF86D9EA), Color(0xFFE9F8F3)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            bottom: 0,
            child: Column(
              children: [
                Expanded(
                  child: desenfocado
                      ? ImageFiltered(
                          imageFilter: ImageFilter.blur(
                            sigmaX: 1.5,
                            sigmaY: 1.5,
                          ),
                          child: casas,
                        )
                      : casas,
                ),
                Container(
                  height: 26,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8D9B8),
                    border: Border(
                      top: BorderSide(color: Color(0xFFCDBB96), width: 5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (desenfocado)
            Positioned.fill(
              child: ColoredBox(
                color: CocinaColores.cremaTortilla.withValues(alpha: .22),
              ),
            ),
          if (focos)
            const Positioned(left: 0, right: 0, top: 0, child: PapelPicado()),
        ],
      ),
    );
  }
}

class _Casa extends StatelessWidget {
  const _Casa({
    required this.alto,
    required this.color,
    required this.ventanas,
    required this.flores,
  });

  final double alto;
  final Color color;
  final int ventanas;
  final bool flores;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: alto,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Column(
        children: [
          Container(
            height: 10,
            decoration: BoxDecoration(
              color: CocinaColores.tintaMole.withValues(alpha: .18),
              border: const Border(
                bottom: BorderSide(color: CocinaColores.tintaMole, width: 2.5),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 12,
                children: [for (var i = 0; i < ventanas; i++) const _Ventana()],
              ),
            ),
          ),
          if (flores)
            const SizedBox(
              height: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [_Flor(), _Flor(), _Flor()],
              ),
            ),
        ],
      ),
    );
  }
}

class _Ventana extends StatelessWidget {
  const _Ventana();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 24,
      decoration: BoxDecoration(
        color: const Color(0xFF2E6470),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        border: Border.all(color: CocinaColores.cremaTortilla, width: 2.5),
      ),
    );
  }
}

class _Flor extends StatelessWidget {
  const _Flor();

  @override
  Widget build(BuildContext context) => Container(
    width: 9,
    height: 9,
    decoration: const BoxDecoration(
      color: CocinaColores.rosaMexicano,
      shape: BoxShape.circle,
    ),
  );
}

/// Tira de papel picado de colores.
class PapelPicado extends StatelessWidget {
  const PapelPicado({super.key, this.alto = 24, this.banderas = 16});

  final double alto;
  final int banderas;

  static const _colores = [
    CocinaColores.rosaMexicano,
    CocinaColores.amarilloMostaza,
    CocinaColores.turquesaTalavera,
    CocinaColores.naranjaPapaya,
    CocinaColores.moradoJamaica,
    CocinaColores.verdeAguacate,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: alto + 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < banderas; i++)
            Padding(
              padding: EdgeInsets.only(
                top: 6 * (1 - ((i - banderas / 2) / (banderas / 2)).abs()),
              ),
              child: ClipPath(
                clipper: _Picos(),
                child: Container(
                  width: alto * 1.1,
                  height: alto,
                  color: _colores[i % _colores.length],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Picos extends CustomClipper<Path> {
  @override
  Path getClip(Size s) {
    final p = Path()
      ..moveTo(0, 0)
      ..lineTo(s.width, 0)
      ..lineTo(s.width, s.height * .8);
    const n = 4;
    for (var i = n; i > 0; i--) {
      final x = s.width * (i - .5) / n;
      p
        ..lineTo(x, s.height)
        ..lineTo(s.width * (i - 1) / n, s.height * .8);
    }
    return p..close();
  }

  @override
  bool shouldReclip(_Picos old) => false;
}

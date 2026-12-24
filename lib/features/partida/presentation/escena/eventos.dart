import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/cocina.dart';
import '../textos_partida.dart';
import 'geometria.dart';

/// Avisos que suben y se desvanecen: lo bueno en letras grandes ("¡En su
/// punto!", "+$25") y lo que no se pudo en una etiqueta ("No hay plato
/// libre").
class EventosFlotantes extends StatelessWidget {
  const EventosFlotantes({super.key, required this.d, required this.eventos});

  final DistribucionCocina d;
  final List<EventoPartida> eventos;

  @override
  Widget build(BuildContext context) {
    final g = d.g;
    final ancho = 190 * g.e;
    return IgnorePointer(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (final e in eventos)
            if (e.tipo == TipoEvento.enSuPunto)
              _Estallido(centro: d.centro(e.donde), edad: e.edad, e: g.e),
          for (final e in eventos)
            if (_texto(e) case final texto?)
              Builder(
                builder: (context) {
                  final centro = d.centro(e.donde);
                  final y =
                      switch (e.donde) {
                        EnCliente() => g.topBarra - 96 * g.e,
                        _ => centro.dy - 46 * g.e,
                      } -
                      e.edad * 24 * g.e -
                      (e.tipo == TipoEvento.propina ? 24 * g.e : 0);
                  return Positioned(
                    left: (centro.dx - ancho / 2).clamp(0.0, g.ancho - ancho),
                    width: ancho,
                    top: y,
                    child: Opacity(
                      opacity: (1 - (e.edad - .75).clamp(0.0, .45) / .45).clamp(
                        0.0,
                        1.0,
                      ),
                      child: Transform.scale(
                        scale: _entrada(e.edad),
                        child: Center(
                          child: AvisoFlotante(
                            texto: texto,
                            tipo: e.tipo,
                            tamano: 16 * g.e,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
        ],
      ),
    );
  }

  /// Entra de golpe, se pasa tantito y se acomoda.
  static double _entrada(double edad) =>
      .5 + .5 * Curves.easeOutBack.transform((edad / .24).clamp(0.0, 1.0));

  static String? _texto(EventoPartida e) => switch (e.tipo) {
    TipoEvento.cobro => '+${formatoMonedas(e.valor)}',
    TipoEvento.propina => '¡Propina! +${formatoMonedas(e.valor)}',
    TipoEvento.enSuPunto => '¡En su punto!\n+${formatoMonedas(e.valor)}',
    TipoEvento.quemado => '¡Se quemó! -\$5',
    TipoEvento.basura => 'A la basura -\$5',
    TipoEvento.seFue => '¡Se fue enojado!',
    TipoEvento.sinPlato => 'No hay plato libre',
    TipoEvento.planchaLlena => 'La plancha está llena',
    TipoEvento.escurridorLleno => 'El escurridor está lleno',
    TipoEvento.charolaLlena => 'La charola está llena',
    TipoEvento.nadieLoPidio => 'Nadie lo pidió',
    TipoEvento.eligePlato => 'Toca primero el plato',
    TipoEvento.leFalta => 'Le falta ${enMinuscula(e.cosa!.nombre)}',
    TipoEvento.powerUp => PowerUp.values[e.valor].nombre,
    TipoEvento.trompoCrudo => 'Espera a que se dore',
    TipoEvento.combo ||
    TipoEvento.movimiento ||
    TipoEvento.estrella ||
    TipoEvento.picos ||
    TipoEvento.pinataLlena ||
    TipoEvento.fiesta => null,
  };
}

/// Los rayos de "¡En su punto!", que crecen y se apagan.
class _Estallido extends StatelessWidget {
  const _Estallido({required this.centro, required this.edad, required this.e});

  final Offset centro;
  final double edad;
  final double e;

  @override
  Widget build(BuildContext context) {
    final t = (edad / .5).clamp(0.0, 1.0);
    if (t >= 1) return const SizedBox.shrink();
    final w = 170 * e;
    final h = w * 190 / 260;
    return Positioned(
      left: centro.dx - w / 2,
      top: centro.dy - h / 2,
      width: w,
      height: h,
      child: Opacity(
        opacity: 1 - t * t,
        child: Transform.scale(
          scale: .3 + Curves.easeOutCubic.transform(t),
          child: SvgPicture.string(svgEstallido),
        ),
      ),
    );
  }
}

class AvisoFlotante extends StatelessWidget {
  const AvisoFlotante({
    super.key,
    required this.texto,
    required this.tipo,
    this.tamano = 16,
  });

  final String texto;
  final TipoEvento tipo;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    // Lo bueno (y lo malo de verdad) va en letras sueltas con contorno.
    final letras = switch (tipo) {
      TipoEvento.enSuPunto => (1.35, const Color(0xFFFFD53D)),
      TipoEvento.cobro => (1.5, CocinaColores.amarilloMostaza),
      TipoEvento.propina => (1.1, const Color(0xFFC9F59B)),
      TipoEvento.powerUp => (1.25, const Color(0xFFE2B6FF)),
      TipoEvento.quemado ||
      TipoEvento.basura => (1.15, const Color(0xFFFF9A5C)),
      TipoEvento.seFue => (1.15, const Color(0xFFFF8A7A)),
      _ => null,
    };
    if (letras != null) {
      final (escala, color) = letras;
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: TextoContorno(
          texto,
          tamano: tamano * escala,
          color: color,
          textAlign: TextAlign.center,
        ),
      );
    }
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tamano * .7,
        vertical: tamano * .2,
      ),
      decoration: BoxDecoration(
        color: CocinaColores.cremaTortilla,
        borderRadius: BorderRadius.circular(tamano),
        boxShadow: const [
          BoxShadow(
            color: Color(0x801A0A05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          texto,
          maxLines: 1,
          style: CocinaTexto.display(tamano)
              .copyWith(color: CocinaColores.tintaMole),
        ),
      ),
    );
  }
}

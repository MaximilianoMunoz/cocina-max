import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../domain/cocina.dart';
import '../textos_partida.dart';
import 'geometria.dart';

/// Avisos que suben y se desvanecen: "+$25", "¡Propina!", "¡Se quemó!"...
class EventosFlotantes extends StatelessWidget {
  const EventosFlotantes({super.key, required this.d, required this.eventos});

  final DistribucionCocina d;
  final List<EventoPartida> eventos;

  @override
  Widget build(BuildContext context) {
    final g = d.g;
    final ancho = 150 * g.e;
    return IgnorePointer(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (final e in eventos)
            if (_texto(e) case final texto?)
              Builder(
                builder: (context) {
                  final centro = d.centro(e.donde);
                  final enClientes = e.donde is EnCliente;
                  final y =
                      (enClientes
                          ? g.finCalle - g.altoCliente * .75
                          : centro.dy - 40 * g.e) -
                      e.edad * 22 * g.e -
                      (e.tipo == TipoEvento.propina ? 30 * g.e : 0);
                  return Positioned(
                    left: (centro.dx - ancho / 2).clamp(0.0, g.ancho - ancho),
                    width: ancho,
                    top: y,
                    child: Opacity(
                      opacity: (1 - (e.edad - .7).clamp(0.0, .5) * 2).clamp(
                        0.0,
                        1.0,
                      ),
                      child: Center(
                        child: AvisoFlotante(
                          texto: texto,
                          tipo: e.tipo,
                          tamano: 16 * g.e,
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

  static String? _texto(EventoPartida e) => switch (e.tipo) {
    TipoEvento.cobro => '+${formatoMonedas(e.valor)}',
    TipoEvento.propina => '¡Propina! +${formatoMonedas(e.valor)}',
    TipoEvento.combo => null,
    TipoEvento.quemado => '¡Se quemó! -\$5',
    TipoEvento.basura => 'A la basura -\$5',
    TipoEvento.seFue => '¡Se fue enojado!',
    TipoEvento.sinPlato => 'No hay plato libre',
    TipoEvento.planchaLlena => 'La plancha está llena',
    TipoEvento.escurridorLleno => 'El escurridor está lleno',
    TipoEvento.charolaLlena => 'La charola está llena',
    TipoEvento.nadieLoPidio => 'Nadie lo pidió',
    TipoEvento.eligePlato => 'Toca primero el plato',
    TipoEvento.powerUp => PowerUp.values[e.valor].nombre,
    TipoEvento.movimiento => null,
    TipoEvento.estrella => null,
    TipoEvento.trompoCrudo => 'Espera a que se dore',
  };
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
    final (fondo, letra) = switch (tipo) {
      TipoEvento.cobro => (
        CocinaColores.amarilloMostaza,
        CocinaColores.tintaMole,
      ),
      TipoEvento.propina => (CocinaColores.verdeAguacate, Colors.white),
      TipoEvento.powerUp => (CocinaColores.moradoJamaica, Colors.white),
      TipoEvento.quemado || TipoEvento.basura => (
        CocinaColores.tintaMole,
        CocinaColores.naranjaPapaya,
      ),
      TipoEvento.sinPlato ||
      TipoEvento.planchaLlena ||
      TipoEvento.escurridorLleno ||
      TipoEvento.charolaLlena ||
      TipoEvento.nadieLoPidio ||
      TipoEvento.eligePlato => (
        CocinaColores.cremaTortilla,
        CocinaColores.tintaMole,
      ),
      _ => (CocinaColores.rojoJitomate, Colors.white),
    };
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: tamano * .6,
        vertical: tamano * .12,
      ),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(tamano * .75),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          texto,
          maxLines: 1,
          style: CocinaTexto.display(tamano).copyWith(color: letra),
        ),
      ),
    );
  }
}

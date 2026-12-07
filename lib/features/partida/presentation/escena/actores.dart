import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_chef.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/reglas_cocina.dart';
import '../textos_partida.dart';
import 'geometria.dart';

/// Un chef en el pasillo. Va detrás de las estaciones: se le ven medio
/// cuerpo y la cabeza, no los pies.
class ChefEnPasillo extends StatelessWidget {
  const ChefEnPasillo({
    super.key,
    required this.g,
    required this.chef,
    required this.info,
    this.suavizar = false,
  });

  final GeometriaPartida g;
  final Chef chef;
  final ChefEnEscena info;
  final bool suavizar;

  @override
  Widget build(BuildContext context) {
    final alto = g.altoChef;
    final ancho = alto * 2 / 3;
    final siguiente = chef.cola.firstOrNull;
    final pose = switch (siguiente) {
      null => PoseChef.parado,
      AccionEntregar() => PoseChef.cargando,
      _ => PoseChef.corriendo,
    };
    return AnimatedPositioned(
      duration: suavizar ? const Duration(milliseconds: 110) : Duration.zero,
      left: g.x(chef.x) - ancho / 2,
      top: g.inicioEstaciones + g.altoEstaciones * .18 - alto,
      width: ancho,
      height: alto + 20,
      child: IgnorePointer(
        // El chef ocupa siempre la parte de abajo; su nombre (en pareja)
        // flota encima sin moverlo.
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: alto,
              child: ChefFigura(
                apariencia: info.apariencia,
                pose: pose,
                jugador: info.jugador,
                alto: alto,
              ),
            ),
            if (info.nombre != null)
              Positioned(
                left: -30,
                right: -30,
                top: 10,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: info.jugador == 2
                          ? CocinaColores.rosaMexicano
                          : CocinaColores.turquesaTalavera,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 2,
                      ),
                    ),
                    child: Text(
                      info.nombre!,
                      maxLines: 1,
                      style: CocinaTexto.ui(
                        tamano: 11,
                        peso: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Números de la fila de cada chef sobre lo que se tocó (1 = lo siguiente).
class MarcadoresCola extends StatelessWidget {
  const MarcadoresCola({
    super.key,
    required this.g,
    required this.estado,
    required this.chefs,
  });

  final GeometriaPartida g;
  final EstadoPartida estado;
  final List<ChefEnEscena> chefs;

  @override
  Widget build(BuildContext context) {
    final tam = 24.0 * g.escala.clamp(1, 1.5);
    final marcas = <Widget>[];
    for (var c = 0; c < estado.chefs.length; c++) {
      final cola = estado.chefs[c].cola;
      final color = (c < chefs.length && chefs[c].jugador == 2)
          ? CocinaColores.rosaMexicano
          : CocinaColores.turquesaTalavera;
      for (var i = 0; i < cola.length; i++) {
        final accion = cola[i];
        final x = g.x(ReglasCocina.posicion(accion, estado));
        final enPlato = accion is AccionEntregar;
        final y = enPlato
            ? g.finCalle - g.alto * .02
            : g.inicioEstaciones + g.altoEstaciones * .02;
        marcas.add(
          Positioned(
            left: x + 6,
            top: y - tam,
            child: IgnorePointer(
              child: Container(
                width: tam,
                height: tam,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: CocinaColores.tintaMole,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: TextoContorno(
                  '${i + 1}',
                  tamano: tam * .55,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      }
    }
    return Stack(clipBehavior: Clip.none, children: marcas);
  }
}

/// Avisos que suben y se desvanecen: "+$25", "¡Propina!", "¡Se quemó!"...
class EventosFlotantes extends StatelessWidget {
  const EventosFlotantes({super.key, required this.g, required this.eventos});

  final GeometriaPartida g;
  final List<EventoPartida> eventos;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (final e in eventos)
            if (_texto(e) case final texto?)
              Positioned(
                left: (g.x(e.x) - 70).clamp(0.0, g.ancho - 140),
                width: 140,
                top:
                    (e.enClientes
                        ? g.finCalle * .45
                        : g.inicioEstaciones - 30) -
                    e.edad * 22 -
                    (e.tipo == TipoEvento.propina ? 30 : 0),
                child: Opacity(
                  opacity: (1 - (e.edad - .7).clamp(0.0, .5) * 2).clamp(
                    0.0,
                    1.0,
                  ),
                  child: Center(
                    child: AvisoFlotante(texto: texto, tipo: e.tipo),
                  ),
                ),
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
    TipoEvento.equivocado => 'Pedido equivocado',
    TipoEvento.seFue => '¡Se fue enojado!',
    TipoEvento.sinPlato => 'No hay plato listo',
    TipoEvento.powerUp => PowerUp.values[e.valor].nombre,
  };
}

class AvisoFlotante extends StatelessWidget {
  const AvisoFlotante({super.key, required this.texto, required this.tipo});

  final String texto;
  final TipoEvento tipo;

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
      TipoEvento.sinPlato => (
        CocinaColores.cremaTortilla,
        CocinaColores.tintaMole,
      ),
      _ => (CocinaColores.rojoJitomate, Colors.white),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
        ],
      ),
      child: Text(
        texto,
        maxLines: 1,
        style: CocinaTexto.display(16).copyWith(color: letra),
      ),
    );
  }
}

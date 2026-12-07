import 'package:flutter/material.dart';

import '../../domain/estado_partida.dart';
import 'actores.dart';
import 'estaciones.dart';
import 'geometria.dart';
import 'mostrador.dart';
import 'zona_calle.dart';

/// La escena completa de la cocina. Se redibuja en cada frame a propósito:
/// en una partida todo se mueve a la vez (paciencia, cocción, chef), así que
/// la pantalla le pasa el estado entero en lugar de observar campo por campo.
class EscenaPartida extends StatelessWidget {
  const EscenaPartida({
    super.key,
    required this.estado,
    required this.acciones,
    required this.chefs,
    this.suavizarChefs = false,
  });

  final EstadoPartida estado;
  final AccionesPartida acciones;
  final List<ChefEnEscena> chefs;

  /// `true` cuando el estado llega por red a saltos (el invitado del modo
  /// cooperativo lo recibe 10 veces por segundo): los chefs se deslizan
  /// entre una posición y la siguiente en lugar de brincar.
  final bool suavizarChefs;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final g = GeometriaPartida(constraints.biggest);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: ZonaCalle(
                g: g,
                clientes: estado.clientes,
                lugares: estado.nivel.lugares,
                alTocarCliente: acciones.cliente,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: g.finMostrador,
              bottom: 0,
              child: const PisoBarro(),
            ),
            Positioned(
              left: 0,
              top: g.finCalle,
              child: Mostrador(
                g: g,
                platos: estado.cocina.platos,
                seleccionado: estado.cocina.platoSeleccionado,
                alTocarPlato: acciones.plato,
              ),
            ),
            for (var i = 0; i < estado.chefs.length; i++)
              ChefEnPasillo(
                g: g,
                chef: estado.chefs[i],
                info: i < chefs.length ? chefs[i] : chefs.first,
                suavizar: suavizarChefs,
              ),
            Positioned(
              left: 0,
              top: g.inicioEstaciones,
              child: Estaciones(
                g: g,
                nivel: estado.nivel,
                cocina: estado.cocina,
                acciones: acciones,
              ),
            ),
            Positioned.fill(
              child: MarcadoresCola(g: g, estado: estado, chefs: chefs),
            ),
            Positioned.fill(
              child: EventosFlotantes(g: g, eventos: estado.eventos),
            ),
          ],
        );
      },
    );
  }
}

/// Piso de barro a cuadros del pasillo.
class PisoBarro extends StatelessWidget {
  const PisoBarro({super.key});

  @override
  Widget build(BuildContext context) =>
      const CustomPaint(painter: _Cuadros(), size: Size.infinite);
}

class _Cuadros extends CustomPainter {
  const _Cuadros();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFC8743F),
    );
    final oscuro = Paint()..color = const Color(0xFFB5622F);
    const lado = 20.0;
    for (var y = 0.0; y < size.height; y += lado) {
      for (var x = 0.0; x < size.width; x += lado) {
        if (((x + y) / lado).round().isOdd) {
          canvas.drawRect(Rect.fromLTWH(x, y, lado, lado), oscuro);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Cuadros old) => false;
}

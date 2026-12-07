import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../tutorial.dart';
import 'estaciones.dart';
import 'eventos.dart';
import 'geometria.dart';
import 'mostrador.dart';
import 'zona_calle.dart';

/// La escena completa: la calle con los clientes arriba y la cocina abajo
/// (fila de atrás sobre la barra de talavera y fila de enfrente en la
/// orilla de madera). Se redibuja en cada frame a propósito: en una partida
/// todo se mueve a la vez (paciencia, cocción), así que la pantalla le pasa
/// el estado entero en lugar de observar campo por campo.
class EscenaPartida extends StatelessWidget {
  const EscenaPartida({
    super.key,
    required this.estado,
    required this.acciones,
    this.tutorial,
  });

  final EstadoPartida estado;
  final AccionesPartida acciones;

  /// Primer nivel: el consejo va en la columna izquierda (freidora y
  /// postres, que ahí todavía están cerrados) y la mano señala qué tocar.
  final PasoTutorial? tutorial;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final g = GeometriaPartida(constraints.biggest);
        final k = estado.cocina;
        final nivel = estado.nivel;
        final tocar = acciones.tocar;
        final senalar = tutorial?.senalar;
        final objetivo = senalar == null ? null : centroDe(senalar, g);
        final hayCharola =
            nivel.freidora.isNotEmpty || nivel.bebidas.isNotEmpty;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: ZonaCalle(
                g: g,
                clientes: estado.clientes,
                lugares: nivel.lugares,
                alTocarCliente: (id) => tocar(AccionCocina.cliente(id)),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: g.finCalle,
              bottom: 0,
              child: BarraCocina(g: g),
            ),
            // Fila de atrás.
            Positioned.fromRect(
              rect: g.trasera(DisposicionCocina.freidora),
              child: Freidora(
                canastillas: k.freidora,
                ingredientes: nivel.freidora,
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.freidora(i)),
              ),
            ),
            Positioned.fromRect(
              rect: g.trasera(DisposicionCocina.plancha),
              child: Plancha(
                lugares: k.plancha,
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.plancha(i)),
              ),
            ),
            Positioned.fromRect(
              rect: g.tablaDeArmado(conCharola: hayCharola),
              child: TablaDeArmado(
                platos: k.platos,
                listos: [
                  for (var i = 0; i < k.platos.length; i++)
                    ReglasCocina.clienteParaPlato(estado, i) != null,
                ],
                seleccionado: k.platoSeleccionado,
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.plato(i)),
              ),
            ),
            Positioned.fromRect(
              rect: g.trasera(DisposicionCocina.bebidas),
              child: Bebidas(
                vasos: k.bebidas,
                bebidas: nivel.bebidas,
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.bebida(i)),
              ),
            ),
            // Fila de enfrente.
            Positioned.fromRect(
              rect: g.delantera(DisposicionCocina.postres),
              child: Ingredientes(
                ingredientes: nivel.postres,
                tazon: false,
                nombreCerrado: 'Postres',
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.ingrediente(i)),
              ),
            ),
            Positioned.fromRect(
              rect: g.delantera(DisposicionCocina.carneCruda),
              child: CarneCruda(
                e: g.e,
                alTocar: () =>
                    tocar(const AccionCocina.ingrediente(Ingrediente.carne)),
              ),
            ),
            Positioned.fromRect(
              rect: g.delantera(DisposicionCocina.verduras),
              child: Ingredientes(
                ingredientes: nivel.verduras,
                nombreCerrado: 'Verduras',
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.ingrediente(i)),
              ),
            ),
            Positioned.fromRect(
              rect: g.delantera(DisposicionCocina.salsas),
              child: Ingredientes(
                ingredientes: nivel.salsas,
                tazon: false,
                nombreCerrado: 'Salsas',
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.ingrediente(i)),
              ),
            ),
            Positioned.fromRect(
              rect: g.delantera(DisposicionCocina.basura),
              child: Basura(
                hayPlato:
                    k.platoSeleccionado != null &&
                    !k.platos[k.platoSeleccionado!].vacio,
                e: g.e,
                alTocar: () => tocar(const AccionCocina.basura()),
              ),
            ),
            if (hayCharola)
              Positioned.fromRect(
                rect: g.charola,
                child: CharolaEspera(
                  cosas: k.charola,
                  e: g.e,
                  alTocar: (i) => tocar(AccionCocina.charola(i)),
                ),
              ),
            Positioned.fill(
              child: EventosFlotantes(g: g, eventos: estado.eventos),
            ),
            if (tutorial case final paso?)
              Positioned(
                left: g.x(DisposicionCocina.freidora.inicio),
                width: g.anchoDe(DisposicionCocina.freidora),
                top: g.topTrasera,
                bottom: 4 * g.e,
                child: TarjetaTutorial(texto: paso.texto, e: g.e),
              ),
            if (objetivo != null)
              Positioned(
                left: objetivo.dx - 10 * g.e,
                top: objetivo.dy,
                child: ManoTutorial(tam: 46 * g.e),
              ),
          ],
        );
      },
    );
  }

  /// Dónde se dibuja lo que hace [accion] (para la mano del tutorial).
  Offset centroDe(AccionCocina accion, GeometriaPartida g) {
    final nivel = estado.nivel;
    final atras = g.topTrasera + g.altoTrasera * .5;
    final enfrente = g.topDelantera + g.altoDelantera * .5;
    return switch (accion) {
      AccionPlancha(:final lugar) => Offset(
        g.x(DisposicionCocina.lugarPlancha(lugar)),
        g.topTrasera +
            g.altoTrasera *
                (lugar < DisposicionCocina.columnasPlancha ? .3 : .72),
      ),
      AccionFreidora(:final lugar) => Offset(
        g.x(
          DisposicionCocina.centro(
            DisposicionCocina.freidora,
            lugar,
            nivel.freidora.length,
          ),
        ),
        atras,
      ),
      AccionBebida(:final lugar) => Offset(
        g.x(
          DisposicionCocina.centro(
            DisposicionCocina.bebidas,
            lugar,
            nivel.bebidas.length,
          ),
        ),
        atras,
      ),
      AccionIngrediente(:final ingrediente) => Offset(
        g.x(DisposicionCocina.ingrediente(ingrediente, nivel)),
        enfrente,
      ),
      AccionPlato(:final plato) => Offset(
        g.x(DisposicionCocina.plato(plato, estado.cocina.platos.length)),
        atras,
      ),
      AccionBasura() => Offset(
        g.x(DisposicionCocina.medio(DisposicionCocina.basura)),
        enfrente,
      ),
      AccionCliente() => Offset(g.ancho / 2, g.finCalle * .6),
      AccionCharola(:final lugar) => Offset(
        g.x(
          DisposicionCocina.centro(
            DisposicionCocina.charola,
            lugar,
            ReglasCocina.lugaresCharola,
          ),
        ),
        g.charola.center.dy,
      ),
    };
  }
}

/// La barra de la cocina: azulejo de talavera atrás, el filo turquesa de
/// la ventanilla arriba y la orilla de madera enfrente.
class BarraCocina extends StatelessWidget {
  const BarraCocina({super.key, required this.g});

  final GeometriaPartida g;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _Barra(g), size: Size.infinite);
}

class _Barra extends CustomPainter {
  _Barra(this.g);

  final GeometriaPartida g;

  @override
  void paint(Canvas canvas, Size size) {
    final e = g.e;
    final tinta = Paint()
      ..color = CocinaColores.tintaMole
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    // Azulejo de talavera.
    final azulejo = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawRect(azulejo, Paint()..color = const Color(0xFFFBF1DC));
    final lado = 30 * e;
    final linea = Paint()
      ..color = const Color(0xFFE6D6B6)
      ..strokeWidth = 1.5;
    final azul = Paint()..color = CocinaColores.turquesaTalavera;
    final morado = Paint()..color = CocinaColores.moradoJamaica;
    for (var x = 0.0; x < size.width + lado; x += lado) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linea);
      for (var y = 0.0; y < size.height; y += lado) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), linea);
        final c = Offset(x + lado / 2, y + lado / 2);
        for (final d in [
          Offset(0, -lado * .22),
          Offset(lado * .22, 0),
          Offset(0, lado * .22),
          Offset(-lado * .22, 0),
        ]) {
          canvas.drawCircle(c + d, lado * .11, azul);
        }
        canvas.drawCircle(c, lado * .08, morado);
      }
    }

    // Filo turquesa de la ventanilla.
    final filo = Rect.fromLTWH(-4, 0, size.width + 8, 9 * e);
    canvas.drawRect(filo, Paint()..color = CocinaColores.turquesaTalavera);
    canvas.drawRect(filo, tinta);

    // Orilla de madera.
    final topMadera = g.topDelantera - g.finCalle - 8 * e;
    final madera = Rect.fromLTWH(
      -4,
      topMadera,
      size.width + 8,
      size.height - topMadera + 4,
    );
    canvas.drawRect(
      madera,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFC97A3D), CocinaColores.maderaCajeta],
        ).createShader(madera),
    );
    final veta = Paint()
      ..color = const Color(0xFF9A5323)
      ..strokeWidth = 1.5;
    for (var y = topMadera + 22 * e; y < size.height; y += 22 * e) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), veta);
    }
    canvas.drawRect(madera, tinta);
    canvas.drawLine(
      Offset(0, topMadera + 4),
      Offset(size.width, topMadera + 4),
      Paint()
        ..color = const Color(0xFFE6A06A)
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_Barra old) =>
      old.g.ancho != g.ancho || old.g.alto != g.alto;
}

/// El consejo del tutorial.
class TarjetaTutorial extends StatelessWidget {
  const TarjetaTutorial({super.key, required this.texto, required this.e});

  final String texto;
  final double e;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        padding: EdgeInsets.all(8 * e),
        decoration: BoxDecoration(
          color: CocinaColores.cremaTortilla,
          borderRadius: BorderRadius.circular(14 * e),
          border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 2.5),
          ],
        ),
        child: Column(
          children: [
            Icon(
              Icons.lightbulb_rounded,
              color: CocinaColores.amarilloMostaza,
              size: 26 * e,
              shadows: const [
                Shadow(color: CocinaColores.tintaMole, blurRadius: 2),
              ],
            ),
            SizedBox(height: 4 * e),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  texto,
                  key: ValueKey(texto),
                  textAlign: TextAlign.center,
                  style: CocinaTexto.ui(tamano: 14 * e, peso: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Manita del tutorial que da toquecitos sobre lo que hay que tocar.
class ManoTutorial extends StatefulWidget {
  const ManoTutorial({super.key, this.tam = 46});

  final double tam;

  @override
  State<ManoTutorial> createState() => _ManoTutorialState();
}

class _ManoTutorialState extends State<ManoTutorial>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tam;
    final mano = Stack(
      children: [
        for (final d in const [
          Offset(-2, 0),
          Offset(2, 0),
          Offset(0, -2),
          Offset(0, 2),
          Offset(0, 4),
        ])
          Transform.translate(
            offset: d,
            child: Icon(
              Icons.touch_app_rounded,
              size: t,
              color: CocinaColores.tintaMole,
            ),
          ),
        Icon(Icons.touch_app_rounded, size: t, color: Colors.white),
      ],
    );
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, _c.value * t * .22),
          child: child,
        ),
        child: mano,
      ),
    );
  }
}

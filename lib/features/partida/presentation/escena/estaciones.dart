import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../domain/cocina.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../textos_partida.dart';

// ---------------------------------------------------------------------------
// Piezas comunes
// ---------------------------------------------------------------------------

/// Zona de toque de al menos 48 × 48 que se hunde un poco al tocarla.
class Tocable extends StatefulWidget {
  const Tocable({
    super.key,
    required this.etiqueta,
    required this.alTocar,
    required this.child,
  });

  final String etiqueta;
  final VoidCallback alTocar;
  final Widget child;

  @override
  State<Tocable> createState() => _TocableState();
}

class _TocableState extends State<Tocable> {
  // Estado visual del gesto, no de la app: no va en un provider.
  bool _hundido = false;

  void _hundir(bool valor) {
    if (_hundido != valor) setState(() => _hundido = valor);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.etiqueta,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _hundir(true),
        onTapUp: (_) => _hundir(false),
        onTapCancel: () => _hundir(false),
        onTap: widget.alTocar,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: AnimatedScale(
            scale: _hundido ? .92 : 1,
            duration: const Duration(milliseconds: 90),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Lo que se está cocinando, con su relojito en la esquina, vapor mientras
/// se cocina y humo cuando se quema.
class EnLaLumbre extends StatelessWidget {
  const EnLaLumbre({super.key, required this.coccion, required this.tam});

  final Coccion coccion;
  final double tam;

  @override
  Widget build(BuildContext context) {
    final estado = ReglasCocina.estado(coccion);
    final avance = estado == EstadoCoccion.quemandose
        ? ReglasCocina.margenQuemado(coccion)
        : ReglasCocina.progreso(coccion);
    final reloj = tam * .34;
    return SizedBox.square(
      dimension: tam,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (estado == EstadoCoccion.listo)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: CocinaColores.verdeAguacate.withValues(alpha: .55),
                      blurRadius: tam * .25,
                    ),
                  ],
                ),
              ),
            ),
          IngredienteIcono(
            ingrediente: coccion.ingrediente,
            punto: ReglasCocina.punto(coccion),
            tam: tam,
          ),
          if (estado == EstadoCoccion.cocinando ||
              estado == EstadoCoccion.listo)
            Positioned(
              left: tam * .25,
              top: -tam * .3,
              child: Vapor(tam: tam * .5),
            ),
          if (estado == EstadoCoccion.quemandose ||
              estado == EstadoCoccion.quemado)
            Positioned(
              left: tam * .3,
              top: -tam * .05,
              child: Humo(tam: tam * .4),
            ),
          if (estado != EstadoCoccion.crudo && estado != EstadoCoccion.quemado)
            Positioned(
              right: -reloj * .2,
              top: tam * .02,
              child: RelojCoccion(estado: estado, avance: avance, tam: reloj),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fila de atrás
// ---------------------------------------------------------------------------

/// Parrilla de 2 × 2. Los lugares que todavía no se compran llevan candado.
class Plancha extends StatelessWidget {
  const Plancha({
    super.key,
    required this.lugares,
    required this.e,
    required this.alTocar,
    this.ocultar = const {},
  });

  final List<Coccion?> lugares;
  final double e;
  final void Function(int lugar) alTocar;

  /// Lugares a los que todavía va volando una carne: se dibujan vacíos
  /// hasta que llega.
  final Set<int> ocultar;

  @override
  Widget build(BuildContext context) {
    const columnas = 2;
    const filas = ReglasCocina.lugaresParrilla ~/ columnas;
    return Semantics(
      label: 'Plancha',
      container: true,
      child: Container(
        padding: EdgeInsets.all(6 * e),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF05A43), CocinaColores.rojoJitomate],
          ),
          borderRadius: BorderRadius.circular(14 * e),
          border: Border.all(color: CocinaColores.tintaMole, width: 3),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 4)),
          ],
        ),
        child: Container(
          padding: EdgeInsets.all(3 * e),
          decoration: BoxDecoration(
            color: const Color(0xFF2B2725),
            borderRadius: BorderRadius.circular(8 * e),
            border: Border.all(color: CocinaColores.tintaMole, width: 2),
          ),
          child: Column(
            children: [
              for (var f = 0; f < filas; f++)
                Expanded(
                  child: Row(
                    children: [
                      for (var c = 0; c < columnas; c++)
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(2.5 * e),
                            child: _LugarParrilla(
                              lugar: f * columnas + c,
                              coccion:
                                  f * columnas + c < lugares.length &&
                                      !ocultar.contains(f * columnas + c)
                                  ? lugares[f * columnas + c]
                                  : null,
                              cerrado: f * columnas + c >= lugares.length,
                              e: e,
                              alTocar: alTocar,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LugarParrilla extends StatelessWidget {
  const _LugarParrilla({
    required this.lugar,
    required this.coccion,
    required this.cerrado,
    required this.e,
    required this.alTocar,
  });

  final int lugar;
  final Coccion? coccion;
  final bool cerrado;
  final double e;
  final void Function(int lugar) alTocar;

  @override
  Widget build(BuildContext context) {
    final fondo = ClipRRect(
      borderRadius: BorderRadius.circular(6 * e),
      child: CustomPaint(painter: _Rejilla(cerrado: cerrado)),
    );
    if (cerrado) {
      return Semantics(
        label: 'Lugar ${lugar + 1} de la plancha, se abre con una mejora',
        child: Stack(
          fit: StackFit.expand,
          children: [
            fondo,
            Center(
              child: Icon(
                Icons.lock_rounded,
                size: 22 * e,
                color: CocinaColores.cremaTortilla.withValues(alpha: .45),
              ),
            ),
          ],
        ),
      );
    }
    final c = coccion;
    return Tocable(
      etiqueta: c == null
          ? 'Lugar ${lugar + 1} de la plancha, vacío'
          : 'Carne en el lugar ${lugar + 1}',
      alTocar: () => alTocar(lugar),
      child: LayoutBuilder(
        builder: (context, caja) {
          final tam = (caja.maxHeight * 1.3).clamp(0.0, caja.maxWidth * .78);
          return Stack(
            fit: StackFit.expand,
            clipBehavior: Clip.none,
            children: [
              fondo,
              if (c != null)
                Center(
                  child: Aparece(
                    child: EnLaLumbre(coccion: c, tam: tam),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Rejilla de la parrilla con el brillo de las brasas.
class _Rejilla extends CustomPainter {
  const _Rejilla({required this.cerrado});

  final bool cerrado;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: cerrado
              ? const [Color(0xFF4A4442), Color(0xFF3A3533)]
              : const [Color(0xFF3A2A22), Color(0xFF8A3A1A)],
        ).createShader(rect),
    );
    final barra = Paint()
      ..color = cerrado ? const Color(0xFF5A5452) : const Color(0xFF1C1816)
      ..strokeWidth = size.width * .035;
    final paso = size.width / 7;
    for (var x = paso / 2; x < size.width; x += paso) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), barra);
    }
  }

  @override
  bool shouldRepaint(_Rejilla old) => old.cerrado != cerrado;
}

/// Vitroleros de aguas frescas con su vaso abajo, que se llena con el
/// tiempo.
class Bebidas extends StatelessWidget {
  const Bebidas({
    super.key,
    required this.vasos,
    required this.bebidas,
    required this.e,
    required this.alTocar,
  });

  final List<Coccion?> vasos;
  final List<Ingrediente> bebidas;
  final double e;
  final void Function(int lugar) alTocar;

  static Color colorDe(Ingrediente bebida) => switch (bebida) {
    Ingrediente.horchata => const Color(0xFFF3E9D2),
    Ingrediente.jamaica => const Color(0xFFB0245A),
    _ => const Color(0xFF6A3418),
  };

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Aguas frescas',
      container: true,
      child: Row(
        children: [
          for (var i = 0; i < bebidas.length; i++)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 2 * e),
                child: Tocable(
                  etiqueta: bebidas[i].nombre,
                  alTocar: () => alTocar(i),
                  child: _Vitrolero(
                    bebida: bebidas[i],
                    vaso: i < vasos.length ? vasos[i] : null,
                    e: e,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Vitrolero extends StatelessWidget {
  const _Vitrolero({required this.bebida, required this.vaso, required this.e});

  final Ingrediente bebida;
  final Coccion? vaso;
  final double e;

  @override
  Widget build(BuildContext context) {
    final v = vaso;
    final estado = v == null ? null : ReglasCocina.estado(v);
    final lleno = v == null ? 0.0 : ReglasCocina.progreso(v);
    return LayoutBuilder(
      builder: (context, caja) {
        final ancho = caja.maxWidth;
        final altoJarra = caja.maxHeight * .56;
        final tamVaso = (caja.maxHeight * .44).clamp(0.0, ancho * .95);
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            // Jarra con el agua fresca.
            Positioned(
              top: altoJarra * .1,
              child: Container(
                width: ancho * .86,
                height: altoJarra * .86,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFFEAF6F8),
                      Bebidas.colorDe(bebida),
                      Bebidas.colorDe(bebida),
                    ],
                    stops: const [.2, .22, 1],
                  ),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(10 * e),
                    bottom: Radius.circular(14 * e),
                  ),
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                ),
                child: Align(
                  alignment: const Alignment(-.55, .1),
                  child: Container(
                    width: 4 * e,
                    height: altoJarra * .4,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .55),
                      borderRadius: BorderRadius.circular(2 * e),
                    ),
                  ),
                ),
              ),
            ),
            // Tapa.
            Positioned(
              top: 0,
              child: Container(
                width: ancho * .64,
                height: altoJarra * .18,
                decoration: BoxDecoration(
                  color: CocinaColores.turquesaTalavera,
                  borderRadius: BorderRadius.circular(6 * e),
                  border: Border.all(color: CocinaColores.tintaMole, width: 2),
                ),
              ),
            ),
            // Llave.
            Positioned(
              top: altoJarra * .9,
              child: Container(
                width: 10 * e,
                height: 9 * e,
                decoration: BoxDecoration(
                  color: const Color(0xFF9DABB3),
                  borderRadius: BorderRadius.circular(3 * e),
                  border: Border.all(color: CocinaColores.tintaMole, width: 2),
                ),
              ),
            ),
            // Vaso.
            Positioned(
              bottom: 0,
              child: SizedBox.square(
                dimension: tamVaso,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Opacity(
                      opacity: v == null ? .45 : 1,
                      child: IngredienteIcono(
                        ingrediente: bebida,
                        llenado: lleno,
                        tam: tamVaso,
                      ),
                    ),
                    if (estado == EstadoCoccion.listo)
                      Positioned(
                        right: -tamVaso * .1,
                        top: 0,
                        child: Palomita(tam: tamVaso * .36),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Fila de enfrente
// ---------------------------------------------------------------------------

/// Charola de acero con carne cruda: un toque la pone en la plancha.
class CarneCruda extends StatelessWidget {
  const CarneCruda({super.key, required this.e, required this.alTocar});

  final double e;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Tocable(
      etiqueta: 'Carne cruda: a la plancha',
      alTocar: alTocar,
      child: LayoutBuilder(
        builder: (context, caja) {
          final tam = (caja.maxHeight * .8).clamp(0.0, caja.maxWidth * .4);
          return Container(
            margin: EdgeInsets.symmetric(vertical: 4 * e),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFE3EAEE), Color(0xFFAEBBC2)],
              ),
              borderRadius: BorderRadius.circular(12 * e),
              border: Border.all(color: CocinaColores.tintaMole, width: 3),
              boxShadow: const [
                BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                for (final dx in const [-.5, .5, 0.0])
                  Transform.translate(
                    offset: Offset(dx * tam * .9, -dx.abs() * tam * .1),
                    child: IngredienteIcono(
                      ingrediente: Ingrediente.carne,
                      punto: 0,
                      tam: tam,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Bote de basura: tira el plato seleccionado. Late cuando hay uno.
class Basura extends StatelessWidget {
  const Basura({
    super.key,
    required this.hayPlato,
    required this.e,
    required this.alTocar,
  });

  final bool hayPlato;
  final double e;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final bote = LayoutBuilder(
      builder: (context, caja) {
        final ancho = (caja.maxWidth * .8).clamp(0.0, caja.maxHeight * .7);
        return Center(
          child: SizedBox(
            width: ancho,
            height: ancho * 1.25,
            child: Column(
              children: [
                Container(
                  height: ancho * .26,
                  decoration: BoxDecoration(
                    color: hayPlato
                        ? CocinaColores.rojoJitomate
                        : CocinaColores.verdeAguacate,
                    borderRadius: BorderRadius.circular(6 * e),
                    border: Border.all(
                      color: CocinaColores.tintaMole,
                      width: 2.5,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: ancho * .06),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFAEBBC2), Color(0xFF7E8A91)],
                      ),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(8 * e),
                      ),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 2.5,
                      ),
                    ),
                    child: Icon(
                      Icons.delete_rounded,
                      size: ancho * .5,
                      color: CocinaColores.tintaMole.withValues(alpha: .55),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    return Tocable(
      etiqueta: hayPlato
          ? 'Basura: tirar el plato seleccionado'
          : 'Basura (primero toca un plato)',
      alTocar: alTocar,
      child: Parpadeo(activo: hayPlato, child: bote),
    );
  }
}

/// Hace crecer a su hijo con un rebote la primera vez que aparece (lo que
/// acaba de caer en la parrilla, en un plato o en una charola).
class Aparece extends StatelessWidget {
  const Aparece({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: .55, end: 1),
    duration: const Duration(milliseconds: 260),
    curve: Curves.easeOutBack,
    builder: (context, escala, child) =>
        Transform.scale(scale: escala, child: child),
    child: child,
  );
}

// ---------------------------------------------------------------------------
// Freidora
// ---------------------------------------------------------------------------

/// Freidora de acero: una tina de aceite por cada cosa que se fríe, con su
/// canastilla de alambre. Las papas o los aros se ven adentro, cada vez más
/// dorados, y el aceite burbujea mientras se fríen.
class Freidora extends StatelessWidget {
  const Freidora({
    super.key,
    required this.canastillas,
    required this.ingredientes,
    required this.e,
    required this.alTocar,
  });

  final List<Coccion?> canastillas;
  final List<Ingrediente> ingredientes;
  final double e;
  final void Function(int lugar) alTocar;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Freidora',
      container: true,
      child: Container(
        padding: EdgeInsets.fromLTRB(5 * e, 8 * e, 5 * e, 6 * e),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3EAEE), Color(0xFF9DABB3)],
          ),
          borderRadius: BorderRadius.circular(12 * e),
          border: Border.all(color: CocinaColores.tintaMole, width: 3),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            for (var i = 0; i < ingredientes.length; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2 * e),
                  child: Tocable(
                    etiqueta: ingredientes[i].nombre,
                    alTocar: () => alTocar(i),
                    child: _Tina(
                      coccion: i < canastillas.length ? canastillas[i] : null,
                      ingrediente: ingredientes[i],
                      e: e,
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

class _Tina extends StatelessWidget {
  const _Tina({
    required this.coccion,
    required this.ingrediente,
    required this.e,
  });

  final Coccion? coccion;
  final Ingrediente ingrediente;
  final double e;

  @override
  Widget build(BuildContext context) {
    final c = coccion;
    final estado = c == null ? null : ReglasCocina.estado(c);
    final friendo =
        estado == EstadoCoccion.cocinando ||
        estado == EstadoCoccion.listo ||
        estado == EstadoCoccion.quemandose;
    return LayoutBuilder(
      builder: (context, caja) {
        final w = caja.maxWidth;
        final h = caja.maxHeight;
        final reloj = (w * .36).clamp(16.0, 30.0 * e);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            // La tina de aceite.
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: h * .62,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFF2C14E), Color(0xFFB9761E)],
                  ),
                  borderRadius: BorderRadius.circular(8 * e),
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                ),
                child: friendo
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(6 * e),
                        child: const Burbujas(),
                      )
                    : null,
              ),
            ),
            // La canastilla: dentro del aceite si está friendo, colgada
            // arriba si está vacía.
            AnimatedPositioned(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              left: w * .06,
              right: w * .06,
              top: c == null ? 0 : h * .22,
              height: h * .6,
              child: CustomPaint(
                painter: _Canastilla(
                  ingrediente: ingrediente,
                  punto: c == null ? null : ReglasCocina.punto(c),
                  e: e,
                ),
              ),
            ),
            if (estado == EstadoCoccion.listo ||
                estado == EstadoCoccion.cocinando)
              Positioned(
                left: w * .2,
                top: -h * .12,
                child: Vapor(tam: w * .6),
              ),
            if (estado == EstadoCoccion.quemandose ||
                estado == EstadoCoccion.quemado)
              Positioned(
                left: w * .25,
                top: -h * .05,
                child: Humo(tam: w * .5),
              ),
            if (c != null &&
                estado != EstadoCoccion.crudo &&
                estado != EstadoCoccion.quemado)
              Positioned(
                right: -reloj * .25,
                top: h * .14,
                child: RelojCoccion(
                  estado: estado!,
                  avance: estado == EstadoCoccion.quemandose
                      ? ReglasCocina.margenQuemado(c)
                      : ReglasCocina.progreso(c),
                  tam: reloj,
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Canastilla de alambre con mango; adentro, papas (palitos) o aros, del
/// color de su punto (sin [punto], vacía).
class _Canastilla extends CustomPainter {
  _Canastilla({
    required this.ingrediente,
    required this.punto,
    required this.e,
  });

  final Ingrediente ingrediente;
  final double? punto;
  final double e;

  static Color colorFrito(double punto) {
    const crudo = Color(0xFFF7E9BC);
    const listo = Color(0xFFFFC229);
    const quemado = Color(0xFF4A3020);
    return punto <= 1
        ? Color.lerp(crudo, listo, punto)!
        : Color.lerp(listo, quemado, punto - 1)!;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final tinta = Paint()
      ..color = CocinaColores.tintaMole
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeJoin = StrokeJoin.round;
    final cesta = Rect.fromLTWH(
      size.width * .06,
      size.height * .3,
      size.width * .88,
      size.height * .66,
    );
    // Mango.
    canvas.drawLine(
      Offset(size.width * .5, size.height * .3),
      Offset(size.width * .5, 0),
      Paint()
        ..color = CocinaColores.tintaMole
        ..strokeWidth = 4 * e
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawLine(
      Offset(size.width * .5, size.height * .02),
      Offset(size.width * .5, size.height * .14),
      Paint()
        ..color = CocinaColores.rojoJitomate
        ..strokeWidth = 7 * e
        ..strokeCap = StrokeCap.round,
    );

    // Lo que se fríe.
    final p = punto;
    if (p != null) {
      final color = colorFrito(p);
      final relleno = Paint()..color = color;
      canvas.save();
      canvas.clipRRect(RRect.fromRectAndRadius(cesta, Radius.circular(6 * e)));
      if (ingrediente == Ingrediente.aros) {
        final r = cesta.width * .2;
        for (final (dx, dy) in [(.3, .45), (.68, .42), (.5, .75)]) {
          final c = Offset(
            cesta.left + cesta.width * dx,
            cesta.top + cesta.height * dy,
          );
          canvas.drawCircle(
            c,
            r,
            Paint()
              ..color = CocinaColores.tintaMole
              ..style = PaintingStyle.stroke
              ..strokeWidth = r * .75,
          );
          canvas.drawCircle(
            c,
            r,
            Paint()
              ..color = color
              ..style = PaintingStyle.stroke
              ..strokeWidth = r * .45,
          );
        }
      } else {
        final ancho = cesta.width * .13;
        const palitos = [
          (.16, -.35, .9),
          (.32, .25, .95),
          (.46, -.15, 1.0),
          (.6, .35, .9),
          (.74, -.25, .95),
          (.86, .2, .85),
          (.24, .1, .7),
          (.68, -.05, .75),
        ];
        for (final (x, giro, largo) in palitos) {
          final centro = Offset(
            cesta.left + cesta.width * x,
            cesta.top + cesta.height * .55,
          );
          canvas.save();
          canvas.translate(centro.dx, centro.dy);
          canvas.rotate(giro);
          final palo = RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: ancho,
              height: cesta.height * largo,
            ),
            Radius.circular(ancho * .3),
          );
          canvas.drawRRect(palo, relleno);
          canvas.drawRRect(palo, tinta..strokeWidth = 1.6);
          canvas.restore();
        }
      }
      canvas.restore();
    }

    // La rejilla de alambre.
    final alambre = Paint()
      ..color = const Color(0xFF5C6B72)
      ..strokeWidth = 1.4;
    for (var x = cesta.left; x <= cesta.right; x += cesta.width / 6) {
      canvas.drawLine(Offset(x, cesta.top), Offset(x, cesta.bottom), alambre);
    }
    for (var y = cesta.top; y <= cesta.bottom; y += cesta.height / 4) {
      canvas.drawLine(Offset(cesta.left, y), Offset(cesta.right, y), alambre);
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(cesta, Radius.circular(6 * e)),
      tinta..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(_Canastilla old) =>
      old.punto != punto || old.ingrediente != ingrediente || old.e != e;
}

/// Burbujas de aceite que suben y revientan.
class Burbujas extends StatefulWidget {
  const Burbujas({super.key});

  @override
  State<Burbujas> createState() => _BurbujasState();
}

class _BurbujasState extends State<Burbujas>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _PintaBurbujas(_c), size: Size.infinite);
}

class _PintaBurbujas extends CustomPainter {
  _PintaBurbujas(this.t) : super(repaint: t);

  final Animation<double> t;

  @override
  void paint(Canvas canvas, Size size) {
    final borde = Paint()
      ..color = const Color(0xFF8A5A1A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final brillo = Paint()..color = const Color(0xFFFFE7A3);
    for (var k = 0; k < 7; k++) {
      final fase = (t.value + k * .37) % 1;
      final x = size.width * ((k * .29 + .08) % 1);
      final y = size.height * (1 - fase);
      final r = size.width * (.035 + .02 * (k % 3)) * (1 - fase * .4);
      canvas.drawCircle(Offset(x, y), r, brillo);
      canvas.drawCircle(Offset(x, y), r, borde);
    }
  }

  @override
  bool shouldRepaint(_PintaBurbujas old) => false;
}

// ---------------------------------------------------------------------------
// Lugares de espera
// ---------------------------------------------------------------------------

/// Escurridor de acero junto a la freidora: las papas y los aros listos que
/// nadie ha pedido esperan aquí en su cono, sin quemarse.
class Escurridor extends StatelessWidget {
  const Escurridor({
    super.key,
    required this.cosas,
    required this.e,
    required this.alTocar,
    this.ocultar = const {},
  });

  final List<Ingrediente> cosas;
  final double e;
  final void Function(int lugar) alTocar;
  final Set<int> ocultar;

  @override
  Widget build(BuildContext context) => _LugaresDeEspera(
    nombre: 'Escurridor',
    cosas: cosas,
    lugares: ReglasCocina.lugaresEscurridor,
    e: e,
    alTocar: alTocar,
    ocultar: ocultar,
    fondo: const [Color(0xFFE3EAEE), Color(0xFFAEBBC2)],
    hueco: const Color(0xFF8E9AA0),
    redondo: false,
  );
}

/// Tabla de madera junto a las aguas: los vasos llenos esperan aquí en su
/// posavasos.
class CharolaAguas extends StatelessWidget {
  const CharolaAguas({
    super.key,
    required this.cosas,
    required this.e,
    required this.alTocar,
    this.ocultar = const {},
  });

  final List<Ingrediente> cosas;
  final double e;
  final void Function(int lugar) alTocar;
  final Set<int> ocultar;

  @override
  Widget build(BuildContext context) => _LugaresDeEspera(
    nombre: 'Charola de aguas',
    cosas: cosas,
    lugares: ReglasCocina.lugaresCharola,
    e: e,
    alTocar: alTocar,
    ocultar: ocultar,
    fondo: const [Color(0xFFD08A4E), CocinaColores.maderaCajeta],
    hueco: const Color(0xFF8E4A1F),
    redondo: true,
  );
}

class _LugaresDeEspera extends StatelessWidget {
  const _LugaresDeEspera({
    required this.nombre,
    required this.cosas,
    required this.lugares,
    required this.e,
    required this.alTocar,
    required this.ocultar,
    required this.fondo,
    required this.hueco,
    required this.redondo,
  });

  final String nombre;
  final List<Ingrediente> cosas;
  final int lugares;
  final double e;
  final void Function(int lugar) alTocar;
  final Set<int> ocultar;
  final List<Color> fondo;
  final Color hueco;
  final bool redondo;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: nombre,
      container: true,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4 * e),
        padding: EdgeInsets.all(4 * e),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: fondo,
          ),
          borderRadius: BorderRadius.circular(14 * e),
          border: Border.all(color: CocinaColores.tintaMole, width: 3),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
          ],
        ),
        child: Row(
          children: [
            for (var i = 0; i < lugares; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(2 * e),
                  child: LayoutBuilder(
                    builder: (context, caja) {
                      final tam = (caja.maxHeight * .92).clamp(
                        0.0,
                        caja.maxWidth * 1.05,
                      );
                      final lugar = Container(
                        decoration: BoxDecoration(
                          color: hueco.withValues(alpha: .5),
                          shape: redondo ? BoxShape.circle : BoxShape.rectangle,
                          borderRadius: redondo
                              ? null
                              : BorderRadius.circular(8 * e),
                        ),
                      );
                      final cosa = i < cosas.length && !ocultar.contains(i)
                          ? cosas[i]
                          : null;
                      if (cosa == null) return lugar;
                      return Tocable(
                        etiqueta: '${cosa.nombre}, esperando cliente',
                        alTocar: () => alTocar(i),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Positioned.fill(child: lugar),
                            Aparece(
                              child: IngredienteIcono(
                                ingrediente: cosa,
                                tam: tam,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fila de enfrente
// ---------------------------------------------------------------------------

/// Tazones de talavera (queso y verduras) y botellas de salsa, en una fila
/// debajo de los platos. Un toque lo pone en el plato que le sirva.
class Tazones extends StatelessWidget {
  const Tazones({
    super.key,
    required this.ingredientes,
    required this.e,
    required this.alTocar,
  });

  final List<Ingrediente> ingredientes;
  final double e;
  final void Function(Ingrediente ingrediente) alTocar;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final i in ingredientes)
          Expanded(
            child: Tocable(
              etiqueta: i.nombre,
              alTocar: () => alTocar(i),
              child: LayoutBuilder(
                builder: (context, caja) {
                  if (i.estacion == Estacion.salsas) {
                    final tam = (caja.maxHeight * .95).clamp(
                      0.0,
                      caja.maxWidth * 1.1,
                    );
                    return Center(
                      child: IngredienteIcono(ingrediente: i, tam: tam),
                    );
                  }
                  final tam = (caja.maxWidth * .9).clamp(
                    0.0,
                    caja.maxHeight * .84,
                  );
                  return Center(
                    child: Container(
                      width: tam,
                      height: tam,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CocinaColores.cremaTortilla,
                        border: Border.all(
                          color: CocinaColores.turquesaTalavera,
                          width: tam * .09,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: CocinaColores.tintaMole,
                            spreadRadius: 2,
                          ),
                          BoxShadow(
                            color: CocinaColores.tintaMole,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: IngredienteIcono(ingrediente: i, tam: tam * .74),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

/// Postres listos para darse: un toque y se lo lleva quien lo pidió.
class Postres extends StatelessWidget {
  const Postres({
    super.key,
    required this.postres,
    required this.e,
    required this.alTocar,
  });

  final List<Ingrediente> postres;
  final double e;
  final void Function(Ingrediente postre) alTocar;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final p in postres)
          Expanded(
            child: Tocable(
              etiqueta: p.nombre,
              alTocar: () => alTocar(p),
              child: LayoutBuilder(
                builder: (context, caja) {
                  final tam = (caja.maxWidth * .95).clamp(
                    0.0,
                    caja.maxHeight * .9,
                  );
                  return Center(
                    child: IngredienteIcono(ingrediente: p, tam: tam),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Decoración
// ---------------------------------------------------------------------------

/// Maceta de talavera con un nopal, para los huecos de la barra.
class Maceta extends StatelessWidget {
  const Maceta({super.key, required this.alto});

  final double alto;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(size: Size(alto * .7, alto), painter: _Maceta()),
  );
}

class _Maceta extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final tinta = Paint()
      ..color = CocinaColores.tintaMole
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeJoin = StrokeJoin.round;
    final verde = Paint()..color = CocinaColores.verdeAguacate;
    // Pencas del nopal.
    for (final (cx, cy, rx, ry) in [
      (.5, .38, .2, .24),
      (.28, .2, .13, .16),
      (.72, .16, .12, .15),
    ]) {
      final r = Rect.fromCenter(
        center: Offset(s.width * cx, s.height * cy),
        width: s.width * rx * 2,
        height: s.height * ry * 2,
      );
      canvas.drawOval(r, verde);
      canvas.drawOval(r, tinta);
    }
    final espina = Paint()
      ..color = CocinaColores.cremaTortilla
      ..strokeWidth = 1.5;
    for (final (x, y) in [(.45, .32), (.56, .42), (.3, .18), (.7, .14)]) {
      canvas.drawLine(
        Offset(s.width * x, s.height * y),
        Offset(s.width * x + 3, s.height * y - 3),
        espina,
      );
    }
    // Flor de nopal.
    canvas.drawCircle(
      Offset(s.width * .72, s.height * .03),
      s.width * .07,
      Paint()..color = CocinaColores.rosaMexicano,
    );
    // Maceta de talavera.
    final maceta = Path()
      ..moveTo(s.width * .12, s.height * .58)
      ..lineTo(s.width * .88, s.height * .58)
      ..lineTo(s.width * .76, s.height)
      ..lineTo(s.width * .24, s.height)
      ..close();
    canvas.drawPath(maceta, Paint()..color = CocinaColores.cremaTortilla);
    canvas.drawCircle(
      Offset(s.width * .5, s.height * .78),
      s.width * .1,
      Paint()..color = CocinaColores.turquesaTalavera,
    );
    canvas.drawPath(maceta, tinta);
    canvas.drawRect(
      Rect.fromLTWH(
        s.width * .08,
        s.height * .55,
        s.width * .84,
        s.height * .08,
      ),
      Paint()..color = CocinaColores.turquesaTalavera,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        s.width * .08,
        s.height * .55,
        s.width * .84,
        s.height * .08,
      ),
      tinta,
    );
  }

  @override
  bool shouldRepaint(_Maceta old) => false;
}

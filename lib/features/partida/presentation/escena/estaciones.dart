import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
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

/// Estación que el nivel todavía no abre: tapa con candado.
class EstacionCerrada extends StatelessWidget {
  const EstacionCerrada({super.key, required this.nombre, required this.e});

  final String nombre;
  final double e;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$nombre, todavía cerrada',
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFCFC3B4),
          borderRadius: BorderRadius.circular(12 * e),
          border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
          ],
        ),
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: EdgeInsets.all(4 * e),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.lock_rounded,
                  size: 26 * e,
                  color: CocinaColores.tintaMole.withValues(alpha: .55),
                ),
                Text(
                  nombre,
                  style: CocinaTexto.ui(
                    tamano: 11 * e,
                    peso: FontWeight.w700,
                    color: CocinaColores.tintaMole.withValues(alpha: .6),
                  ),
                ),
              ],
            ),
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
  });

  final List<Coccion?> lugares;
  final double e;
  final void Function(int lugar) alTocar;

  @override
  Widget build(BuildContext context) {
    const columnas = DisposicionCocina.columnasPlancha;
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
                              coccion: f * columnas + c < lugares.length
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
                  child: EnLaLumbre(coccion: c, tam: tam),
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

/// Freidora de acero con una canastilla por cada cosa que se fríe.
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
    if (ingredientes.isEmpty) return EstacionCerrada(nombre: 'Freidora', e: e);
    return Semantics(
      label: 'Freidora',
      container: true,
      child: Container(
        padding: EdgeInsets.fromLTRB(5 * e, 6 * e, 5 * e, 14 * e),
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
                    child: _Canastilla(
                      coccion: i < canastillas.length ? canastillas[i] : null,
                      vacio: ingredientes[i],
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

class _Canastilla extends StatelessWidget {
  const _Canastilla({
    required this.coccion,
    required this.vacio,
    required this.e,
  });

  final Coccion? coccion;
  final Ingrediente vacio;
  final double e;

  @override
  Widget build(BuildContext context) {
    final c = coccion;
    return LayoutBuilder(
      builder: (context, caja) {
        final tam = (caja.maxWidth * .92).clamp(0.0, caja.maxHeight * .8);
        return Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFF6C863), Color(0xFFD9962A)],
            ),
            borderRadius: BorderRadius.circular(8 * e),
            border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
          ),
          alignment: Alignment.center,
          child: c == null
              ? Opacity(
                  opacity: .4,
                  child: IngredienteIcono(ingrediente: vacio, tam: tam),
                )
              : EnLaLumbre(coccion: c, tam: tam),
        );
      },
    );
  }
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
    if (bebidas.isEmpty) return EstacionCerrada(nombre: 'Aguas frescas', e: e);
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

/// Tazones de talavera (queso y verduras), botellas de salsa o postres. Un
/// toque lo pone en el plato que le sirva (o se lo da al cliente, si es
/// postre).
class Ingredientes extends StatelessWidget {
  const Ingredientes({
    super.key,
    required this.ingredientes,
    required this.e,
    required this.alTocar,
    required this.nombreCerrado,
    this.tazon = true,
  });

  final List<Ingrediente> ingredientes;
  final double e;
  final void Function(Ingrediente ingrediente) alTocar;
  final String nombreCerrado;

  /// `false` = de pie, sin tazón (botellas y postres).
  final bool tazon;

  @override
  Widget build(BuildContext context) {
    if (ingredientes.isEmpty) {
      return EstacionCerrada(nombre: nombreCerrado, e: e);
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        for (final i in ingredientes)
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 72 * e),
              child: Tocable(
                etiqueta: i.nombre,
                alTocar: () => alTocar(i),
                child: LayoutBuilder(
                  builder: (context, caja) {
                    final tam = (caja.maxWidth * .96).clamp(
                      0.0,
                      caja.maxHeight * (tazon ? .82 : .95),
                    );
                    if (!tazon) {
                      return Center(
                        child: IngredienteIcono(ingrediente: i, tam: tam),
                      );
                    }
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
          ),
      ],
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

/// Charola de madera en la ventanilla donde esperan las papas, los aros y
/// las bebidas que nadie ha pedido todavía. Ahí ya no se queman; un toque
/// se lo da al cliente que lo pida.
class CharolaEspera extends StatelessWidget {
  const CharolaEspera({
    super.key,
    required this.cosas,
    required this.e,
    required this.alTocar,
  });

  final List<Ingrediente> cosas;
  final double e;
  final void Function(int lugar) alTocar;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Charola de espera',
      container: true,
      child: Container(
        padding: EdgeInsets.all(4 * e),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFD08A4E), CocinaColores.maderaCajeta],
          ),
          borderRadius: BorderRadius.circular(12 * e),
          border: Border.all(color: CocinaColores.tintaMole, width: 3),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
          ],
        ),
        child: Row(
          children: [
            for (var i = 0; i < ReglasCocina.lugaresCharola; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2 * e),
                  child: i < cosas.length
                      ? Tocable(
                          etiqueta: '${cosas[i].nombre} en la charola',
                          alTocar: () => alTocar(i),
                          child: _LugarCharola(e: e, cosa: cosas[i]),
                        )
                      : _LugarCharola(e: e),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LugarCharola extends StatelessWidget {
  const _LugarCharola({required this.e, this.cosa});

  final double e;
  final Ingrediente? cosa;

  @override
  Widget build(BuildContext context) {
    final c = cosa;
    return LayoutBuilder(
      builder: (context, caja) {
        final tam = (caja.maxHeight * .95).clamp(0.0, caja.maxWidth * .95);
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF8E4A1F).withValues(alpha: .55),
            borderRadius: BorderRadius.circular(8 * e),
          ),
          alignment: Alignment.center,
          child: c == null ? null : IngredienteIcono(ingrediente: c, tam: tam),
        );
      },
    );
  }
}

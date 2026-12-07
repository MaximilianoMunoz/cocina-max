import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../domain/cocina.dart';
import '../../domain/ingrediente.dart';
import '../../domain/nivel.dart';
import '../../domain/reglas_cocina.dart';
import '../textos_partida.dart';
import 'geometria.dart';

/// La fila de estaciones de la cocina, de izquierda a derecha.
class Estaciones extends StatelessWidget {
  const Estaciones({
    super.key,
    required this.g,
    required this.nivel,
    required this.cocina,
    required this.acciones,
  });

  final GeometriaPartida g;
  final Nivel nivel;
  final Cocina cocina;
  final AccionesPartida acciones;

  @override
  Widget build(BuildContext context) {
    final icono = g.altoEstaciones * .36;
    return SizedBox(
      width: g.ancho,
      height: g.altoEstaciones,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          EstacionCocina(
            g: g,
            tramo: DisposicionCocina.bebidas,
            superficie: const [Color(0xFFE3EAEE), Color(0xFFAEBBC2)],
            frente: CocinaColores.rosaMexicano,
            nombre: 'Bebidas',
            items: [
              for (var i = 0; i < cocina.bebidas.length; i++)
                Tocable(
                  etiqueta: nivel.bebidas[i].nombre,
                  alTocar: () => acciones.bebida(i),
                  child: _Coccion(
                    coccion: cocina.bebidas[i],
                    vacio: nivel.bebidas[i],
                    tam: icono,
                  ),
                ),
            ],
          ),
          EstacionCocina(
            g: g,
            tramo: DisposicionCocina.freidora,
            superficie: const [Color(0xFFD5DDE2), Color(0xFF9DABB3)],
            frente: const Color(0xFF7E8A91),
            nombre: 'Freidora',
            items: [
              for (var i = 0; i < cocina.freidora.length; i++)
                Tocable(
                  etiqueta: nivel.freidora[i].nombre,
                  alTocar: () => acciones.freidora(i),
                  child: _Aceite(
                    tam: icono * 1.15,
                    child: _Coccion(
                      coccion: cocina.freidora[i],
                      vacio: nivel.freidora[i],
                      tam: icono,
                    ),
                  ),
                ),
            ],
          ),
          EstacionCocina(
            g: g,
            tramo: DisposicionCocina.plancha,
            superficie: const [Color(0xFF5C5552), Color(0xFF2F2B29)],
            frente: const Color(0xFF8E9AA0),
            nombre: 'Plancha',
            items: [
              for (var i = 0; i < cocina.plancha.length; i++)
                Tocable(
                  etiqueta: 'Plancha ${i + 1}',
                  alTocar: () => acciones.plancha(i),
                  child: cocina.plancha[i] == null
                      ? _LugarVacio(tam: icono)
                      : _Coccion(
                          coccion: cocina.plancha[i],
                          vacio: Ingrediente.carne,
                          tam: icono * 1.1,
                        ),
                ),
            ],
          ),
          EstacionCocina(
            g: g,
            tramo: DisposicionCocina.pan,
            superficie: const [Color(0xFFEDBE85), Color(0xFFC98B4F)],
            frente: CocinaColores.maderaCajeta,
            nombre: 'Pan',
            items: [
              for (final pan in const [
                Ingrediente.panAbajo,
                Ingrediente.panArriba,
              ])
                Tocable(
                  etiqueta: pan.nombre,
                  alTocar: () => acciones.ingrediente(pan),
                  child: IngredienteIcono(ingrediente: pan, tam: icono),
                ),
            ],
          ),
          EstacionCocina(
            g: g,
            tramo: DisposicionCocina.verduras,
            superficie: const [Color(0xFFF0CB97), Color(0xFFDDA868)],
            frente: CocinaColores.turquesaTalavera,
            nombre: 'Verduras y salsas',
            items: [
              for (final v in nivel.verdurasYSalsas)
                Tocable(
                  etiqueta: v.nombre,
                  alTocar: () => acciones.ingrediente(v),
                  child: _Tazon(
                    tam: icono * 1.05,
                    child: IngredienteIcono(ingrediente: v, tam: icono * .8),
                  ),
                ),
            ],
          ),
          EstacionCocina(
            g: g,
            tramo: DisposicionCocina.postres,
            superficie: const [Color(0xFFFFF9EA), Color(0xFFF2DDB0)],
            frente: CocinaColores.amarilloMostaza,
            nombre: 'Postres',
            items: [
              for (final p in nivel.postres)
                Tocable(
                  etiqueta: p.nombre,
                  alTocar: () => acciones.ingrediente(p),
                  child: IngredienteIcono(ingrediente: p, tam: icono * .9),
                ),
            ],
          ),
          Positioned(
            left: g.x(DisposicionCocina.basura) - icono * .5,
            bottom: g.altoEstaciones * .08,
            child: Tocable(
              etiqueta: 'Basura: tirar el plato seleccionado',
              alTocar: acciones.basura,
              child: _Basura(tam: icono),
            ),
          ),
        ],
      ),
    );
  }
}

/// Mueble de una estación: superficie arriba y frente pintado abajo. Sin
/// [items] en el nivel se dibuja cerrada (todavía no se desbloquea).
class EstacionCocina extends StatelessWidget {
  const EstacionCocina({
    super.key,
    required this.g,
    required this.tramo,
    required this.superficie,
    required this.frente,
    required this.nombre,
    required this.items,
  });

  final GeometriaPartida g;
  final ({double inicio, double fin}) tramo;
  final List<Color> superficie;
  final Color frente;
  final String nombre;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    final izquierda = g.x(tramo.inicio);
    final ancho = g.x(tramo.fin) - izquierda;
    final alto = g.altoEstaciones;
    final cerrada = items.isEmpty;
    return Positioned(
      left: izquierda,
      top: 0,
      width: ancho,
      height: alto,
      child: Semantics(
        label: cerrada ? '$nombre, todavía cerrada' : nombre,
        container: true,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: alto * .66,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: cerrada
                        ? const [Color(0xFFCFC6BC), Color(0xFFB9ADA2)]
                        : superficie,
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                    bottom: Radius.circular(4),
                  ),
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: alto * .38,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: cerrada ? const Color(0xFFB9ADA2) : frente,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                    bottom: Radius.circular(8),
                  ),
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                ),
              ),
            ),
            if (cerrada)
              Center(
                child: Icon(
                  Icons.lock_rounded,
                  size: alto * .26,
                  color: CocinaColores.tintaMole.withValues(alpha: .5),
                ),
              )
            else
              Positioned(
                left: 0,
                right: 0,
                top: alto * .06,
                height: alto * .56,
                child: Row(
                  children: [
                    for (final item in items)
                      Expanded(child: Center(child: item)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Zona de toque de al menos 48 × 48 con una vibración corta.
class Tocable extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: etiqueta,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: alTocar,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _Coccion extends StatelessWidget {
  const _Coccion({
    required this.coccion,
    required this.vacio,
    required this.tam,
  });

  final Coccion? coccion;

  /// Lo que se dibuja (desvanecido) cuando no hay nada.
  final Ingrediente vacio;
  final double tam;

  @override
  Widget build(BuildContext context) {
    final c = coccion;
    if (c == null) {
      return Opacity(
        opacity: .45,
        child: IngredienteIcono(
          ingrediente: vacio,
          estado: vacio.estacion == Estacion.bebidas
              ? EstadoCoccion.crudo
              : null,
          progreso: 0,
          tam: tam,
        ),
      );
    }
    return IngredienteIcono(
      ingrediente: c.ingrediente,
      estado: ReglasCocina.estado(c),
      progreso: ReglasCocina.progreso(c),
      tam: tam,
    );
  }
}

class _LugarVacio extends StatelessWidget {
  const _LugarVacio({required this.tam});

  final double tam;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tam * .9,
      height: tam * .6,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.elliptical(tam * .45, tam * .3)),
        border: Border.all(
          color: CocinaColores.cremaTortilla.withValues(alpha: .35),
          width: 2,
        ),
      ),
    );
  }
}

class _Aceite extends StatelessWidget {
  const _Aceite({required this.tam, required this.child});

  final double tam;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tam,
      height: tam * 1.05,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF6C863), Color(0xFFD9962A)],
        ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _Tazon extends StatelessWidget {
  const _Tazon({required this.tam, required this.child});

  final double tam;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tam,
      height: tam,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(0, -.2),
          colors: [Color(0xFF6FE0D6), CocinaColores.turquesaTalavera],
        ),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _Basura extends StatelessWidget {
  const _Basura({required this.tam});

  final double tam;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tam * .75,
      height: tam * 1.3,
      decoration: BoxDecoration(
        color: const Color(0xFF8E9AA1),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Column(
        children: [
          Container(
            height: tam * .22,
            decoration: const BoxDecoration(
              color: CocinaColores.verdeAguacate,
              border: Border(
                bottom: BorderSide(color: CocinaColores.tintaMole, width: 2.5),
              ),
            ),
          ),
          Expanded(
            child: Icon(
              Icons.delete_outline_rounded,
              size: tam * .5,
              color: CocinaColores.tintaMole,
            ),
          ),
        ],
      ),
    );
  }
}

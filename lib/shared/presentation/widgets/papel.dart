import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tonos.dart';
import 'boton_caramelo.dart';
import 'relieve.dart';

/// Papel crema con orilla de madera y una línea blanca por dentro: donde
/// van las listas, las opciones y los resultados. [elegido] lo enmarca en
/// verde y [apagado] lo deja gris (lo que todavía no se abre).
class Papel extends StatelessWidget {
  const Papel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radio = 18,
    this.elegido = false,
    this.apagado = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radio;
  final bool elegido;
  final bool apagado;

  @override
  Widget build(BuildContext context) {
    final orilla = elegido
        ? const Color(0xFF3F8A1B)
        : CocinaColores.orillaPapel;
    final grosor = elegido ? 3.0 : 2.0;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: elegido
            ? const Color(0xFFC9F59B)
            : Colors.white.withValues(alpha: apagado ? .85 : 1),
        borderRadius: BorderRadius.circular(radio),
        border: Border.all(color: orilla, width: grosor),
        boxShadow: [
          const BoxShadow(
            color: Color(0x4D1A0A05),
            offset: Offset(0, 10),
            blurRadius: 14,
          ),
          BoxShadow(
            color: elegido ? const Color(0xFF22500B) : const Color(0xFF7A4319),
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(grosor + 3),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radio - grosor - 3),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: apagado
                  ? const [Color(0xFFEFE6DA), Color(0xFFD9CBB8)]
                  : const [Color(0xFFFFFDF6), Color(0xFFFFF1D8)],
            ),
          ),
          child: Padding(
            padding: (padding - EdgeInsets.all(grosor + 3)).clamp(
              EdgeInsets.zero,
              EdgeInsetsGeometry.infinity,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Papel para lo que se atiende antes de seguir (pausa, confirmar, cómo te
/// fue): con el título en un letrero que se sale por arriba.
class PanelMadera extends StatelessWidget {
  const PanelMadera({
    super.key,
    required this.child,
    this.titulo,
    this.ancho,
    this.tonos = Tonos.rojo,
  });

  final Widget child;
  final String? titulo;
  final double? ancho;
  final Tonos tonos;

  @override
  Widget build(BuildContext context) {
    final titulo = this.titulo;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        SizedBox(
          width: ancho,
          child: Papel(
            radio: 22,
            padding: EdgeInsets.fromLTRB(22, titulo == null ? 18 : 30, 22, 18),
            child: child,
          ),
        ),
        if (titulo != null)
          Positioned(
            top: -22,
            child: Relieve(
              tonos: tonos,
              radio: 13,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 5, 24, 7),
                child: TextoRelieve(titulo, tonos: tonos, tamano: 24),
              ),
            ),
          ),
      ],
    );
  }
}

/// Raya que separa partes de un papel.
class RayaPapel extends StatelessWidget {
  const RayaPapel({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 2,
    width: double.infinity,
    child: ColoredBox(color: Color(0xFFEAD3AE)),
  );
}

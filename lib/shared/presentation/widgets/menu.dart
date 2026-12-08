import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/tema/colores.dart';
import '../../sonido/sonidos.dart';
import '../../application/sonido_providers.dart';
import '../arte/fondo_calle.dart';
import 'texto_contorno.dart';

/// Fondo de los menús: la calle con papel picado, o morado con talavera.
/// Con él suena la música de los menús.
class FondoMenu extends ConsumerStatefulWidget {
  const FondoMenu({super.key, required this.child, this.calle = true});

  final Widget child;
  final bool calle;

  @override
  ConsumerState<FondoMenu> createState() => _FondoMenuState();
}

class _FondoMenuState extends ConsumerState<FondoMenu> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(sonidosProvider).musica(Musica.menu);
    });
  }

  @override
  Widget build(BuildContext context) {
    final calle = widget.calle;
    final child = widget.child;
    return Scaffold(
      backgroundColor: CocinaColores.moradoJamaica,
      body: Stack(
        children: [
          Positioned.fill(
            child: calle ? const FondoCalle() : const _Talavera(),
          ),
          Positioned.fill(child: SafeArea(child: child)),
        ],
      ),
    );
  }
}

class _Talavera extends StatelessWidget {
  const _Talavera();

  @override
  Widget build(BuildContext context) =>
      const CustomPaint(painter: _PuntosMenu(), size: Size.infinite);
}

class _PuntosMenu extends CustomPainter {
  const _PuntosMenu();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = CocinaColores.moradoJamaica,
    );
    final punto = Paint()
      ..color = CocinaColores.cremaTortilla.withValues(alpha: .14);
    for (var x = 11.0; x < size.width; x += 22) {
      for (var y = 11.0; y < size.height; y += 22) {
        canvas.drawCircle(Offset(x, y), 3, punto);
      }
    }
  }

  @override
  bool shouldRepaint(_PuntosMenu old) => false;
}

/// Botón redondo de volver + título con contorno.
class EncabezadoMenu extends StatelessWidget {
  const EncabezadoMenu({
    super.key,
    required this.titulo,
    required this.alVolver,
    this.derecha = const [],
  });

  final String titulo;
  final VoidCallback alVolver;
  final List<Widget> derecha;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 6, 40, 0),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: 'Volver',
            child: GestureDetector(
              onTap: alVolver,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: CocinaColores.moradoJamaica,
                  shape: BoxShape.circle,
                  border: Border.all(color: CocinaColores.tintaMole, width: 3),
                  boxShadow: const [
                    BoxShadow(
                      color: CocinaColores.tintaMole,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.chevron_left_rounded,
                  color: CocinaColores.cremaTortilla,
                  size: 32,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          TextoContorno(titulo, tamano: 28),
          const Spacer(),
          ...derecha,
        ],
      ),
    );
  }
}

/// Pastilla de dato (monedas, estrellas) para encabezados.
class PildoraDato extends StatelessWidget {
  const PildoraDato({
    super.key,
    this.icono,
    this.figura,
    required this.texto,
    this.colorIcono = CocinaColores.amarilloMostaza,
  });

  final IconData? icono;

  /// En lugar del ícono (p. ej. el chile de oro).
  final Widget? figura;
  final String texto;
  final Color colorIcono;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.only(left: 4, right: 12),
      decoration: BoxDecoration(
        color: CocinaColores.moradoJamaica,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          figura ?? Icon(icono, color: colorIcono, size: 24),
          const SizedBox(width: 4),
          TextoContorno(texto, tamano: 17),
        ],
      ),
    );
  }
}

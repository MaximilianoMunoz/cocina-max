import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';
import 'texto_contorno.dart';

/// Botón "caramelo" del design system: relieve con borde y sombra dura
/// tinta-mole; al presionarlo se hunde 3 px. Sin `alPresionar` queda
/// deshabilitado (gris).
class BotonCaramelo extends StatefulWidget {
  const BotonCaramelo({
    super.key,
    required this.texto,
    required this.alPresionar,
    this.color = CocinaColores.verdeAguacate,
    this.alto = 56,
    this.ancho,
    this.tamanoTexto = 24,
  });

  final String texto;
  final VoidCallback? alPresionar;
  final Color color;
  final double alto;
  final double? ancho;
  final double tamanoTexto;

  @override
  State<BotonCaramelo> createState() => _BotonCarameloState();
}

class _BotonCarameloState extends State<BotonCaramelo> {
  // Estado visual local del gesto, no de la app: no va en un provider.
  bool _hundido = false;

  void _hundir(bool valor) {
    if (_hundido != valor) setState(() => _hundido = valor);
  }

  @override
  Widget build(BuildContext context) {
    final activo = widget.alPresionar != null;
    final hundimiento = _hundido ? 3.0 : 0.0;
    return Semantics(
      button: true,
      enabled: activo,
      label: widget.texto,
      child: GestureDetector(
        onTapDown: activo ? (_) => _hundir(true) : null,
        onTapUp: activo ? (_) => _hundir(false) : null,
        onTapCancel: activo ? () => _hundir(false) : null,
        onTap: widget.alPresionar,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 80),
          height: widget.alto,
          width: widget.ancho,
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          alignment: Alignment.center,
          transform: Matrix4.translationValues(0, hundimiento, 0),
          decoration: BoxDecoration(
            color: activo ? widget.color : CocinaColores.deshabilitado,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: CocinaColores.tintaMole, width: 3),
            boxShadow: [
              BoxShadow(
                color: CocinaColores.tintaMole,
                offset: Offset(0, 4 - hundimiento),
              ),
            ],
          ),
          // Nunca se parte en dos renglones: si no cabe, se encoge.
          child: ExcludeSemantics(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: TextoContorno(
                widget.texto,
                tamano: widget.tamanoTexto,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

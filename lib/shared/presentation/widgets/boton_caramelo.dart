import 'package:flutter/material.dart';

import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import 'relieve.dart';
import 'texto_contorno.dart';

/// Botón del juego: con volumen, contorno en su propio tono y una sombra
/// dura en la que se hunde al presionarlo. Sin [alPresionar] queda gris.
class BotonCaramelo extends StatelessWidget {
  const BotonCaramelo({
    super.key,
    required this.texto,
    required this.alPresionar,
    this.tonos = Tonos.verde,
    this.alto = 50,
    this.ancho,
    this.tamanoTexto = 20,
    this.radio,
    this.icono,
    this.detalle,
    this.etiqueta,
  });

  /// Vacío si el botón solo lleva [icono] (entonces hace falta [etiqueta]).
  final String texto;
  final VoidCallback? alPresionar;
  final Tonos tonos;
  final double alto;
  final double? ancho;
  final double tamanoTexto;
  final double? radio;
  final Widget? icono;

  /// Lo que va después del texto (un precio, por ejemplo).
  final Widget? detalle;
  final String? etiqueta;

  @override
  Widget build(BuildContext context) {
    final t = alPresionar == null ? Tonos.gris : tonos;
    final icono = this.icono;
    final detalle = this.detalle;
    return Presionable(
      alPresionar: alPresionar,
      etiqueta: etiqueta ?? texto,
      builder: (context, hundido) => SizedBox(
        height: alto,
        width: ancho,
        child: Relieve(
          tonos: t,
          radio: radio,
          hundido: hundido,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: texto.isEmpty ? 6 : 12,
              vertical: 3,
            ),
            // Nunca se parte en dos renglones: si no cabe, se encoge.
            child: Center(
              widthFactor: 1,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ?icono,
                    if (icono != null && texto.isNotEmpty)
                      SizedBox(width: tamanoTexto * .35),
                    if (texto.isNotEmpty)
                      TextoRelieve(texto, tonos: t, tamano: tamanoTexto),
                    if (detalle != null) ...[
                      SizedBox(width: tamanoTexto * .4),
                      detalle,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// El texto que va sobre un [Relieve]: blanco con contorno, o en el tono
/// oscuro si la pieza es clara.
class TextoRelieve extends StatelessWidget {
  const TextoRelieve(
    this.texto, {
    super.key,
    required this.tonos,
    this.tamano = 18,
  });

  final String texto;
  final Tonos tonos;
  final double tamano;

  @override
  Widget build(BuildContext context) => tonos.oscura
      ? Text(
          texto,
          maxLines: 1,
          style: CocinaTexto.display(tamano).copyWith(color: tonos.linea),
        )
      : TextoContorno(
          texto,
          tamano: tamano,
          color: Colors.white,
          borde: tonos.linea,
        );
}

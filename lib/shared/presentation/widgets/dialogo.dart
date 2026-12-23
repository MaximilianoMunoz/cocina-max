import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import 'boton_caramelo.dart';
import 'papel.dart';

/// Lo que tapa la pantalla detrás de una pregunta o una pausa.
const veloPregunta = Color(0xB32A0A3C);

/// Pregunta con el estilo del juego. Cada opción lleva su texto, lo que
/// regresa y su color; con dos van lado a lado y con más, en lista.
/// Tocar afuera regresa `null`.
Future<T?> preguntar<T>(
  BuildContext context, {
  required String titulo,
  required List<(String, T, Tonos)> opciones,
  String? texto,
}) => mostrarPanel<T>(
  context,
  titulo: titulo,
  child: _Pregunta(texto: texto, opciones: opciones),
);

/// Un panel encima de la pantalla con lo que haga falta adentro.
Future<T?> mostrarPanel<T>(
  BuildContext context, {
  required String titulo,
  required Widget child,
  double ancho = 400,
}) => showDialog<T>(
  context: context,
  barrierColor: veloPregunta,
  builder: (context) => Center(
    child: Material(
      type: MaterialType.transparency,
      child: PanelMadera(titulo: titulo, ancho: ancho, child: child),
    ),
  ),
);

class _Pregunta<T> extends StatelessWidget {
  const _Pregunta({required this.texto, required this.opciones});

  final String? texto;
  final List<(String, T, Tonos)> opciones;

  @override
  Widget build(BuildContext context) {
    final texto = this.texto;
    final enFila = opciones.length <= 2;
    final botones = [
      for (final (nombre, valor, tonos) in opciones)
        BotonCaramelo(
          texto: nombre,
          tonos: tonos,
          alto: enFila ? 48 : 42,
          tamanoTexto: 18,
          alPresionar: () => Navigator.pop(context, valor),
        ),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (texto != null) ...[
          Text(
            texto,
            textAlign: TextAlign.center,
            style: CocinaTexto.ui(
              tamano: 14.5,
              peso: FontWeight.w500,
              color: CocinaColores.tintaApoyo,
            ),
          ),
          const SizedBox(height: 14),
        ],
        if (enFila)
          Row(
            children: [
              for (final (i, b) in botones.indexed) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(child: b),
              ],
            ],
          )
        else
          for (final (i, b) in botones.indexed) ...[
            if (i > 0) const SizedBox(height: 11),
            b,
          ],
        const SizedBox(height: 4),
      ],
    );
  }
}

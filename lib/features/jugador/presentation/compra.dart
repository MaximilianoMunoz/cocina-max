import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../partida/presentation/textos_partida.dart';

/// Los dos modos de pagar algo: con monedas (verde) o con chiles de oro
/// (morado). El que no aplique se deja en 0.
class BotonesCompra extends StatelessWidget {
  const BotonesCompra({
    super.key,
    required this.que,
    required this.monedas,
    required this.chiles,
    required this.alComprar,
    this.alto = 38,
  });

  /// Lo que se compra, para el lector de pantalla.
  final String que;
  final int monedas;
  final int chiles;
  final void Function(bool conChiles)? alComprar;
  final double alto;

  @override
  Widget build(BuildContext context) {
    final comprar = alComprar;
    return Row(
      children: [
        if (monedas > 0)
          Expanded(
            flex: 3,
            child: BotonCaramelo(
              texto: formatoMonedas(monedas),
              etiqueta: 'Comprar $que por $monedas monedas',
              icono: IconoJuego(Icono.moneda, tam: alto * .58),
              alto: alto,
              radio: 13,
              tamanoTexto: alto * .45,
              alPresionar: comprar == null ? null : () => comprar(false),
            ),
          ),
        if (monedas > 0 && chiles > 0) const SizedBox(width: 7),
        if (chiles > 0)
          Expanded(
            flex: 2,
            child: BotonCaramelo(
              texto: '$chiles',
              etiqueta: 'Comprar $que por $chiles chiles de oro',
              icono: IconoJuego(Icono.chile, tam: alto * .6),
              tonos: Tonos.morado,
              alto: alto,
              radio: 13,
              tamanoTexto: alto * .45,
              alPresionar: comprar == null ? null : () => comprar(true),
            ),
          ),
      ],
    );
  }
}

/// Franja que dice cómo está algo: lo tienes, ya lo superaste…
class SelloEstado extends StatelessWidget {
  const SelloEstado(
    this.texto, {
    super.key,
    this.color = const Color(0xFF3F8A1B),
    this.icono,
    this.alto = 38,
    this.tamano = 15,
  });

  final String texto;
  final Color color;
  final Icono? icono;
  final double alto;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    final icono = this.icono;
    return Container(
      height: alto,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(13),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icono != null) ...[
              IconoJuego(icono, tam: tamano + 3),
              const SizedBox(width: 6),
            ],
            Text(
              texto,
              style: CocinaTexto.display(tamano).copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lo que todavía no se abre: con qué nivel y cuánto va a costar.
class SelloCandado extends StatelessWidget {
  const SelloCandado({
    super.key,
    required this.nivel,
    required this.monedas,
    this.alto = 38,
  });

  final int nivel;
  final int monedas;
  final double alto;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Se abre en el nivel $nivel. Cuesta $monedas monedas',
    excludeSemantics: true,
    child: Container(
      height: alto,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF6),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFFBBAA98), width: 2),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const IconoJuego(Icono.candado, tam: 18),
            const SizedBox(width: 6),
            Text(
              'Nivel $nivel',
              style: CocinaTexto.display(15)
                  .copyWith(color: const Color(0xFF5C4C42)),
            ),
            Container(
              width: 2,
              height: 18,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              color: const Color(0xFFD9CBB8),
            ),
            Precio(
              monedas: formatoMonedas(monedas),
              color: CocinaColores.tintaTitulo,
            ),
          ],
        ),
      ),
    ),
  );
}

import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../app/tema/tonos.dart';
import '../../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../../shared/presentation/widgets/menu.dart';
import '../../../../shared/presentation/widgets/papel.dart';
import '../../../../shared/presentation/widgets/relieve.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';

/// "3, 2, 1" grande antes de empezar.
class CuentaRegresiva extends StatelessWidget {
  const CuentaRegresiva({
    super.key,
    required this.segundos,
    required this.nivel,
  });

  final double segundos;
  final String nivel;

  @override
  Widget build(BuildContext context) {
    final numero = segundos.ceil().clamp(1, 3);
    return ColoredBox(
      color: const Color(0x992A0A3C),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 6),
              decoration: decoracionNoche(16),
              child: Text(
                nivel,
                style: CocinaTexto.display(16).copyWith(color: Colors.white),
              ),
            ),
            const SizedBox(height: 8),
            TweenAnimationBuilder<double>(
              key: ValueKey(numero),
              tween: Tween(begin: 1.6, end: 1),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              builder: (context, escala, child) =>
                  Transform.scale(scale: escala, child: child),
              child: SizedBox.square(
                dimension: 146,
                child: Relieve(
                  tonos: Tonos.oro,
                  redondo: true,
                  child: Center(
                    child: TextoContorno(
                      '$numero',
                      tamano: 96,
                      color: Colors.white,
                      borde: Tonos.oro.linea,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            const TextoContorno('¡A cocinar!', tamano: 30),
          ],
        ),
      ),
    );
  }
}

/// Panel de pausa.
class PanelPausa extends StatelessWidget {
  const PanelPausa({
    super.key,
    required this.nivel,
    required this.segundos,
    required this.alSeguir,
    required this.alReiniciar,
    required this.alSalir,
  });

  final String nivel;
  final int segundos;
  final VoidCallback alSeguir;
  final VoidCallback? alReiniciar;
  final VoidCallback alSalir;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xB32A0A3C),
      child: Center(
        child: PanelMadera(
          titulo: 'Pausa',
          ancho: 320,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                nivel,
                textAlign: TextAlign.center,
                style: CocinaTexto.ui(color: CocinaColores.tintaApoyo),
              ),
              const SizedBox(height: 10),
              BotonCaramelo(
                texto: '¡Seguirle!',
                alto: 58,
                tamanoTexto: 27,
                alPresionar: alSeguir,
              ),
              const SizedBox(height: 13),
              Row(
                children: [
                  if (alReiniciar != null) ...[
                    Expanded(
                      child: BotonCaramelo(
                        texto: 'Reiniciar',
                        tonos: Tonos.crema,
                        alto: 46,
                        tamanoTexto: 18,
                        alPresionar: alReiniciar,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: BotonCaramelo(
                      texto: 'Salir',
                      tonos: Tonos.crema,
                      alto: 46,
                      tamanoTexto: 18,
                      alPresionar: alSalir,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

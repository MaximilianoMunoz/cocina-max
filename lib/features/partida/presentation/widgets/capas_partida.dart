import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../../shared/presentation/widgets/panel_madera.dart';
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
      color: CocinaColores.tintaMole.withValues(alpha: .55),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
              decoration: BoxDecoration(
                color: CocinaColores.moradoJamaica,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
              ),
              child: Text(
                nivel,
                style: CocinaTexto.ui(
                  tamano: 15,
                  peso: FontWeight.w700,
                  color: CocinaColores.cremaTortilla,
                ),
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
              child: Container(
                width: 150,
                height: 150,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: CocinaColores.amarilloMostaza,
                  shape: BoxShape.circle,
                  border: Border.all(color: CocinaColores.tintaMole, width: 4),
                ),
                child: TextoContorno('$numero', tamano: 100),
              ),
            ),
            const SizedBox(height: 8),
            const TextoContorno('¡A cocinar!', tamano: 28),
          ],
        ),
      ),
    );
  }
}

/// Borde rojo que late en los últimos 15 s.
class BordeRush extends StatefulWidget {
  const BordeRush({super.key});

  @override
  State<BordeRush> createState() => _BordeRushState();
}

class _BordeRushState extends State<BordeRush>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: FadeTransition(
        opacity: Tween(begin: 1.0, end: .25).animate(_c),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: CocinaColores.rojoJitomate, width: 7),
            boxShadow: [
              BoxShadow(
                color: CocinaColores.rojoJitomate.withValues(alpha: .5),
                blurRadius: 30,
                spreadRadius: -6,
              ),
            ],
          ),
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
      color: CocinaColores.tintaMole.withValues(alpha: .62),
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
                style: CocinaTexto.ui(color: const Color(0xFF6B4A36)),
              ),
              const SizedBox(height: 10),
              BotonCaramelo(texto: '¡Seguirle!', alPresionar: alSeguir),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (alReiniciar != null) ...[
                    Expanded(
                      child: BotonCaramelo(
                        texto: 'Reiniciar',
                        color: CocinaColores.turquesaTalavera,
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
                      color: CocinaColores.rojoJitomate,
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

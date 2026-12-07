import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../../shared/presentation/widgets/panel_madera.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/estado_partida.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../../domain/cocina.dart';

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

/// Ayuda del primer nivel: dice qué tocar según cómo va la cocina.
class AyudaTutorial extends StatelessWidget {
  const AyudaTutorial({super.key, required this.estado});

  final EstadoPartida estado;

  static String? texto(EstadoPartida e) {
    if (e.enCuentaRegresiva || e.terminada || e.clientes.isEmpty) return null;
    final k = e.cocina;
    final carnes = k.plancha.whereType<Coccion>().toList();
    final hayLista = carnes.any((c) {
      final s = ReglasCocina.estado(c);
      return s == EstadoCoccion.listo || s == EstadoCoccion.quemandose;
    });
    final quemada = carnes.any(
      (c) => ReglasCocina.estado(c) == EstadoCoccion.quemado,
    );
    final cerrado = k.platos.any((p) => p.cerrado);
    final abierto = k.platos.where((p) => p.abierto).toList();
    final conCarne = abierto.any((p) => p.relleno.contains(Ingrediente.carne));

    if (quemada) return 'Se quemó una carne: tócala para tirarla.';
    if (cerrado) return '¡Listo! Toca el plato para entregárselo al cliente.';
    if (conCarne) {
      return 'Agrega lo que pide el cliente y ciérrala con el pan de arriba.';
    }
    if (hayLista && abierto.isNotEmpty) {
      return '¡Ya está! Toca la carne para pasarla al plato.';
    }
    if (carnes.isEmpty) return 'Toca la plancha para poner una carne.';
    if (abierto.isEmpty) return 'Mientras se cocina, toca el pan de abajo.';
    return 'Espera a que la carne tenga la palomita verde.';
  }

  @override
  Widget build(BuildContext context) {
    final mensaje = texto(estado);
    if (mensaje == null) return const SizedBox.shrink();
    // En el pasillo, del lado de bebidas y freidora: en el primer nivel
    // están cerradas, así que el cartel no tapa clientes, pedidos ni al
    // chef.
    return IgnorePointer(
      child: Align(
        alignment: const Alignment(-.94, .2),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 300),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: CocinaColores.cremaTortilla,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
            boxShadow: const [
              BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 2.5),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.touch_app_rounded,
                color: CocinaColores.rojoJitomate,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  mensaje,
                  style: CocinaTexto.ui(tamano: 14, peso: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

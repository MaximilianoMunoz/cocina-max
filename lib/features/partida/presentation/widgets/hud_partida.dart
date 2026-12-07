import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/nivel.dart';
import '../../domain/reglas_partida.dart';
import '../textos_partida.dart';

/// Barra superior: pausa, reloj, meta con estrellas, strikes, combo y
/// power-ups. [extra] es la ficha del compa o del rival en el modo en pareja.
class HudPartida extends StatelessWidget {
  const HudPartida({
    super.key,
    required this.estado,
    required this.alPausar,
    required this.alUsarPowerUp,
    this.extra,
    this.mostrarReto = true,
  });

  final EstadoPartida estado;
  final VoidCallback? alPausar;
  final void Function(PowerUp) alUsarPowerUp;
  final Widget? extra;

  /// En pareja no hay retos.
  final bool mostrarReto;

  @override
  Widget build(BuildContext context) {
    final metas = estado.nivel.metas;
    final segundos = estado.segundosRestantes.ceil();
    return Padding(
      padding: const EdgeInsets.fromLTRB(44, 6, 44, 0),
      child: Row(
        children: [
          if (alPausar != null) ...[
            BotonRedondo(
              icono: Icons.pause_rounded,
              etiqueta: 'Pausa',
              alTocar: alPausar!,
            ),
            const SizedBox(width: 6),
          ],
          PildoraHud(
            color: estado.enRush
                ? CocinaColores.rojoJitomate
                : CocinaColores.moradoJamaica,
            child: Row(
              children: [
                const Icon(
                  Icons.timer_rounded,
                  color: CocinaColores.amarilloMostaza,
                  size: 20,
                ),
                const SizedBox(width: 4),
                TextoContorno(formatoReloj(segundos), tamano: 19),
              ],
            ),
          ),
          const SizedBox(width: 6),
          BarraMeta(monedas: estado.monedas, metas: metas),
          const SizedBox(width: 6),
          PildoraHud(child: StrikesHud(strikes: estado.strikes)),
          const SizedBox(width: 6),
          if (mostrarReto && estado.nivel.reto != null) ...[
            RetoHud(estado: estado),
            const SizedBox(width: 6),
          ],
          Expanded(
            child: Align(
              alignment: Alignment.center,
              child:
                  extra ??
                  (estado.combo > 1
                      ? PildoraHud(
                          color: CocinaColores.rosaMexicano,
                          child: TextoContorno(
                            '¡Combo x${estado.combo}!',
                            tamano: 18,
                          ),
                        )
                      : const SizedBox.shrink()),
            ),
          ),
          for (final p in estado.powerUps.keys)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: BotonPowerUp(
                powerUp: p,
                quedan: estado.powerUps[p] ?? 0,
                activo: switch (p) {
                  PowerUp.congelarPaciencia => estado.congelarRestante > 0,
                  PowerUp.propinaDoble => estado.propinaDobleRestante > 0,
                  PowerUp.fuegoRapido => estado.fuegoRapidoRestante > 0,
                  PowerUp.coccionInstantanea => false,
                },
                alTocar: () => alUsarPowerUp(p),
              ),
            ),
        ],
      ),
    );
  }
}

class PildoraHud extends StatelessWidget {
  const PildoraHud({
    super.key,
    required this.child,
    this.color = CocinaColores.moradoJamaica,
  });

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 2)),
        ],
      ),
      // Tan ancha como su contenido, aunque haya espacio de sobra.
      child: Center(widthFactor: 1, child: child),
    );
  }
}

/// Monedas contra la meta, con las 3 estrellas marcadas en la barra.
class BarraMeta extends StatelessWidget {
  const BarraMeta({super.key, required this.monedas, required this.metas});

  final int monedas;
  final List<int> metas;

  @override
  Widget build(BuildContext context) {
    final tope = metas.last;
    return PildoraHud(
      child: SizedBox(
        width: 200,
        child: Row(
          children: [
            const Icon(
              Icons.monetization_on_rounded,
              color: CocinaColores.amarilloMostaza,
              size: 22,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.centerLeft,
                children: [
                  Container(
                    height: 16,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3E1757),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 2,
                      ),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: (monedas / tope).clamp(0.0, 1.0),
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(
                        color: CocinaColores.amarilloMostaza,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: CocinaColores.tintaMole,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  for (final meta in metas)
                    Align(
                      alignment: Alignment(2 * meta / tope - 1, 0),
                      child: Icon(
                        Icons.star_rounded,
                        size: 20,
                        color: monedas >= meta
                            ? CocinaColores.amarilloMostaza
                            : CocinaColores.cremaTortilla,
                        shadows: const [
                          Shadow(color: CocinaColores.tintaMole, blurRadius: 2),
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: TextoContorno(
                      '${formatoMonedas(monedas)} / ${formatoMonedas(metas.first)}',
                      tamano: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// El reto del nivel y cómo va: verde si ya se cumplió, rojo si ya no se
/// puede.
class RetoHud extends StatelessWidget {
  const RetoHud({super.key, required this.estado});

  final EstadoPartida estado;

  @override
  Widget build(BuildContext context) {
    final reto = estado.nivel.reto!;
    final avance = ReglasPartida.avanceReto(estado)!;
    final (icono, texto) = switch (reto.tipo) {
      TipoReto.sinQuemar => (Icons.local_fire_department_rounded, 'Sin quemar'),
      TipoReto.sinPerder => (Icons.sentiment_satisfied_rounded, 'Sin perder'),
      TipoReto.combo => (Icons.bolt_rounded, 'Combo x${reto.meta}'),
      TipoReto.clientes => (
        Icons.emoji_people_rounded,
        '${avance.va}/${avance.meta}',
      ),
    };
    final color = avance.perdido
        ? CocinaColores.rojoJitomate
        : avance.cumplido
        ? CocinaColores.verdeAguacate
        : CocinaColores.moradoJamaica;
    return Semantics(
      label: 'Reto: ${descripcionReto(reto)}',
      child: PildoraHud(
        color: color,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 20, color: CocinaColores.amarilloMostaza),
            const SizedBox(width: 4),
            TextoContorno(texto, tamano: 14),
            if (avance.cumplido || avance.perdido) ...[
              const SizedBox(width: 4),
              Icon(
                avance.cumplido ? Icons.check_rounded : Icons.close_rounded,
                size: 18,
                color: Colors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Tres caritas: rojas las de clientes que ya se fueron enojados.
class StrikesHud extends StatelessWidget {
  const StrikesHud({super.key, required this.strikes});

  final int strikes;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Clientes perdidos: $strikes de 3',
      child: Row(
        children: [
          for (var i = 0; i < 3; i++)
            Icon(
              Icons.sentiment_very_dissatisfied_rounded,
              size: 22,
              color: i < strikes
                  ? CocinaColores.rojoJitomate
                  : CocinaColores.cremaTortilla.withValues(alpha: .35),
            ),
        ],
      ),
    );
  }
}

class BotonRedondo extends StatelessWidget {
  const BotonRedondo({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.alTocar,
    this.color = CocinaColores.moradoJamaica,
    this.tam = 44,
  });

  final IconData icono;
  final String etiqueta;
  final VoidCallback alTocar;
  final Color color;
  final double tam;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: etiqueta,
      child: GestureDetector(
        onTap: alTocar,
        child: Container(
          width: tam,
          height: tam,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
            boxShadow: const [
              BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 2)),
            ],
          ),
          child: Icon(
            icono,
            color: CocinaColores.cremaTortilla,
            size: tam * .5,
          ),
        ),
      ),
    );
  }
}

class BotonPowerUp extends StatelessWidget {
  const BotonPowerUp({
    super.key,
    required this.powerUp,
    required this.quedan,
    required this.activo,
    required this.alTocar,
  });

  final PowerUp powerUp;
  final int quedan;
  final bool activo;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final disponible = quedan > 0;
    return Semantics(
      button: true,
      enabled: disponible,
      label: '${powerUp.nombre}, quedan $quedan',
      child: GestureDetector(
        onTap: disponible ? alTocar : null,
        child: Opacity(
          opacity: disponible || activo ? 1 : .45,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: CocinaColores.moradoJamaica,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: activo
                          ? CocinaColores.amarilloMostaza
                          : CocinaColores.tintaMole,
                      spreadRadius: activo ? 3 : 0,
                      offset: activo ? Offset.zero : const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  powerUp.icono,
                  color: CocinaColores.amarilloMostaza,
                  size: 24,
                ),
              ),
              Positioned(
                right: -5,
                bottom: -5,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 18),
                  height: 18,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: CocinaColores.rojoJitomate,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                      color: CocinaColores.tintaMole,
                      width: 2,
                    ),
                  ),
                  child: TextoContorno(
                    '$quedan',
                    tamano: 11,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

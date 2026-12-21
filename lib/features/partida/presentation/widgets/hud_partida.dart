import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/arte/arte_comida.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/nivel.dart';
import '../../domain/reglas_partida.dart';
import '../textos_partida.dart';

/// Fondo y orilla de todo lo del HUD.
const _fondo = Color(0xFF4B1766);
const _orilla = Color(0xFFF7DDA6);

/// Barra superior: pausa, reloj, meta con estrellas, vidas, reto y power-ups.
/// En la Hora de fiesta la meta deja su lugar al letrero con lo que queda.
/// [extra] es la ficha del compa o del rival en el modo en pareja.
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
            color: estado.enRush ? CocinaColores.rojoJitomate : _fondo,
            child: Row(
              children: [
                const Icon(
                  Icons.timer_rounded,
                  color: CocinaColores.amarilloMostaza,
                  size: 21,
                ),
                const SizedBox(width: 5),
                _Cifra(formatoReloj(segundos)),
              ],
            ),
          ),
          const SizedBox(width: 6),
          if (estado.enFiesta) ...[
            PildoraHud(child: _Monedas(estado.monedas)),
            const SizedBox(width: 6),
            Expanded(
              child: LetreroFiesta(
                fraccion: estado.fiestaRestante / ReglasPartida.duracionFiesta,
              ),
            ),
            if (extra != null) ...[const SizedBox(width: 6), extra!],
          ] else ...[
            BarraMeta(monedas: estado.monedas, metas: metas),
            const SizedBox(width: 6),
            PildoraHud(child: VidasHud(strikes: estado.strikes)),
            const SizedBox(width: 6),
            if (mostrarReto && estado.nivel.reto != null)
              RetoHud(estado: estado),
            Expanded(child: Align(child: extra)),
          ],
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
  const PildoraHud({super.key, required this.child, this.color = _fondo});

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 11),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: _orilla, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x591A0A05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      // Tan ancha como su contenido, aunque haya espacio de sobra.
      child: Center(widthFactor: 1, child: child),
    );
  }
}

/// Un número del HUD.
class _Cifra extends StatelessWidget {
  const _Cifra(this.texto, {this.tamano = 19});

  final String texto;
  final double tamano;

  @override
  Widget build(BuildContext context) => Text(
    texto,
    maxLines: 1,
    softWrap: false,
    style: CocinaTexto.display(tamano).copyWith(color: Colors.white),
  );
}

/// La moneda y cuánto llevas: brinca cada vez que ganas.
class _Monedas extends StatelessWidget {
  const _Monedas(this.monedas);

  final int monedas;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    key: ValueKey(monedas),
    tween: Tween(begin: monedas == 0 ? 1 : 1.18, end: 1),
    duration: const Duration(milliseconds: 260),
    curve: Curves.easeOutBack,
    builder: (context, escala, child) => Transform.scale(
      scale: escala,
      alignment: Alignment.centerLeft,
      child: child,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.string(svgMoneda, width: 26, height: 26),
        const SizedBox(width: 5),
        _Cifra(formatoMonedas(monedas), tamano: 18),
      ],
    ),
  );
}

/// Monedas y la barra hacia las 3 estrellas.
class BarraMeta extends StatelessWidget {
  const BarraMeta({super.key, required this.monedas, required this.metas});

  final int monedas;
  final List<int> metas;

  @override
  Widget build(BuildContext context) {
    final tope = metas.last;
    final falta = metas.where((m) => monedas < m).firstOrNull;
    return Semantics(
      label: falta == null
          ? '${formatoMonedas(monedas)}, ya tienes las tres estrellas'
          : '${formatoMonedas(monedas)} de ${formatoMonedas(falta)} para la '
                'siguiente estrella',
      child: ExcludeSemantics(
        child: PildoraHud(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Fijo, para que la barra no se mueva con cada cobro.
              SizedBox(
                width: 78,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: _Monedas(monedas),
                ),
              ),
              const SizedBox(width: 6),
              SizedBox(
                width: 142,
                height: 24,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(
                      height: 13,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C0A40),
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                    AnimatedFractionallySizedBox(
                      duration: const Duration(milliseconds: 260),
                      curve: Curves.easeOut,
                      alignment: Alignment.centerLeft,
                      widthFactor: (monedas / tope).clamp(0.0, 1.0),
                      child: Container(
                        height: 13,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0xFFFFE27A), Color(0xFFFFB81C)],
                          ),
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                    ),
                    for (final meta in metas)
                      Align(
                        alignment: Alignment(2 * meta / tope - 1, 0),
                        child: Icon(
                          Icons.star_rounded,
                          size: 24,
                          color: monedas >= meta
                              ? const Color(0xFFFFD53D)
                              : const Color(0xFF8E60A8),
                          shadows: [
                            for (final o in const [
                              Offset(1, 0),
                              Offset(-1, 0),
                              Offset(0, 1),
                              Offset(0, -1),
                            ])
                              Shadow(
                                color: monedas >= meta
                                    ? const Color(0xFF8A4B00)
                                    : const Color(0xFF3A1052),
                                offset: o,
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "¡Hora de fiesta!" con lo que le queda y el aviso de que todo vale doble.
class LetreroFiesta extends StatelessWidget {
  const LetreroFiesta({super.key, required this.fraccion});

  /// De 1 (empieza) a 0.
  final double fraccion;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Hora de fiesta: monedas al doble',
    child: ExcludeSemantics(
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: CocinaColores.rosaMexicano,
          borderRadius: BorderRadius.circular(21),
          border: Border.all(color: const Color(0xFFFFE27A), width: 3),
        ),
        child: Row(
          children: [
            const Flexible(
              flex: 0,
              child: TextoContorno('¡Hora de fiesta!', tamano: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 12,
                alignment: Alignment.centerLeft,
                decoration: BoxDecoration(
                  color: const Color(0xFF7A0B40),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: FractionallySizedBox(
                  widthFactor: fraccion.clamp(0.0, 1.0),
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD53D),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const TextoContorno(
              '\$ x2',
              tamano: 20,
              color: CocinaColores.amarilloMostaza,
            ),
          ],
        ),
      ),
    ),
  );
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
        : _fondo;
    return Semantics(
      label: 'Reto: ${descripcionReto(reto)}',
      child: PildoraHud(
        color: color,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 20, color: CocinaColores.amarilloMostaza),
            const SizedBox(width: 4),
            _Cifra(texto, tamano: 15),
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

/// Tres corazones: se apaga uno por cada cliente que se va enojado.
class VidasHud extends StatelessWidget {
  const VidasHud({super.key, required this.strikes});

  final int strikes;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Clientes perdidos: $strikes de ${ReglasPartida.maxStrikes}',
      child: Row(
        children: [
          for (var i = 0; i < ReglasPartida.maxStrikes; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: Icon(
                Icons.favorite_rounded,
                size: 22,
                color: i < ReglasPartida.maxStrikes - strikes
                    ? const Color(0xFFFF5A48)
                    : const Color(0xFF7D4C98),
              ),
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
    this.color = _fondo,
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
            border: Border.all(color: _orilla, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x591A0A05),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icono, color: Colors.white, size: tam * .5),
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
                  color: _fondo,
                  shape: BoxShape.circle,
                  border: Border.all(color: _orilla, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: activo
                          ? CocinaColores.amarilloMostaza
                          : const Color(0x591A0A05),
                      blurRadius: activo ? 0 : 4,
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
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: _Cifra('$quedan', tamano: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../partida/presentation/textos_partida.dart';
import '../application/perfil_providers.dart';
import '../domain/reglas_progreso.dart';

/// Barra de arriba de Inicio: quién eres y cuánto llevas, lo que tienes y
/// los ajustes.
class BarraJugador extends ConsumerWidget {
  const BarraJugador({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    return SizedBox(
      height: 64,
      child: Row(
        children: [
          if (perfil != null)
            Expanded(
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Semantics(
                  button: true,
                  label:
                      'Editar tu chef. ${perfil.nombre}, '
                      'nivel ${ReglasProgreso.nivelJugador(perfil)}',
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () => const ChefRoute().go(context),
                    child: _Quien(
                      nombre: perfil.nombre,
                      nivel: ReglasProgreso.nivelJugador(perfil),
                      avance: ReglasProgreso.avanceNivel(perfil),
                      avatar: AvatarChef(
                        apariencia: perfil.apariencia,
                        tam: 54,
                      ),
                    ),
                  ),
                ),
              ),
            )
          else
            const Spacer(),
          const SizedBox(width: 12),
          const Saldo(estrellas: true),
          const SizedBox(width: 7),
          BotonRedondo(
            icono: Icono.engrane,
            etiqueta: 'Ajustes',
            alTocar: () => const AjustesRoute().go(context),
          ),
        ],
      ),
    );
  }
}

class _Quien extends StatelessWidget {
  const _Quien({
    required this.nombre,
    required this.nivel,
    required this.avance,
    required this.avatar,
  });

  final String nombre;
  final int nivel;
  final double avance;
  final Widget avatar;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.centerLeft,
    children: [
      Container(
        height: 42,
        margin: const EdgeInsets.only(left: 40),
        padding: const EdgeInsets.fromLTRB(20, 0, 14, 0),
        decoration: decoracionNoche(21),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  nombre,
                  style: CocinaTexto.display(16)
                      .copyWith(color: Colors.white, height: 1.05),
                ),
                const SizedBox(width: 7),
                Text(
                  'Nivel $nivel',
                  style: CocinaTexto.ui(
                    tamano: 11.5,
                    peso: FontWeight.w700,
                    color: const Color(0xFFFFE27A),
                  ).copyWith(height: 1.1),
                ),
              ],
            ),
            const SizedBox(height: 3),
            BarraXp(avance: avance, ancho: 112),
          ],
        ),
      ),
      avatar,
    ],
  );
}

/// Lo que llevas para el siguiente nivel. [antes] es lo que ya tenías
/// antes de la partida: lo ganado se ve en verde.
class BarraXp extends StatelessWidget {
  const BarraXp({
    super.key,
    required this.avance,
    this.ancho,
    this.alto = 7,
    this.fondo = const Color(0xFF2A0A3C),
  });

  final double avance;
  final double? ancho;
  final double alto;
  final Color fondo;

  @override
  Widget build(BuildContext context) => Container(
    width: ancho,
    height: alto,
    alignment: Alignment.centerLeft,
    decoration: BoxDecoration(
      color: fondo,
      borderRadius: BorderRadius.circular(alto),
    ),
    child: FractionallySizedBox(
      widthFactor: avance.clamp(0.0, 1.0),
      heightFactor: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(alto),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFC9F59B), Color(0xFF5DB52E)],
          ),
        ),
      ),
    ),
  );
}

/// Las monedas y los chiles del jugador; tocarlos lleva a la Tienda (en la
/// Tienda, [enTienda], solo se ven).
class Saldo extends ConsumerWidget {
  const Saldo({super.key, this.estrellas = false, this.enTienda = false});

  final bool estrellas;
  final bool enTienda;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    if (perfil == null) return const SizedBox.shrink();
    final ir = enTienda ? null : () => const TiendaRoute().go(context);
    final total = ReglasProgreso.estrellasTotales(perfil);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (estrellas) ...[
          PildoraDato(
            icono: Icono.estrella,
            texto: '$total',
            etiqueta: '$total estrellas',
          ),
          const SizedBox(width: 7),
        ],
        PildoraDato(
          icono: Icono.moneda,
          texto: formatoMonedas(perfil.monedas),
          etiqueta: '${perfil.monedas} monedas',
          alTocar: ir,
        ),
        const SizedBox(width: 7),
        PildoraDato(
          icono: Icono.chile,
          texto: '${perfil.chiles}',
          etiqueta: '${perfil.chiles} chiles de oro',
          alTocar: ir,
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/presentation/textos_partida.dart';
import '../application/perfil_providers.dart';
import '../domain/perfil_jugador.dart';
import '../domain/reglas_progreso.dart';

/// Tienda: mejoras permanentes y power-ups de un solo uso.
class MejorasScreen extends ConsumerWidget {
  const MejorasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    final compra = ref.watch(progresoControllerProvider);
    final control = ref.read(progresoControllerProvider.notifier);
    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Mejoras',
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              if (perfil != null)
                PildoraDato(
                  icono: Icons.monetization_on_rounded,
                  texto: formatoMonedas(perfil.monedas),
                ),
            ],
          ),
          if (compra.mensajeDeError != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                compra.mensajeDeError!,
                style: CocinaTexto.ui(
                  peso: FontWeight.w700,
                  color: CocinaColores.amarilloMostaza,
                ),
              ),
            ),
          Expanded(
            child: perfil == null
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(40, 12, 40, 16),
                    children: [
                      for (final m in Mejora.values)
                        TarjetaTienda(
                          icono: _icono(m),
                          titulo: _titulo(m),
                          efecto: _efecto(m, ReglasProgreso.nivelDe(perfil, m)),
                          nivel: ReglasProgreso.nivelDe(perfil, m),
                          maximo: ReglasProgreso.maximo(m),
                          precio: ReglasProgreso.costo(perfil, m),
                          alComprar: compra.isLoading
                              ? null
                              : () => control.comprarMejora(m),
                        ),
                      for (final p in PowerUp.values)
                        TarjetaTienda(
                          icono: p.icono,
                          titulo: p.nombre,
                          efecto: p.descripcion,
                          cantidad: perfil.powerUps[p] ?? 0,
                          precio: ReglasProgreso.precioPowerUp,
                          alComprar: compra.isLoading
                              ? null
                              : () => control.comprarPowerUp(p),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  static IconData _icono(Mejora m) => switch (m) {
    Mejora.plancha => Icons.outdoor_grill_rounded,
    Mejora.freidora => Icons.fastfood_rounded,
    Mejora.bebidas => Icons.local_drink_rounded,
    Mejora.lugarPlancha => Icons.add_circle_rounded,
    Mejora.toldo => Icons.storefront_rounded,
    Mejora.letrero => Icons.auto_awesome_rounded,
  };

  static String _titulo(Mejora m) => switch (m) {
    Mejora.plancha => 'Plancha',
    Mejora.freidora => 'Freidora',
    Mejora.bebidas => 'Bebidas',
    Mejora.lugarPlancha => 'Lugar extra en la plancha',
    Mejora.toldo => 'Toldo grande',
    Mejora.letrero => 'Letrero de neón',
  };

  static String _efecto(Mejora m, int nivel) => switch (m) {
    Mejora.plancha => 'Cocina ${10 * nivel}% más rápido',
    Mejora.freidora => 'Fríe ${10 * nivel}% más rápido',
    Mejora.bebidas => 'Llena ${10 * nivel}% más rápido',
    Mejora.lugarPlancha =>
      nivel == 0 ? '3 carnes a la vez' : '4 carnes a la vez',
    Mejora.toldo => 'Clientes ${6 * nivel}% más pacientes',
    Mejora.letrero => '${8 * nivel}% más propina',
  };
}

class TarjetaTienda extends StatelessWidget {
  const TarjetaTienda({
    super.key,
    required this.icono,
    required this.titulo,
    required this.efecto,
    required this.precio,
    required this.alComprar,
    this.nivel,
    this.maximo,
    this.cantidad,
  });

  final IconData icono;
  final String titulo;
  final String efecto;
  final int? precio;
  final VoidCallback? alComprar;
  final int? nivel;
  final int? maximo;
  final int? cantidad;

  @override
  Widget build(BuildContext context) {
    final alMaximo = precio == null;
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 14),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: CocinaColores.cremaTortilla,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 3),
          BoxShadow(
            color: CocinaColores.tintaMole,
            offset: Offset(0, 6),
            spreadRadius: 3,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 70,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFFFE6A6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Icon(icono, size: 34, color: CocinaColores.moradoJamaica),
                if (cantidad != null)
                  Positioned(
                    right: -8,
                    top: -8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        color: CocinaColores.rojoJitomate,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: CocinaColores.tintaMole,
                          width: 2,
                        ),
                      ),
                      child: Text(
                        'x$cantidad',
                        style: CocinaTexto.display(12)
                            .copyWith(color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titulo,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: CocinaTexto.display(16),
          ),
          if (nivel != null && maximo != null && maximo! > 1)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < maximo!; i++)
                  Icon(
                    Icons.star_rounded,
                    size: 15,
                    color: i < nivel!
                        ? CocinaColores.amarilloMostaza
                        : const Color(0xFFE8D9B8),
                  ),
              ],
            ),
          const SizedBox(height: 2),
          Expanded(
            child: Text(
              efecto,
              textAlign: TextAlign.center,
              style: CocinaTexto.ui(tamano: 12, peso: FontWeight.w700),
            ),
          ),
          BotonCaramelo(
            texto: alMaximo ? 'Máximo' : '\$$precio',
            alto: 40,
            tamanoTexto: 17,
            alPresionar: alMaximo ? null : alComprar,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/equipo.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/presentation/textos_partida.dart';

/// Mapa de aventura: la ruta del food truck por las colonias.
class MapaScreen extends ConsumerWidget {
  const MapaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Aventura',
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              if (perfil != null) ...[
                PildoraDato(
                  icono: Icons.star_rounded,
                  texto: '${ReglasProgreso.estrellasTotales(perfil)}',
                ),
                const SizedBox(width: 8),
                PildoraDato(
                  icono: Icons.monetization_on_rounded,
                  texto: formatoMonedas(perfil.monedas),
                ),
              ],
            ],
          ),
          Expanded(
            child: perfil == null
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(40, 12, 40, 12),
                    children: [
                      for (final (i, colonia)
                          in CatalogoNiveles.colonias.indexed)
                        TarjetaColonia(
                          nombre: colonia.nombre,
                          color: i.isEven
                              ? const Color(0xFFFBD3E5)
                              : const Color(0xFFFFE6A6),
                          niveles: colonia.niveles,
                          perfil: perfil,
                          siguiente: ReglasProgreso.nivelSiguiente(perfil),
                          alElegir: (nivel) {
                            ref
                                .read(nivelEnMapaProvider.notifier)
                                .elegir(nivel.id);
                            const PrePartidaRoute().go(context);
                          },
                        ),
                      for (final nombre in CatalogoNiveles.proximamente)
                        ColoniaProxima(nombre: nombre),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class TarjetaColonia extends StatelessWidget {
  const TarjetaColonia({
    super.key,
    required this.nombre,
    required this.color,
    required this.niveles,
    required this.perfil,
    required this.siguiente,
    required this.alElegir,
  });

  final String nombre;
  final Color color;
  final List<Nivel> niveles;
  final PerfilJugador perfil;
  final Nivel siguiente;
  final void Function(Nivel) alElegir;

  @override
  Widget build(BuildContext context) {
    final estrellas = niveles.fold<int>(
      0,
      (s, n) => s + ReglasProgreso.estrellasDe(perfil, n),
    );
    return Container(
      width: 420,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: CocinaColores.tintaMole, width: 3),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              TextoContorno(nombre, tamano: 24, color: Colors.white),
              const Spacer(),
              const Icon(
                Icons.star_rounded,
                color: CocinaColores.amarilloMostaza,
              ),
              Text(
                '$estrellas/${niveles.length * 3}',
                style: CocinaTexto.display(16),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (!ReglasProgreso.tieneMenu(perfil, niveles.first.menu))
            AvisoMenu(perfil: perfil, menu: niveles.first.menu),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              childAspectRatio: 1.45,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final n in niveles)
                  NodoNivel(
                    nivel: n,
                    estrellas: ReglasProgreso.estrellasDe(perfil, n),
                    abierto: ReglasProgreso.desbloqueado(perfil, n),
                    actual: n.id == siguiente.id,
                    alTocar: () => alElegir(n),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// En una colonia de un menú que no tienes: cómo se abre (nivel, compra o
/// la prueba gratis) y un atajo a Menús.
class AvisoMenu extends StatelessWidget {
  const AvisoMenu({super.key, required this.perfil, required this.menu});

  final PerfilJugador perfil;
  final Menu menu;

  @override
  Widget build(BuildContext context) {
    final precio = CatalogoMenus.precios[menu.name];
    final nombre = switch (menu) {
      Menu.hotDogs => 'hot dogs',
      Menu.tacos => 'tacos al pastor',
      Menu.hamburguesas => 'hamburguesas',
    };
    final texto = !ReglasProgreso.menuAbierto(perfil, menu)
        ? 'Los $nombre se abren en el nivel ${precio?.nivel ?? 1}'
        : ReglasProgreso.puedeProbar(perfil, menu)
        ? 'Prueba los $nombre gratis una vez'
        : 'Compra los $nombre para seguir';
    return Semantics(
      button: true,
      label: '$texto. Ir a Menús',
      child: GestureDetector(
        onTap: () => const MenusRoute().go(context),
        child: Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: CocinaColores.tintaMole, width: 2),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.lock_rounded,
                size: 18,
                color: CocinaColores.moradoJamaica,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  texto,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CocinaTexto.ui(tamano: 13, peso: FontWeight.w700),
                ),
              ),
              Text(
                'Menús ›',
                style: CocinaTexto.ui(
                  tamano: 13,
                  peso: FontWeight.w700,
                  color: CocinaColores.rosaMexicano,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NodoNivel extends StatelessWidget {
  const NodoNivel({
    super.key,
    required this.nivel,
    required this.estrellas,
    required this.abierto,
    required this.actual,
    required this.alTocar,
  });

  final Nivel nivel;
  final int estrellas;
  final bool abierto;
  final bool actual;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final etiqueta = !abierto
        ? 'Nivel ${nivel.numero}, bloqueado'
        : 'Nivel ${nivel.numero}${nivel.esEvento ? ', fiesta' : ''}, $estrellas estrellas';
    final color = !abierto
        ? const Color(0xFFB9ADA2)
        : nivel.esEvento
        ? CocinaColores.amarilloMostaza
        : actual
        ? CocinaColores.rojoJitomate
        : CocinaColores.turquesaTalavera;
    return Semantics(
      button: abierto,
      label: etiqueta,
      child: GestureDetector(
        onTap: abierto ? alTocar : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: actual ? 58 : 50,
              height: actual ? 58 : 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: CocinaColores.tintaMole, width: 3),
                boxShadow: [
                  if (actual)
                    BoxShadow(
                      color: CocinaColores.rojoJitomate.withValues(alpha: .4),
                      spreadRadius: 6,
                    ),
                  const BoxShadow(
                    color: CocinaColores.tintaMole,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: !abierto
                  ? const Icon(
                      Icons.lock_rounded,
                      color: CocinaColores.cremaTortilla,
                    )
                  : nivel.esEvento
                  ? const Icon(
                      Icons.celebration_rounded,
                      color: CocinaColores.rojoJitomate,
                    )
                  : TextoContorno(
                      '${nivel.numero}',
                      tamano: actual ? 26 : 22,
                      color: Colors.white,
                    ),
            ),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < 3; i++)
                  Icon(
                    Icons.star_rounded,
                    size: 16,
                    color: i < estrellas
                        ? CocinaColores.amarilloMostaza
                        : CocinaColores.cremaTortilla,
                    shadows: const [
                      Shadow(color: CocinaColores.tintaMole, blurRadius: 2),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ColoniaProxima extends StatelessWidget {
  const ColoniaProxima({super.key, required this.nombre});

  final String nombre;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFD9CFC4),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: CocinaColores.tintaMole, width: 3),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock_rounded, size: 40, color: Color(0xFF5C4A3E)),
          TextoContorno(nombre, tamano: 22),
          Text(
            'Próximamente',
            style: CocinaTexto.ui(color: const Color(0xFF5C4A3E)),
          ),
        ],
      ),
    );
  }
}

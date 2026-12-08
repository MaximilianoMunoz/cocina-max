import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/chile_de_oro.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/equipo.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/equipo_screen.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/presentation/textos_partida.dart';

/// Menús: hamburguesas (desde el inicio), hot dogs y tacos al pastor. Los
/// nuevos se abren al subir de nivel y se compran con monedas o chiles; se
/// pueden probar gratis una vez.
class MenusScreen extends ConsumerWidget {
  const MenusScreen({super.key});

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
            titulo: 'Menús',
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              if (perfil != null) ...[
                PildoraDato(
                  icono: Icons.monetization_on_rounded,
                  texto: formatoMonedas(perfil.monedas),
                ),
                const SizedBox(width: 8),
                PildoraDato(
                  figura: const ChileDeOro(),
                  texto: '${perfil.chiles}',
                ),
              ],
            ],
          ),
          SizedBox(
            height: 22,
            child: compra.mensajeDeError == null
                ? null
                : Text(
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
                : Padding(
                    padding: const EdgeInsets.fromLTRB(40, 6, 40, 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final m in Menu.values)
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                              ),
                              child: TarjetaMenu(
                                menu: m,
                                perfil: perfil,
                                alComprar: compra.isLoading
                                    ? null
                                    : (conChiles) => control.comprarMenu(
                                        m,
                                        conChiles: conChiles,
                                      ),
                                alProbar: () {
                                  final primero = CatalogoNiveles.coloniaDe(m)
                                      .niveles
                                      .first;
                                  ref
                                      .read(nivelEnMapaProvider.notifier)
                                      .elegir(primero.id);
                                  const PrePartidaRoute().go(context);
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class TarjetaMenu extends StatelessWidget {
  const TarjetaMenu({
    super.key,
    required this.menu,
    required this.perfil,
    required this.alComprar,
    required this.alProbar,
  });

  final Menu menu;
  final PerfilJugador perfil;
  final void Function(bool conChiles)? alComprar;
  final VoidCallback alProbar;

  static const _muestra = {
    Menu.hamburguesas: [
      Ingrediente.panArriba,
      Ingrediente.lechuga,
      Ingrediente.queso,
      Ingrediente.carne,
      Ingrediente.panAbajo,
    ],
    Menu.hotDogs: [
      Ingrediente.salchicha,
      Ingrediente.cebolla,
      Ingrediente.jalapeno,
      Ingrediente.mostaza,
      Ingrediente.catsup,
    ],
    Menu.tacos: [
      Ingrediente.tortilla,
      Ingrediente.carnePastor,
      Ingrediente.pina,
      Ingrediente.cilantro,
      Ingrediente.cebolla,
    ],
  };

  @override
  Widget build(BuildContext context) {
    final tiene = ReglasProgreso.tieneMenu(perfil, menu);
    final abierto = ReglasProgreso.menuAbierto(perfil, menu);
    final prueba = ReglasProgreso.puedeProbar(perfil, menu);
    final precio = CatalogoMenus.precios[menu.name];
    final colonia = CatalogoNiveles.coloniaDe(menu).nombre;
    final (nombre, detalle) = switch (menu) {
      Menu.hamburguesas => (
        'Hamburguesas',
        'Carne a la plancha, queso, verduras y salsas.',
      ),
      Menu.hotDogs => (
        'Hot dogs',
        'Salchicha a la plancha, pan y sus aderezos.',
      ),
      Menu.tacos => (
        'Tacos al pastor',
        'El trompo, tortillas al comal, piña y cilantro.',
      ),
    };
    final Widget estado;
    if (tiene) {
      estado = Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: CocinaColores.verdeAguacate,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: CocinaColores.tintaMole, width: 3),
        ),
        child: const TextoContorno('Tu menú', tamano: 18),
      );
    } else {
      estado = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (abierto && precio != null)
            Row(
              children: [
                Expanded(
                  child: BotonPrecio(
                    color: CocinaColores.verdeAguacate,
                    etiqueta: 'Comprar con monedas',
                    alTocar: alComprar == null ? null : () => alComprar!(false),
                    child: TextoContorno(
                      formatoMonedas(precio.monedas),
                      tamano: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: BotonPrecio(
                    color: CocinaColores.moradoJamaica,
                    etiqueta: 'Comprar con chiles de oro',
                    alTocar: alComprar == null ? null : () => alComprar!(true),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const ChileDeOro(tam: 18),
                        const SizedBox(width: 3),
                        TextoContorno('${precio.chiles}', tamano: 16),
                      ],
                    ),
                  ),
                ),
              ],
            )
          else if (precio != null)
            Container(
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFE9DCC4),
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: CocinaColores.tintaMole, width: 2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_rounded, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    'Se abre en nivel ${precio.nivel}',
                    style: CocinaTexto.ui(tamano: 13, peso: FontWeight.w700),
                  ),
                ],
              ),
            ),
          if (prueba) ...[
            const SizedBox(height: 6),
            Semantics(
              button: true,
              child: GestureDetector(
                onTap: alProbar,
                child: Container(
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: CocinaColores.turquesaTalavera,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: CocinaColores.tintaMole,
                      width: 2.5,
                    ),
                  ),
                  child: const TextoContorno(
                    'Probar una partida gratis',
                    tamano: 14,
                  ),
                ),
              ),
            ),
          ],
        ],
      );
    }
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      decoration: BoxDecoration(
        color: tiene ? Colors.white : CocinaColores.cremaTortilla,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
        boxShadow: [
          const BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 3),
          if (!tiene && abierto)
            const BoxShadow(
              color: CocinaColores.amarilloMostaza,
              spreadRadius: 7,
            ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: ComidaApilada(
                menu: menu,
                capas: _muestra[menu]!,
                ancho: menu == Menu.tacos ? 150 : 110,
              ),
            ),
          ),
          Text(nombre, style: CocinaTexto.display(20)),
          Text(
            detalle,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: CocinaTexto.ui(
              tamano: 12,
              peso: FontWeight.w600,
              color: const Color(0xFF6B4A36),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: CocinaColores.tintaMole, width: 2),
            ),
            child: Text(
              colonia,
              style: CocinaTexto.ui(tamano: 11, peso: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          estado,
        ],
      ),
    );
  }
}

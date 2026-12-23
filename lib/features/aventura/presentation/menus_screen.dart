import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/equipo.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/barra_jugador.dart';
import '../../jugador/presentation/compra.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/domain/niveles.dart';

/// Menús: los pizarrones de la fonda. Hamburguesas (desde el inicio), hot
/// dogs y tacos al pastor; los nuevos se abren al subir de nivel y se
/// compran con monedas o chiles, y se pueden probar gratis una vez.
class MenusScreen extends ConsumerWidget {
  const MenusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    final compra = ref.watch(progresoControllerProvider);
    final control = ref.read(progresoControllerProvider.notifier);
    return FondoMenu(
      lugar: Lugar.fonda,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Menús',
            aviso: compra.mensajeDeError,
            alVolver: () => const InicioRoute().go(context),
            derecha: const [Saldo()],
          ),
          Expanded(
            child: perfil == null
                ? const Center(child: CircularProgressIndicator())
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 336),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final m in Menu.values) ...[
                              if (m.index > 0) const SizedBox(width: 15),
                              Expanded(
                                child: Pizarron(
                                  menu: m,
                                  perfil: perfil,
                                  alComprar: compra.isLoading
                                      ? null
                                      : (conChiles) => control.comprarMenu(
                                          m,
                                          conChiles: conChiles,
                                        ),
                                  alProbar: () {
                                    ref
                                        .read(nivelEnMapaProvider.notifier)
                                        .elegir(
                                          CatalogoNiveles.coloniaDe(m)
                                              .niveles
                                              .first
                                              .id,
                                        );
                                    const PrePartidaRoute().go(context);
                                  },
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Un menú escrito en su pizarrón: qué lleva, dónde se vende y cómo se
/// consigue.
class Pizarron extends StatelessWidget {
  const Pizarron({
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
      Ingrediente.jitomate,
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
    final colonias = [
      for (final c in CatalogoNiveles.colonias)
        if (c.niveles.first.menu == menu) c.nombre,
    ].join(' y ');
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
        'Del trompo, con piña, cebolla y cilantro.',
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 22, child: CustomPaint(painter: _Mecate())),
        Expanded(
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
            decoration: BoxDecoration(
              color: const Color(0xFF23413A),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFA9622F), width: 7),
              boxShadow: const [
                BoxShadow(color: Color(0xFF4E250D), spreadRadius: 2),
                BoxShadow(
                  color: Color(0x731A0A05),
                  blurRadius: 18,
                  spreadRadius: 2,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: FittedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: ComidaApilada(
                        menu: menu,
                        capas: _muestra[menu]!,
                        ancho: menu == Menu.tacos ? 176 : 124,
                      ),
                    ),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    nombre,
                    style: CocinaTexto.display(24)
                        .copyWith(color: const Color(0xFFFFF6DC), height: 1.15),
                  ),
                ),
                const SizedBox(height: 2),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Text(
                    detalle,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: CocinaTexto.ui(
                      tamano: 12.5,
                      peso: FontWeight.w500,
                      color: const Color(0xFFD6EBE0),
                    ).copyWith(height: 1.2),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  colonias,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: CocinaTexto.ui(
                    tamano: 12.5,
                    peso: FontWeight.w700,
                    color: const Color(0xFFFFE27A),
                  ),
                ),
                const SizedBox(height: 7),
                if (tiene)
                  const SelloEstado(
                    'Ya lo vendes',
                    icono: Icono.palomita,
                    alto: 42,
                    tamano: 17,
                  )
                else ...[
                  if (precio != null)
                    abierto
                        ? BotonesCompra(
                            que: 'el menú de ${nombre.toLowerCase()}',
                            monedas: precio.monedas,
                            chiles: precio.chiles,
                            alComprar: alComprar,
                          )
                        : SelloCandado(
                            nivel: precio.nivel,
                            monedas: precio.monedas,
                            alto: 32,
                          ),
                  if (prueba) ...[
                    SizedBox(height: abierto ? 10 : 7),
                    BotonCaramelo(
                      texto: 'Pruébalo gratis',
                      tonos: Tonos.rosa,
                      alto: 36,
                      radio: 13,
                      tamanoTexto: 16,
                      alPresionar: alProbar,
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// El mecate y el clavo de los que cuelga un pizarrón.
class _Mecate extends CustomPainter {
  const _Mecate();

  @override
  void paint(Canvas canvas, Size size) {
    final clavo = Offset(size.width / 2, 6);
    canvas
      ..drawPath(
        Path()
          ..moveTo(clavo.dx - 72, 40)
          ..lineTo(clavo.dx, clavo.dy)
          ..lineTo(clavo.dx + 72, 40),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..color = const Color(0xFFF3E2C0),
      )
      ..drawCircle(clavo, 5.6, Paint()..color = const Color(0xFF33434D))
      ..drawCircle(clavo, 4.2, Paint()..color = const Color(0xFFC6D2D8));
  }

  @override
  bool shouldRepaint(_Mecate old) => false;
}

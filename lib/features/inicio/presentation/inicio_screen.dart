import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_chef.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/logo_cocina_max.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/apariencia_chef.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/barra_jugador.dart';

enum _Modo { aventura, rapida, pareja }

/// Inicio: el food truck con tu chef, los 3 modos y "¡Jugar!".
class InicioScreen extends ConsumerStatefulWidget {
  const InicioScreen({super.key});

  @override
  ConsumerState<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends ConsumerState<InicioScreen> {
  // Selección visual de la tarjeta; no es estado de la app.
  _Modo _modo = _Modo.aventura;

  void _jugar() {
    switch (_modo) {
      case _Modo.aventura:
        const MapaRoute().go(context);
      case _Modo.rapida:
        ref.read(nivelEnMapaProvider.notifier).elegir(ReglasProgreso.idRapida);
        const PrePartidaRoute().go(context);
      case _Modo.pareja:
        const ParejaRoute().go(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilProvider).value;
    final apariencia = ref.watch(miAparienciaProvider);
    final siguiente = ref.watch(nivelElegidoProvider);
    return FondoMenu(
      child: Column(
        children: [
          const BarraJugador(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(40, 6, 40, 8),
              child: Row(
                children: [
                  Expanded(child: FoodTruck(apariencia: apariencia)),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 380,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (perfil != null && !perfil.chefCreado)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: BotonCaramelo(
                              texto: 'Arma tu chef',
                              color: CocinaColores.rosaMexicano,
                              alto: 44,
                              tamanoTexto: 18,
                              alPresionar: () => const ChefRoute().go(context),
                            ),
                          ),
                        Row(
                          children: [
                            for (final m in _Modo.values)
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 3,
                                  ),
                                  child: TarjetaModo(
                                    icono: switch (m) {
                                      _Modo.aventura => Icons.map_rounded,
                                      _Modo.rapida => Icons.timer_rounded,
                                      _Modo.pareja => Icons.people_alt_rounded,
                                    },
                                    titulo: switch (m) {
                                      _Modo.aventura => 'Aventura',
                                      _Modo.rapida => 'Rápida',
                                      _Modo.pareja => 'En pareja',
                                    },
                                    detalle: switch (m) {
                                      _Modo.aventura =>
                                        '${siguiente.colonia} · ${siguiente.numero}',
                                      _Modo.rapida =>
                                        'Récord \$${perfil?.recordRapida ?? 0}',
                                      _Modo.pareja => 'Coop o versus',
                                    },
                                    seleccionada: _modo == m,
                                    alTocar: () => setState(() => _modo = m),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        BotonCaramelo(
                          texto: '¡Jugar!',
                          color: CocinaColores.rojoJitomate,
                          alto: 70,
                          ancho: 380,
                          tamanoTexto: 38,
                          alPresionar: _jugar,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            BotonNav(
                              icono: Icons.outdoor_grill_rounded,
                              texto: 'Equipo',
                              alTocar: () => const MejorasRoute().go(context),
                            ),
                            BotonNav(
                              icono: Icons.face_rounded,
                              texto: 'Chef',
                              alTocar: () => const ChefRoute().go(context),
                            ),
                            BotonNav(
                              icono: Icons.settings_rounded,
                              texto: 'Ajustes',
                              alTocar: () => const AjustesRoute().go(context),
                            ),
                          ],
                        ),
                      ],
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

/// El food truck del inicio con tu chef en la ventanilla.
class FoodTruck extends StatelessWidget {
  const FoodTruck({super.key, required this.apariencia});

  final AparienciaChef apariencia;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final ancho = c.maxWidth.clamp(200.0, 360.0);
        final alto = ancho * .72;
        return Center(
          child: SizedBox(
            width: ancho,
            height: alto,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: alto * .16,
                  height: alto * .62,
                  child: Container(
                    decoration: BoxDecoration(
                      color: CocinaColores.rosaMexicano,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(26),
                        topRight: Radius.circular(40),
                        bottomLeft: Radius.circular(14),
                        bottomRight: Radius.circular(14),
                      ),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 4,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: ancho * .08,
                  top: alto * .25,
                  width: ancho * .56,
                  height: alto * .36,
                  child: Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5A2A14),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 4,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: OverflowBox(
                      alignment: Alignment.topCenter,
                      maxHeight: double.infinity,
                      child: Padding(
                        padding: EdgeInsets.only(top: alto * .04),
                        child: ChefFigura(
                          apariencia: apariencia,
                          pose: PoseChef.parado,
                          alto: alto * .5,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: ancho * .05,
                  top: alto * .2,
                  width: ancho * .62,
                  height: alto * .07,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          CocinaColores.rojoJitomate,
                          CocinaColores.cremaTortilla,
                        ],
                        stops: [.5, .5],
                        tileMode: TileMode.repeated,
                        end: Alignment(-.85, 0),
                      ),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                Positioned(
                  right: ancho * .05,
                  top: alto * .25,
                  width: ancho * .22,
                  height: alto * .2,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFCFF3F7), Color(0xFF8ED6E2)],
                      ),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 4,
                      ),
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(22),
                        topLeft: Radius.circular(6),
                        bottomLeft: Radius.circular(6),
                        bottomRight: Radius.circular(6),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: Center(child: LogoCocinaMax(alto: alto * .3)),
                ),
                for (final x in [.14, .7])
                  Positioned(
                    left: ancho * x,
                    top: alto * .68,
                    width: alto * .26,
                    height: alto * .26,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF4A4340),
                        border: Border.all(
                          color: CocinaColores.tintaMole,
                          width: 4,
                        ),
                      ),
                      child: Center(
                        child: Container(
                          width: alto * .09,
                          height: alto * .09,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFC9D3D8),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class TarjetaModo extends StatelessWidget {
  const TarjetaModo({
    super.key,
    required this.icono,
    required this.titulo,
    required this.detalle,
    required this.seleccionada,
    required this.alTocar,
  });

  final IconData icono;
  final String titulo;
  final String detalle;
  final bool seleccionada;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: seleccionada,
      label: '$titulo, $detalle',
      child: GestureDetector(
        onTap: alTocar,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: 98,
          transform: Matrix4.translationValues(0, seleccionada ? -3 : 0, 0),
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: BoxDecoration(
            color: seleccionada
                ? CocinaColores.cremaTortilla
                : CocinaColores.cremaTortilla.withValues(alpha: .82),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: CocinaColores.tintaMole, width: 3),
            boxShadow: [
              if (seleccionada)
                const BoxShadow(
                  color: CocinaColores.amarilloMostaza,
                  spreadRadius: 4,
                ),
              const BoxShadow(
                color: CocinaColores.tintaMole,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icono, size: 32, color: CocinaColores.moradoJamaica),
              Text(titulo, style: CocinaTexto.display(17)),
              Text(
                detalle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CocinaTexto.ui(
                  tamano: 11,
                  color: const Color(0xFF6B4A36),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BotonNav extends StatelessWidget {
  const BotonNav({
    super.key,
    required this.icono,
    required this.texto,
    required this.alTocar,
  });

  final IconData icono;
  final String texto;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Semantics(
        button: true,
        label: texto,
        child: GestureDetector(
          onTap: alTocar,
          child: Container(
            width: 84,
            height: 54,
            decoration: BoxDecoration(
              color: CocinaColores.moradoJamaica,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: CocinaColores.tintaMole, width: 3),
              boxShadow: const [
                BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 4)),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icono, color: CocinaColores.amarilloMostaza, size: 22),
                ExcludeSemantics(child: TextoContorno(texto, tamano: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

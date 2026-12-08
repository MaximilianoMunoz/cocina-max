import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/logo_cocina_max.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/apariencia_chef.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/barra_jugador.dart';
import '../../truck/domain/apariencia_truck.dart';
import '../../truck/presentation/truck_del_jugador.dart';
import 'aviso_invitacion.dart';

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
                  Expanded(
                    child: TruckConChef(
                      apariencia: apariencia,
                      truck: perfil?.truck ?? const AparienciaTruck(),
                      alTocarChef: () => const ChefRoute().go(context),
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 380,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const AvisoInvitacion(),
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
                          children: [
                            for (final (icono, texto, ir) in [
                              (
                                Icons.outdoor_grill_rounded,
                                'Equipo',
                                () => const MejorasRoute().go(context),
                              ),
                              (
                                Icons.local_shipping_rounded,
                                'Mi truck',
                                () => const MiTruckRoute().go(context),
                              ),
                              (
                                Icons.restaurant_menu_rounded,
                                'Menús',
                                () => const MenusRoute().go(context),
                              ),
                              (
                                Icons.storefront_rounded,
                                'Tienda',
                                () => const TiendaRoute().go(context),
                              ),
                              (
                                Icons.group_rounded,
                                'Amigos',
                                () => const AmigosRoute().go(context),
                              ),
                              (
                                Icons.settings_rounded,
                                'Ajustes',
                                () => const AjustesRoute().go(context),
                              ),
                            ])
                              Expanded(
                                child: BotonNav(
                                  icono: icono,
                                  texto: texto,
                                  alTocar: ir,
                                ),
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

/// Tu truck como lo arreglaste, con el logo arriba y tu chef a un lado
/// (tocarlo abre el creador de chef).
class TruckConChef extends StatelessWidget {
  const TruckConChef({
    super.key,
    required this.apariencia,
    required this.truck,
    required this.alTocarChef,
  });

  final AparienciaChef apariencia;
  final AparienciaTruck truck;
  final VoidCallback alTocarChef;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final logo = (c.maxHeight * .2).clamp(40.0, 80.0);
        final ancho = [
          c.maxWidth * .78,
          (c.maxHeight - logo - 8) * 360 / 230,
          360.0,
        ].reduce((a, b) => a < b ? a : b);
        final alto = ancho * 230 / 360;
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LogoCocinaMax(alto: logo),
            const SizedBox(height: 8),
            SizedBox(
              width: c.maxWidth,
              height: alto,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: (c.maxWidth - ancho - alto * .25) / 2,
                    top: 0,
                    child: TruckDelJugador(truck: truck, ancho: ancho),
                  ),
                  Positioned(
                    left: (c.maxWidth + ancho) / 2 - alto * .3,
                    bottom: 0,
                    child: Semantics(
                      button: true,
                      label: 'Cambiar a tu chef',
                      child: GestureDetector(
                        onTap: alTocarChef,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            ChefFigura(apariencia: apariencia, alto: alto * .8),
                            Positioned(
                              right: 0,
                              top: alto * .08,
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: CocinaColores.amarilloMostaza,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: CocinaColores.tintaMole,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.edit_rounded,
                                  size: 14,
                                  color: CocinaColores.tintaMole,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
      padding: const EdgeInsets.symmetric(horizontal: 2.5),
      child: Semantics(
        button: true,
        label: texto,
        child: GestureDetector(
          onTap: alTocar,
          child: Container(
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
                ExcludeSemantics(
                  child: FittedBox(child: TextoContorno(texto, tamano: 12)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

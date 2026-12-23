import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_chef.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/arte/svg_truck.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/logo_cocina_max.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../amigos/application/amigos_providers.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/barra_jugador.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/presentation/textos_partida.dart';
import '../../truck/domain/apariencia_truck.dart';
import '../../truck/presentation/truck_del_jugador.dart';
import 'aviso_invitacion.dart';

enum ModoInicio { aventura, rapida, pareja }

/// Inicio: tu truck en la calle con tu chef, el modo de juego y "¡Jugar!".
class InicioScreen extends ConsumerStatefulWidget {
  const InicioScreen({super.key});

  @override
  ConsumerState<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends ConsumerState<InicioScreen> {
  // Selección visual de la pantalla; no es estado de la app.
  ModoInicio _modo = ModoInicio.aventura;

  void _jugar(Nivel siguiente) {
    switch (_modo) {
      case ModoInicio.aventura:
        ref.read(nivelEnMapaProvider.notifier).elegir(siguiente.id);
        const PrePartidaRoute().go(context);
      case ModoInicio.rapida:
        ref.read(nivelEnMapaProvider.notifier).elegir(ReglasProgreso.idRapida);
        const PrePartidaRoute().go(context);
      case ModoInicio.pareja:
        const ParejaRoute().go(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilProvider).value;
    final invitaciones = ref.watch(misInvitacionesProvider).value ?? const [];
    final siguiente = perfil == null
        ? CatalogoNiveles.todos.first
        : ReglasProgreso.nivelSiguiente(perfil);
    return FondoMenu(
      adornos: [EnTuCalle(perfil: perfil)],
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 3),
            child: BarraJugador(),
          ),
          Expanded(
            child: Align(
              alignment: const Alignment(1, -.2),
              child: SizedBox(
                width: 276,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Selector<ModoInicio>(
                      noche: true,
                      alto: 46,
                      tamanoTexto: 14.5,
                      opciones: const [
                        (ModoInicio.aventura, 'Aventura', Icono.mapa),
                        (ModoInicio.rapida, 'Rápida', Icono.reloj),
                        (ModoInicio.pareja, 'En pareja', Icono.pareja),
                      ],
                      elegida: _modo,
                      alElegir: (m) => setState(() => _modo = m),
                    ),
                    const SizedBox(height: 9),
                    SizedBox(
                      height: 66,
                      child: invitaciones.isNotEmpty
                          ? AvisoInvitacion(invitacion: invitaciones.first)
                          : perfil != null && !perfil.chefCreado
                          ? BotonCaramelo(
                              texto: 'Arma tu chef',
                              tonos: Tonos.rosa,
                              ancho: 276,
                              tamanoTexto: 26,
                              icono: AvatarChef(
                                apariencia: perfil.apariencia,
                                tam: 46,
                              ),
                              alPresionar: () => const ChefRoute().go(context),
                            )
                          : TarjetaSiguiente(
                              modo: _modo,
                              siguiente: siguiente,
                              recordRapida: perfil?.recordRapida ?? 0,
                            ),
                    ),
                    const SizedBox(height: 11),
                    BotonCaramelo(
                      texto: '¡Jugar!',
                      alto: 78,
                      ancho: 276,
                      tamanoTexto: 40,
                      radio: 24,
                      alPresionar: () => _jugar(siguiente),
                    ),
                    const SizedBox(height: 14),
                    AccesosInicio(perfil: perfil),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Lo que sigue en el modo elegido. En Aventura abre el mapa.
class TarjetaSiguiente extends StatelessWidget {
  const TarjetaSiguiente({
    super.key,
    required this.modo,
    required this.siguiente,
    required this.recordRapida,
  });

  final ModoInicio modo;
  final Nivel siguiente;
  final int recordRapida;

  @override
  Widget build(BuildContext context) {
    final reto = siguiente.reto;
    final (titulo, detalle) = switch (modo) {
      ModoInicio.aventura => (
        '${siguiente.colonia} · Nivel ${siguiente.numero}',
        reto == null
            ? 'Primera estrella: ${formatoMonedas(siguiente.metas.first)}'
            : 'Reto: ${enMinuscula(descripcionReto(reto))}',
      ),
      ModoInicio.rapida => (
        'Un minuto, sin mapa',
        recordRapida == 0
            ? 'Junta todo lo que puedas'
            : 'Tu récord: ${formatoMonedas(recordRapida)}',
      ),
      ModoInicio.pareja => ('Con un amigo', 'Cooperativo o versus en línea'),
    };
    final tarjeta = Papel(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 44,
            child: Relieve(
              tonos: switch (modo) {
                ModoInicio.aventura => Tonos.rojo,
                ModoInicio.rapida => Tonos.morado,
                ModoInicio.pareja => Tonos.morado,
              },
              redondo: true,
              child: Center(
                child: switch (modo) {
                  ModoInicio.aventura => TextoRelieve(
                    '${siguiente.numero}',
                    tonos: Tonos.rojo,
                    tamano: 23,
                  ),
                  ModoInicio.rapida => const IconoJuego(Icono.reloj, tam: 26),
                  ModoInicio.pareja => const IconoJuego(Icono.pareja, tam: 28),
                },
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    titulo,
                    style: CocinaTexto.display(17)
                        .copyWith(color: CocinaColores.tintaTitulo),
                  ),
                ),
                Text(
                  detalle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CocinaTexto.ui(
                    tamano: 12.5,
                    color: const Color(0xFF7A4A2E),
                  ),
                ),
              ],
            ),
          ),
          if (modo == ModoInicio.aventura)
            const IconoJuego(Icono.siguiente, tam: 18),
        ],
      ),
    );
    if (modo != ModoInicio.aventura) return tarjeta;
    return Presionable(
      alPresionar: () => const MapaRoute().go(context),
      etiqueta: '$titulo. $detalle. Ver el mapa',
      builder: (context, hundido) => Transform.translate(
        offset: Offset(0, hundido ? 2 : 0),
        child: tarjeta,
      ),
    );
  }
}

/// A dónde más ir. El globito rojo avisa de algo por comprar o contestar.
class AccesosInicio extends ConsumerWidget {
  const AccesosInicio({super.key, required this.perfil});

  final PerfilJugador? perfil;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = this.perfil;
    final solicitudes = ref.watch(solicitudesPorContestarProvider);
    final piezas = perfil == null ? 0 : ReglasProgreso.piezasAlAlcance(perfil);
    final menus = perfil == null ? 0 : ReglasProgreso.menusAlAlcance(perfil);
    return Row(
      children: [
        for (final (i, (dibujo, texto, nuevos, ir))
            in <(Widget, String, int, VoidCallback)>[
              (
                const IconoJuego(Icono.equipo, tam: 40),
                'Equipo',
                piezas,
                () => const MejorasRoute().go(context),
              ),
              (
                TruckDelJugador(
                  truck: perfil?.truck ?? const AparienciaTruck(),
                  ancho: 48,
                ),
                'Mi truck',
                0,
                () => const MiTruckRoute().go(context),
              ),
              (
                const IconoJuego(Icono.menus, tam: 42),
                'Menús',
                menus,
                () => const MenusRoute().go(context),
              ),
              (
                const IconoJuego(Icono.tienda, tam: 38),
                'Tienda',
                0,
                () => const TiendaRoute().go(context),
              ),
              (
                SvgPicture.string(svgAmigos, width: 44, height: 40),
                'Amigos',
                solicitudes,
                () => const AmigosRoute().go(context),
              ),
            ].indexed) ...[
          if (i > 0) const SizedBox(width: 5),
          Expanded(
            child: BotonAcceso(
              dibujo: dibujo,
              texto: texto,
              nuevos: nuevos,
              alTocar: ir,
            ),
          ),
        ],
      ],
    );
  }
}

class BotonAcceso extends StatelessWidget {
  const BotonAcceso({
    super.key,
    required this.dibujo,
    required this.texto,
    required this.alTocar,
    this.nuevos = 0,
  });

  final Widget dibujo;
  final String texto;
  final int nuevos;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: alTocar,
    etiqueta: nuevos == 0 ? texto : '$texto, $nuevos por ver',
    builder: (context, hundido) => Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          height: 68,
          width: double.infinity,
          child: Relieve(
            tonos: Tonos.morado,
            radio: 15,
            hundido: hundido,
            child: Column(
              children: [
                Expanded(child: Center(child: dibujo)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(3, 0, 3, 7),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      texto,
                      style: CocinaTexto.display(11.5)
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (nuevos > 0)
          Positioned(right: -5, top: -6, child: Globito('$nuevos')),
      ],
    ),
  );
}

/// El truck estacionado y tu chef saludando, apoyados en la banqueta.
/// Tocar al chef abre el creador.
class EnTuCalle extends ConsumerWidget {
  const EnTuCalle({super.key, required this.perfil});

  final PerfilJugador? perfil;

  /// Lo que ocupan los botones a la derecha.
  static const _derecha = 276 + 14;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final apariencia = ref.watch(miAparienciaProvider);
    final truck = perfil?.truck ?? const AparienciaTruck();
    final margen = margenDe(context);
    return LayoutBuilder(
      builder: (context, c) {
        // Lo que queda a la izquierda, centrado y hasta un tamaño parejo.
        final libre = c.maxWidth - margen - _derecha;
        final ancho = (libre - 18).clamp(300.0, 540.0);
        final e = ancho / 512;
        final x = (libre - ancho) / 2 + 9;
        // En pantallas altas cabe el logo arriba del truck.
        final arribaDelTruck = c.maxHeight - 60 - pisoTruck * e - 72;
        return Stack(
          children: [
            Positioned(
              left: x + 484 * e - 54,
              bottom: pisoCalle - 12,
              child: SvgPicture.string(svgFarol, width: 108, height: 186),
            ),
            if (arribaDelTruck > 90)
              Positioned(
                left: x,
                width: ancho * .9,
                top: 72,
                height: arribaDelTruck,
                child: Center(
                  child: LogoCocinaMax(
                    alto: (arribaDelTruck * .9).clamp(80, 150),
                  ),
                ),
              ),
            Positioned(
              left: x,
              bottom: 60 - (tamanoTruck.height - pisoTruck) * e * .985,
              child: TruckDelJugador(
                truck: truck,
                ancho: tamanoTruck.width * e * .985,
              ),
            ),
            Positioned(
              left: x + 448 * e - anchoChef * 1.06 * e / 2,
              bottom: 32 - (altoChef - 170) * 1.06 * e,
              child: Semantics(
                button: true,
                label: 'Cambiar a tu chef',
                child: GestureDetector(
                  onTap: () => const ChefRoute().go(context),
                  child: ChefFigura(
                    apariencia: apariencia,
                    alto: altoChef * 1.06 * e,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 4,
              bottom: 66,
              child: SvgPicture.string(svgMacetaBarro, width: 46, height: 60),
            ),
          ],
        );
      },
    );
  }
}

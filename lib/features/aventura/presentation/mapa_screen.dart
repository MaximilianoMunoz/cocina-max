import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_mapa.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/equipo.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/barra_jugador.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/presentation/textos_partida.dart';
import '../../truck/presentation/truck_del_jugador.dart';

/// Mapa de aventura: el camino de tu truck por las colonias.
class MapaScreen extends ConsumerWidget {
  const MapaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    return FondoMenu(
      adornos: [
        if (perfil != null)
          CaminoDeNiveles(
            perfil: perfil,
            alElegir: (nivel) {
              ref.read(nivelEnMapaProvider.notifier).elegir(nivel.id);
              const PrePartidaRoute().go(context);
            },
          ),
        // Para que se lea lo de arriba sobre cualquier colonia.
        const Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: 76,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x992A0A3C), Color(0x002A0A3C)],
                ),
              ),
            ),
          ),
        ),
      ],
      child: Align(
        alignment: Alignment.topCenter,
        child: EncabezadoMenu(
          titulo: 'Aventura',
          alVolver: () => const InicioRoute().go(context),
          derecha: const [Saldo(estrellas: true)],
        ),
      ),
    );
  }
}

/// Las colonias en fila con su camino y sus niveles. Abre donde te
/// quedaste.
class CaminoDeNiveles extends StatefulWidget {
  const CaminoDeNiveles({
    super.key,
    required this.perfil,
    required this.alElegir,
  });

  final PerfilJugador perfil;
  final void Function(Nivel) alElegir;

  @override
  State<CaminoDeNiveles> createState() => _CaminoDeNivelesState();
}

class _CaminoDeNivelesState extends State<CaminoDeNiveles> {
  ScrollController? _control;

  @override
  void dispose() {
    _control?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final perfil = widget.perfil;
    final colonias = CatalogoNiveles.colonias;
    final siguiente = ReglasProgreso.nivelSiguiente(perfil);
    return LayoutBuilder(
      builder: (context, c) {
        // El mapa llena el alto; en pantallas altas todo crece parejo.
        final e = c.maxHeight / altoMapa;
        final total = (anchoColonia * colonias.length + anchoProxima) * e;
        final control = _control ??= ScrollController(
          initialScrollOffset: () {
            for (final (i, colonia) in colonias.indexed) {
              final k = colonia.niveles.indexWhere((n) => n.id == siguiente.id);
              if (k < 0) continue;
              final x = (i * anchoColonia + nodosMapa[i][k].$1) * e;
              return (x - c.maxWidth * .5)
                  .clamp(0.0, math.max(0.0, total - c.maxWidth))
                  .toDouble();
            }
            return 0.0;
          }(),
        );
        return ListView(
          controller: control,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.zero,
          children: [
            for (final (i, colonia) in colonias.indexed)
              SizedBox(
                width: anchoColonia * e,
                child: FittedBox(
                  child: SizedBox(
                    width: anchoColonia,
                    height: altoMapa,
                    child: ColoniaEnMapa(
                      indice: i,
                      colonia: colonia,
                      perfil: perfil,
                      siguiente: siguiente,
                      alElegir: widget.alElegir,
                    ),
                  ),
                ),
              ),
            for (final nombre in CatalogoNiveles.proximamente)
              SizedBox(
                width: anchoProxima * e,
                child: FittedBox(
                  child: SizedBox(
                    width: anchoProxima,
                    height: altoMapa,
                    child: ColoniaProxima(
                      nombre: nombre,
                      indice: colonias.length,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Una colonia: su dibujo, su letrero con las estrellas y sus niveles.
class ColoniaEnMapa extends StatelessWidget {
  const ColoniaEnMapa({
    super.key,
    required this.indice,
    required this.colonia,
    required this.perfil,
    required this.siguiente,
    required this.alElegir,
  });

  final int indice;
  final Colonia colonia;
  final PerfilJugador perfil;
  final Nivel siguiente;
  final void Function(Nivel) alElegir;

  static const _tonos = [Tonos.rosa, Tonos.rojo, Tonos.talavera, Tonos.morado];

  @override
  Widget build(BuildContext context) {
    final niveles = colonia.niveles;
    final nodos = nodosMapa[indice];
    final estrellas = niveles.fold<int>(
      0,
      (s, n) => s + ReglasProgreso.estrellasDe(perfil, n),
    );
    final actual = niveles.indexWhere((n) => n.id == siguiente.id);
    final cerrado = !ReglasProgreso.tieneMenu(perfil, niveles.first.menu);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: RepaintBoundary(
            child: SvgPicture.string(svgColonia(indice), fit: BoxFit.fill),
          ),
        ),
        if (actual >= 0)
          Positioned(
            left: nodos[actual].$1 - 58,
            top: nodos[actual].$2 - 98,
            child: IgnorePointer(
              child: TruckDelJugador(truck: perfil.truck, ancho: 104),
            ),
          ),
        for (final (k, nivel) in niveles.indexed)
          Positioned(
            left: nodos[k].$1 - 60,
            top: nodos[k].$2 - 60,
            child: NodoNivel(
              nivel: nivel,
              estrellas: ReglasProgreso.estrellasDe(perfil, nivel),
              abierto: ReglasProgreso.desbloqueado(perfil, nivel),
              actual: k == actual,
              hastaLaOrilla: anchoColonia - nodos[k].$1,
              alTocar: () => alElegir(nivel),
            ),
          ),
        Positioned(
          left: 34,
          top: 70,
          child: LetreroColonia(
            nombre: colonia.nombre,
            detalle: '$estrellas/${niveles.length * 3}',
            tonos: _tonos[indice % _tonos.length],
          ),
        ),
        if (cerrado)
          Positioned(
            left: 34,
            top: 114,
            child: AvisoMenu(perfil: perfil, menu: niveles.first.menu),
          ),
      ],
    );
  }
}

/// El letrero de una colonia, con lo que llevas de sus estrellas.
class LetreroColonia extends StatelessWidget {
  const LetreroColonia({
    super.key,
    required this.nombre,
    required this.detalle,
    required this.tonos,
    this.icono = Icono.estrella,
  });

  final String nombre;
  final String detalle;
  final Tonos tonos;
  final Icono icono;

  @override
  Widget build(BuildContext context) => Relieve(
    tonos: tonos,
    radio: 12,
    child: SizedBox(
      height: 36,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextoRelieve(nombre, tonos: tonos, tamano: 17),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.fromLTRB(4, 2, 7, 2),
              decoration: BoxDecoration(
                color: const Color(0x47000000),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Row(
                children: [
                  IconoJuego(icono, tam: 16),
                  const SizedBox(width: 3),
                  Text(
                    detalle,
                    style: CocinaTexto.display(13)
                        .copyWith(color: Colors.white),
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
    return Presionable(
      alPresionar: () => const MenusRoute().go(context),
      etiqueta: '$texto. Ir a Menús',
      builder: (context, hundido) => Container(
        height: 32,
        padding: const EdgeInsets.fromLTRB(6, 0, 12, 0),
        decoration: decoracionNoche(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const IconoJuego(Icono.menus, tam: 24),
            const SizedBox(width: 6),
            Text(
              texto,
              style: CocinaTexto.ui(
                tamano: 12.5,
                peso: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Un nivel del camino en un cuadro de 120 (el botón es el centro): su
/// número, si es de reloj o por clientes, sus estrellas y, en el que sigue,
/// su reto.
class NodoNivel extends StatelessWidget {
  const NodoNivel({
    super.key,
    required this.nivel,
    required this.estrellas,
    required this.abierto,
    required this.actual,
    required this.hastaLaOrilla,
    required this.alTocar,
  });

  final Nivel nivel;
  final int estrellas;
  final bool abierto;
  final bool actual;

  /// Del centro del nivel a la orilla derecha de su colonia: la que sigue
  /// se pinta encima y taparía el letrero del reto.
  final double hastaLaOrilla;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final etiqueta = !abierto
        ? 'Nivel ${nivel.numero}, bloqueado'
        : 'Nivel ${nivel.numero}${nivel.esEvento ? ', fiesta' : ''}, ${nivel.comoAcaba}, $estrellas estrellas';
    final reto = nivel.reto;
    return SizedBox.square(
      dimension: 120,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          if (nivel.esEvento) ...[
            // La fiesta de la colonia: una piñata en lugar del número.
            if (actual)
              SvgPicture.string(svgResplandor, width: 116, height: 116),
            Positioned(
              top: 60 - 46 * centroPinata / 70,
              child: SvgPicture.string(
                svgPinata(abierto ? 7 : 0),
                width: 92 * anchoPinata / altoPinata,
                height: 92,
              ),
            ),
            if (!abierto) const IconoJuego(Icono.candado, tam: 26),
          ] else
            SvgPicture.string(
              svgNodo(abierto: abierto, actual: actual),
              width: 120,
              height: 120,
            ),
          Presionable(
            alPresionar: abierto ? alTocar : null,
            etiqueta: etiqueta,
            builder: (context, hundido) => SizedBox.square(
              dimension: 64,
              child: !abierto || nivel.esEvento
                  ? null
                  : Center(
                      child: TextoContorno(
                        '${nivel.numero}',
                        tamano: actual ? 28 : 22,
                        color: Colors.white,
                        borde: actual ? Tonos.rojo.linea : Tonos.talavera.linea,
                      ),
                    ),
            ),
          ),
          if (abierto)
            Positioned(
              left: actual ? 80 : 74,
              top: actual ? 18 : 25,
              child: ExcludeSemantics(child: _SelloFin(nivel)),
            ),
          if (abierto && (estrellas > 0 || !actual))
            Positioned(
              top: actual ? 92 : 80,
              child: ExcludeSemantics(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 1.5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFDF6),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: CocinaColores.orillaPapel,
                      width: 1.5,
                    ),
                  ),
                  child: TresEstrellas(estrellas, tam: 14),
                ),
              ),
            )
          else if (actual && reto != null)
            Positioned(
              top: 97,
              // Centrado bajo el nivel, o recorrido si no cabe.
              left: hastaLaOrilla < 125 ? -125 : -60,
              right: math.max(-60, 66 - hastaLaOrilla),
              child: Align(
                alignment: hastaLaOrilla < 125
                    ? Alignment.centerRight
                    : Alignment.center,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 3, 10, 4),
                  decoration: decoracionNoche(12),
                  child: Text(
                    descripcionReto(reto),
                    maxLines: 1,
                    softWrap: false,
                    style: CocinaTexto.display(12.5)
                        .copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// El sello del nivel: un reloj o la fila de clientes.
class _SelloFin extends StatelessWidget {
  const _SelloFin(this.nivel);

  final Nivel nivel;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(2.5),
    decoration: BoxDecoration(
      // La fila es amarilla: sobre blanco se pierde.
      color: nivel.porClientes
          ? CocinaColores.moradoNoche
          : const Color(0xFFFFFDF6),
      shape: BoxShape.circle,
      border: Border.all(
        color: nivel.porClientes
            ? CocinaColores.orillaDorada
            : CocinaColores.orillaPapel,
        width: 2,
      ),
    ),
    child: IconoJuego(nivel.iconoFin, tam: 20),
  );
}

/// La colonia que sigue: se ve, pero todavía no se puede ir.
class ColoniaProxima extends StatelessWidget {
  const ColoniaProxima({super.key, required this.nombre, required this.indice});

  final String nombre;
  final int indice;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '$nombre, próximamente',
    excludeSemantics: true,
    child: Stack(
      children: [
        Positioned.fill(
          child: SvgPicture.string(svgColonia(indice), fit: BoxFit.fill),
        ),
        Positioned(
          left: 34,
          top: 70,
          child: LetreroColonia(
            nombre: nombre,
            detalle: 'Muy pronto',
            tonos: Tonos.oro,
            icono: Icono.reloj,
          ),
        ),
      ],
    ),
  );
}

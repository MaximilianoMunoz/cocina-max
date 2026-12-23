import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/cocina/svg_piezas.dart';
import '../../../shared/presentation/arte/svg_equipo.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/presentation/textos_partida.dart';
import '../application/perfil_providers.dart';
import '../domain/equipo.dart';
import '../domain/perfil_jugador.dart';
import '../domain/reglas_progreso.dart';
import 'barra_jugador.dart';
import 'compra.dart';

/// Equipo, en el taller: plancha, freidora, aguas, toldo y letrero (cada
/// uno con tres piezas que se abren al subir de nivel y luego se compran)
/// y las ayudas de un solo uso.
class EquipoScreen extends ConsumerStatefulWidget {
  const EquipoScreen({super.key});

  @override
  ConsumerState<EquipoScreen> createState() => _EquipoScreenState();
}

class _EquipoScreenState extends ConsumerState<EquipoScreen> {
  /// `null` = la pestaña de ayudas.
  Equipo? _pestana = Equipo.plancha;

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilProvider).value;
    final compra = ref.watch(progresoControllerProvider);
    final control = ref.read(progresoControllerProvider.notifier);
    final pestana = _pestana;
    return FondoMenu(
      lugar: Lugar.taller,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Equipo',
            aviso: compra.mensajeDeError,
            alVolver: () => const InicioRoute().go(context),
            derecha: const [Saldo()],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 46,
            child: Row(
              children: [
                for (final e in Equipo.values) ...[
                  Expanded(
                    child: PestanaEquipo(
                      texto: e == Equipo.aguas ? 'Aguas' : e.nombre,
                      dibujo: SvgPicture.string(
                        dibujoPieza(e, 1),
                        width: 34,
                        height: 27,
                      ),
                      elegida: pestana == e,
                      porComprar:
                          perfil != null &&
                          ReglasProgreso.piezaAlAlcance(perfil, e),
                      alTocar: () => setState(() => _pestana = e),
                    ),
                  ),
                  const SizedBox(width: 7),
                ],
                Expanded(
                  child: PestanaEquipo(
                    texto: 'Ayudas',
                    dibujo: const IconoJuego(Icono.rayo, tam: 25),
                    elegida: pestana == null,
                    alTocar: () => setState(() => _pestana = null),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: perfil == null
                ? const Center(child: CircularProgressIndicator())
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 330),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 12, bottom: 22),
                        child: pestana == null
                            ? _Ayudas(
                                perfil: perfil,
                                alComprar: compra.isLoading
                                    ? null
                                    : control.comprarPowerUp,
                              )
                            : _Piezas(
                                key: ValueKey(pestana),
                                perfil: perfil,
                                equipo: pestana,
                                alComprar: compra.isLoading
                                    ? null
                                    : (conChiles) => control.comprarPieza(
                                        pestana,
                                        conChiles: conChiles,
                                      ),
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

/// Una pestaña con su dibujo; [porComprar] le pone un punto si ya te
/// alcanza para algo.
class PestanaEquipo extends StatelessWidget {
  const PestanaEquipo({
    super.key,
    required this.texto,
    required this.dibujo,
    required this.elegida,
    required this.alTocar,
    this.porComprar = false,
  });

  final String texto;
  final Widget dibujo;
  final bool elegida;
  final bool porComprar;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: alTocar,
    etiqueta: porComprar ? '$texto, ya te alcanza para una pieza' : texto,
    elegido: elegida,
    builder: (context, hundido) {
      final contenido = Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                dibujo,
                const SizedBox(width: 6),
                Text(
                  texto,
                  style: CocinaTexto.display(14.5).copyWith(
                    color: elegida ? const Color(0xFF5A3000) : Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: elegida
                ? Relieve(tonos: Tonos.oro, radio: 14, child: contenido)
                : DecoratedBox(
                    decoration: decoracionNoche(14),
                    child: contenido,
                  ),
          ),
          if (porComprar && !elegida)
            const Positioned(top: -5, right: -4, child: Globito('!', tam: 19)),
        ],
      );
    },
  );
}

/// Dibujo de cada pieza para su tarjeta (con algo cocinándose, para que se
/// vea en uso).
String dibujoPieza(Equipo e, int i) => _dibujos.putIfAbsent((e, i), () {
  final nivel = i + 1;
  return switch (e) {
    Equipo.plancha => svgPiezaPlancha(nivel),
    Equipo.freidora => svgPiezaFreidora(nivel),
    Equipo.aguas => svgPiezaAguas(nivel),
    Equipo.toldo => svgToldo(nivel),
    Equipo.letrero => svgLetrero(nivel),
  };
});

final _dibujos = <(Equipo, int), String>{};

/// Las tres piezas de un equipo; la que tienes va al frente, más grande.
class _Piezas extends StatelessWidget {
  const _Piezas({
    super.key,
    required this.perfil,
    required this.equipo,
    required this.alComprar,
  });

  final PerfilJugador perfil;
  final Equipo equipo;
  final void Function(bool conChiles)? alComprar;

  @override
  Widget build(BuildContext context) {
    final actual = ReglasProgreso.piezaDe(perfil, equipo);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i <= CatalogoEquipo.ultima; i++) ...[
          if (i > 0) const SizedBox(width: 16),
          Expanded(
            flex: i == actual ? 21 : 20,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: i == actual ? 0 : 8),
              child: TarjetaPieza(
                perfil: perfil,
                equipo: equipo,
                pieza: i,
                alComprar: alComprar,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Una pieza: su dibujo, lo que hace y si ya se tiene, se puede comprar o
/// todavía no se abre.
class TarjetaPieza extends StatelessWidget {
  const TarjetaPieza({
    super.key,
    required this.perfil,
    required this.equipo,
    required this.pieza,
    required this.alComprar,
  });

  final PerfilJugador perfil;
  final Equipo equipo;
  final int pieza;
  final void Function(bool conChiles)? alComprar;

  @override
  Widget build(BuildContext context) {
    final datos = CatalogoEquipo.pieza(equipo, pieza);
    final actual = ReglasProgreso.piezaDe(perfil, equipo);
    final tiene = pieza == actual;
    final abierta = ReglasProgreso.piezaAbierta(perfil, equipo, pieza);
    final comprable = pieza == actual + 1 && abierta;
    return Papel(
      radio: 20,
      elegido: tiene,
      apagado: pieza > actual && !comprable,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      child: Column(
        children: [
          Expanded(
            child: Opacity(
              opacity: pieza > actual && !comprable ? .72 : 1,
              child: SvgPicture.string(dibujoPieza(equipo, pieza)),
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              datos.nombre,
              maxLines: 1,
              style: CocinaTexto.display(18)
                  .copyWith(color: CocinaColores.tintaTitulo),
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              datos.efecto,
              maxLines: 1,
              style: CocinaTexto.ui(
                tamano: 13,
                peso: FontWeight.w700,
                color: CocinaColores.tintaApoyo,
              ),
            ),
          ),
          const SizedBox(height: 7),
          if (tiene)
            const SelloEstado('La tienes', icono: Icono.palomita)
          else if (pieza < actual)
            const SelloEstado('Ya la superaste', color: Color(0xFF8A7A6C))
          else if (comprable)
            BotonesCompra(
              que: datos.nombre,
              monedas: datos.monedas,
              chiles: datos.chiles,
              alComprar: alComprar,
            )
          else if (abierta)
            const SelloEstado('Primero la anterior', color: Color(0xFF8A7A6C))
          else
            SelloCandado(nivel: datos.nivel, monedas: datos.monedas),
        ],
      ),
    );
  }
}

/// Las ayudas de un solo uso que se llevan a la partida.
class _Ayudas extends StatelessWidget {
  const _Ayudas({required this.perfil, required this.alComprar});

  final PerfilJugador perfil;
  final void Function(PowerUp p)? alComprar;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final (i, p) in PowerUp.values.indexed) ...[
        if (i > 0) const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: _TarjetaAyuda(
              ayuda: p,
              tienes: perfil.powerUps[p] ?? 0,
              alComprar: alComprar == null ? null : () => alComprar!(p),
            ),
          ),
        ),
      ],
    ],
  );
}

class _TarjetaAyuda extends StatelessWidget {
  const _TarjetaAyuda({
    required this.ayuda,
    required this.tienes,
    required this.alComprar,
  });

  final PowerUp ayuda;
  final int tienes;
  final VoidCallback? alComprar;

  @override
  Widget build(BuildContext context) => Papel(
    radio: 20,
    padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
    child: Column(
      children: [
        Expanded(
          child: FittedBox(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 78,
                  height: 78,
                  alignment: Alignment.center,
                  decoration: decoracionNoche(22),
                  child: IconoJuego(ayuda.icono, tam: 50),
                ),
                Positioned(
                  right: -12,
                  top: -7,
                  child: Globito(
                    'x$tienes',
                    tam: 26,
                    color: tienes > 0
                        ? CocinaColores.rojoJitomate
                        : const Color(0xFF8A7A6C),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            ayuda.nombre,
            style: CocinaTexto.display(18)
                .copyWith(color: CocinaColores.tintaTitulo),
          ),
        ),
        const SizedBox(height: 2),
        SizedBox(
          height: 34,
          child: Text(
            conMayuscula(ayuda.descripcion),
            maxLines: 2,
            textAlign: TextAlign.center,
            style: CocinaTexto.ui(
              tamano: 12.5,
              peso: FontWeight.w600,
              color: CocinaColores.tintaApoyo,
            ).copyWith(height: 1.25),
          ),
        ),
        const SizedBox(height: 6),
        BotonCaramelo(
          texto: formatoMonedas(ReglasProgreso.precioPowerUp),
          etiqueta:
              'Comprar ${ayuda.nombre} por ${ReglasProgreso.precioPowerUp} monedas. Tienes $tienes',
          icono: const IconoJuego(Icono.moneda, tam: 22),
          alto: 38,
          ancho: double.infinity,
          radio: 13,
          tamanoTexto: 17,
          alPresionar: alComprar,
        ),
      ],
    ),
  );
}

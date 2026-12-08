import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/svg_equipo.dart';
import '../../../shared/presentation/arte/svg_ingrediente.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/chile_de_oro.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/presentation/textos_partida.dart';
import '../application/perfil_providers.dart';
import '../domain/equipo.dart';
import '../domain/perfil_jugador.dart';
import '../domain/reglas_progreso.dart';

/// Equipo: plancha, freidora, aguas, toldo y letrero (cada uno con tres
/// piezas que se abren al subir de nivel y luego se compran) y los
/// power-ups de un solo uso.
class EquipoScreen extends ConsumerStatefulWidget {
  const EquipoScreen({super.key});

  @override
  ConsumerState<EquipoScreen> createState() => _EquipoScreenState();
}

class _EquipoScreenState extends ConsumerState<EquipoScreen> {
  /// `null` = la pestaña de power-ups.
  Equipo? _pestana = Equipo.plancha;

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilProvider).value;
    final compra = ref.watch(progresoControllerProvider);
    final control = ref.read(progresoControllerProvider.notifier);
    final pestana = _pestana;
    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Equipo',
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final e in Equipo.values)
                Pestana(
                  texto: e.nombre,
                  activa: pestana == e,
                  alTocar: () => setState(() => _pestana = e),
                ),
              Pestana(
                texto: 'Power-ups',
                activa: pestana == null,
                alTocar: () => setState(() => _pestana = null),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: perfil == null
                ? const Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: pestana == null
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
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
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (var i = 0; i <= CatalogoEquipo.ultima; i++)
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                    ),
                                    child: TarjetaPieza(
                                      perfil: perfil,
                                      equipo: pestana,
                                      pieza: i,
                                      alComprar: compra.isLoading
                                          ? null
                                          : (conChiles) => control.comprarPieza(
                                              pestana,
                                              conChiles: conChiles,
                                            ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                  ),
          ),
          if (perfil != null && pestana != null)
            ResumenEquipo(perfil: perfil, equipo: pestana),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class Pestana extends StatelessWidget {
  const Pestana({
    super.key,
    required this.texto,
    required this.activa,
    required this.alTocar,
  });

  final String texto;
  final bool activa;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Semantics(
        button: true,
        selected: activa,
        child: GestureDetector(
          onTap: alTocar,
          child: Container(
            height: 38,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: activa
                  ? CocinaColores.amarilloMostaza
                  : CocinaColores.cremaTortilla,
              borderRadius: BorderRadius.circular(19),
              border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
            ),
            child: Text(
              texto,
              style: CocinaTexto.ui(tamano: 14, peso: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }
}

/// Dibujo de cada pieza para su tarjeta (con algo cocinándose, para que se
/// vea en uso).
String _dibujo(Equipo e, int i) => _dibujos.putIfAbsent((e, i), () {
  final nivel = i + 1;
  return switch (e) {
    Equipo.plancha => svgPlancha(
      nivel,
      lugares: [
        cuerpoIngrediente(Ingrediente.carne, punto: .5),
        cuerpoIngrediente(Ingrediente.carne, punto: 1),
        null,
        cuerpoIngrediente(Ingrediente.carne, punto: .9),
      ],
      vapores: const {0, 1},
    ),
    Equipo.freidora => svgFreidora(
      nivel,
      canastillas: [papasEnCanastilla(1), arosEnCanastilla(1)],
    ),
    Equipo.aguas => svgAguas(nivel),
    Equipo.toldo => svgToldo(nivel),
    Equipo.letrero => svgLetrero(nivel),
  };
});

final _dibujos = <(Equipo, int), String>{};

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
    final anterior = pieza < actual;
    final abierta = ReglasProgreso.piezaAbierta(perfil, equipo, pieza);
    final comprable = pieza == actual + 1 && abierta;
    final Widget estado;
    if (comprable) {
      estado = Row(
        children: [
          Expanded(
            child: BotonPrecio(
              color: CocinaColores.verdeAguacate,
              etiqueta: 'Comprar con monedas',
              alTocar: alComprar == null ? null : () => alComprar!(false),
              child: TextoContorno(formatoMonedas(datos.monedas), tamano: 16),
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
                  TextoContorno('${datos.chiles}', tamano: 16),
                ],
              ),
            ),
          ),
        ],
      );
    } else {
      final (texto, fondo, tinta) = tiene
          ? ('La tienes', CocinaColores.verdeAguacate, Colors.white)
          : anterior
          ? (
              'Ya la superaste',
              const Color(0xFFE9DCC4),
              CocinaColores.tintaMole,
            )
          : abierta
          ? (
              'Compra antes la anterior',
              const Color(0xFFE9DCC4),
              CocinaColores.tintaMole,
            )
          : (
              'Se abre en nivel ${datos.nivel}',
              const Color(0xFFE9DCC4),
              CocinaColores.tintaMole,
            );
      estado = Container(
        height: 30,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: fondo,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: CocinaColores.tintaMole, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!tiene && !anterior && !abierta) ...[
              const Icon(
                Icons.lock_rounded,
                size: 15,
                color: CocinaColores.tintaMole,
              ),
              const SizedBox(width: 3),
            ],
            Flexible(
              child: Text(
                texto,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CocinaTexto.ui(
                  tamano: 12,
                  peso: FontWeight.w700,
                  color: tinta,
                ),
              ),
            ),
          ],
        ),
      );
    }
    final apagada = anterior || (!tiene && !comprable);
    return Opacity(
      opacity: apagada ? .75 : 1,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        decoration: BoxDecoration(
          color: tiene || comprable
              ? Colors.white
              : CocinaColores.cremaTortilla,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
          boxShadow: [
            const BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 3),
            if (tiene)
              const BoxShadow(
                color: CocinaColores.verdeAguacate,
                spreadRadius: 7,
              ),
            if (comprable)
              const BoxShadow(
                color: CocinaColores.amarilloMostaza,
                spreadRadius: 7,
              ),
          ],
        ),
        child: Column(
          children: [
            Expanded(child: SvgPicture.string(_dibujo(equipo, pieza))),
            const SizedBox(height: 4),
            Text(
              datos.nombre,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CocinaTexto.display(16),
            ),
            Text(
              datos.efecto,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CocinaTexto.ui(
                tamano: 12,
                peso: FontWeight.w700,
                color: const Color(0xFF6B4A36),
              ),
            ),
            const SizedBox(height: 6),
            estado,
          ],
        ),
      ),
    );
  }
}

class BotonPrecio extends StatelessWidget {
  const BotonPrecio({
    super.key,
    required this.color,
    required this.etiqueta,
    required this.alTocar,
    required this.child,
  });

  final Color color;
  final String etiqueta;
  final VoidCallback? alTocar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: etiqueta,
      child: GestureDetector(
        onTap: alTocar,
        child: Container(
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: alTocar == null ? CocinaColores.deshabilitado : color,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
            boxShadow: const [
              BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 3)),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Lo que se tiene de este equipo y la regla: subir de nivel abre la
/// siguiente pieza; la mejora llega cuando se compra.
class ResumenEquipo extends StatelessWidget {
  const ResumenEquipo({super.key, required this.perfil, required this.equipo});

  final PerfilJugador perfil;
  final Equipo equipo;

  @override
  Widget build(BuildContext context) {
    final actual = CatalogoEquipo.pieza(
      equipo,
      ReglasProgreso.piezaDe(perfil, equipo),
    );
    return Container(
      margin: const EdgeInsets.fromLTRB(47, 12, 47, 0),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: CocinaColores.cremaTortilla,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: CocinaColores.moradoJamaica,
              shape: BoxShape.circle,
              border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
            ),
            child: TextoContorno(
              '${ReglasProgreso.nivelJugador(perfil)}',
              tamano: 15,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${equipo.nombre}: ${actual.nombre} · ${actual.efecto.toLowerCase()}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CocinaTexto.display(15),
                ),
                Text(
                  'Subir de nivel abre la siguiente pieza; la mejora llega cuando la compras.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CocinaTexto.ui(
                    tamano: 12,
                    peso: FontWeight.w600,
                    color: const Color(0xFF6B4A36),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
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

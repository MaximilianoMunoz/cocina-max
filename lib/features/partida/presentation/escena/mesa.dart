import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../shared/presentation/arte/cocina/perspectiva.dart';
import '../../../../shared/presentation/arte/cocina/svg_barra.dart';
import '../../../../shared/presentation/arte/cocina/svg_plancha.dart';
import '../../../../shared/presentation/arte/cocina/svg_trastes.dart';
import '../../../../shared/presentation/arte/svg_cocina.dart';
import '../../../../shared/presentation/arte/arte_comida.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import 'animaciones.dart';
import 'estaciones.dart';
import 'fiesta.dart';
import 'geometria.dart';
import 'mostrador.dart';
import 'zona_calle.dart' show CambioAFiesta, Quieto;

/// La mesa de la cocina con todo encima, en las unidades del diseño (quien
/// la usa la agranda a la pantalla). Lo que no se mueve (la mesa, el equipo
/// vacío y las charolas) son dos dibujos que se pintan una sola vez; encima
/// va lo que se cocina y lo que se toca.
class MesaCocina extends StatelessWidget {
  const MesaCocina({
    super.key,
    required this.d,
    required this.estado,
    required this.tocar,
    required this.picos,
    this.estilo = 'talavera',
    this.adornos = const {},
    this.planchaLlegando = const {},
    this.escurridorLlegando = const {},
    this.charolaLlegando = const {},
    this.capasLlegando = const {},
  });

  final DistribucionCocina d;
  final EstadoPartida estado;
  final void Function(AccionCocina accion) tocar;

  /// Picos ya prendidos de la piñata (sin los que van volando).
  final int picos;
  final String estilo;
  final Map<String, String> adornos;

  /// Lo que todavía va en el aire no se dibuja en su destino.
  final Set<int> planchaLlegando;
  final Set<int> escurridorLlegando;
  final Set<int> charolaLlegando;
  final Map<int, int> capasLlegando;

  @override
  Widget build(BuildContext context) {
    final k = estado.cocina;
    final nivel = estado.nivel;
    final piezas = estado.modificadores;
    final m = d.mesa;
    return SizedBox(
      width: d.ancho,
      height: altoZona,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: _MesaPuesta(
              d: d,
              piezas: piezas,
              abiertos: k.plancha.length,
              estilo: estilo,
              fiesta: estado.enFiesta,
            ),
          ),
          // Adorno del techo: cuelga a lo largo de la ventanilla.
          if (adornos['techo'] case final techo?)
            for (var x = 60.0; x < d.ancho - 60; x += 110)
              Positioned(
                left: x,
                top: 10,
                child: IgnorePointer(
                  child: SvgPicture.string(
                    svgAdorno(techo),
                    width: 34,
                    height: 34,
                  ),
                ),
              ),
          // Lo que adorna los huecos de la mesa.
          for (final (i, hueco) in d.decoracion.indexed)
            if (hueco.alto >= 30)
              Positioned(
                left: hueco.c.x - hueco.alto * .45,
                top: hueco.c.y - hueco.alto,
                child: _Adorno(
                  id: adornos[i == 0 ? 'pared' : 'barra'],
                  alto: hueco.alto,
                ),
              ),
          // Plancha.
          if (k.plancha.any((c) => c != null))
            _enLaBrasa(piezas.piezaPlancha <= 1, m),
          for (var i = 0; i < ReglasCocina.lugaresParrilla; i++)
            _lugarPlancha(i, k),
          if (d.tiene(ColumnaCocina.freidora))
            _freidora(k, nivel.freidora, piezas.piezaFreidora),
          if (d.tiene(ColumnaCocina.trompo))
            Positioned(
              left: d.trompo.x - 41,
              top: d.trompo.y - 111,
              width: 82,
              height: 115,
              child: Trompo(
                dorado: ReglasCocina.trompoListo(k),
                alTocar: () => tocar(
                  const AccionCocina.ingrediente(Ingrediente.carnePastor),
                ),
              ),
            ),
          for (var i = 0; i < k.platos.length; i++) _plato(i, k),
          for (var i = 0; i < nivel.bebidas.length; i++)
            _vaso(i, k, nivel.bebidas),
          // Repisa de enfrente.
          if (d.tiene(ColumnaCocina.freidora))
            for (var i = 0; i < ReglasCocina.lugaresEscurridor; i++)
              _espera(
                d.escurridor,
                i,
                ReglasCocina.lugaresEscurridor,
                escurridorLlegando.contains(i)
                    ? null
                    : k.escurridor.elementAtOrNull(i),
                () => tocar(AccionCocina.escurridor(i)),
              ),
          _crudo(nivel.menu.enPlancha),
          for (final (i, ingrediente) in d.ingredientesTrastes.indexed)
            _traste(i, ingrediente),
          if (nivel.bebidas.isNotEmpty)
            for (var i = 0; i < ReglasCocina.lugaresCharola; i++)
              _espera(
                d.charola,
                i,
                ReglasCocina.lugaresCharola,
                charolaLlegando.contains(i)
                    ? null
                    : k.charola.elementAtOrNull(i),
                () => tocar(AccionCocina.charola(i)),
              ),
          Positioned(
            left: d.bote.x + cajaBote.x,
            top: d.bote.y + cajaBote.y,
            width: cajaBote.ancho,
            height: cajaBote.alto,
            child: Basura(
              hayPlato:
                  k.platoSeleccionado != null &&
                  !k.platos[k.platoSeleccionado!].vacio,
              alTocar: () => tocar(const AccionCocina.basura()),
            ),
          ),
          Positioned.fromRect(
            rect: d.pinata,
            child: Pinata(
              picos: picos,
              combo: estado.combo,
              fiesta: estado.enFiesta,
              e: 1,
              alTocar: () => tocar(const AccionCocina.pinata()),
            ),
          ),
        ],
      ),
    );
  }

  /// La brasa que respira debajo de lo que se dora.
  Widget _enLaBrasa(bool comal, Perspectiva m) {
    final t = d.tramo(ColumnaCocina.plancha);
    if (comal) {
      final o = ovaloComal(m, t.u0, t.u1);
      return Positioned(
        left: o.c.x - o.rx,
        top: o.c.y - o.ry + 8,
        width: o.rx * 2,
        height: o.ry * 2,
        child: EnMovimiento(
          dura: const Duration(milliseconds: 1600),
          pintor: (t) => PintorBrasas(t, comal: true),
        ),
      );
    }
    final a = m.p(t.u0 + 12, .9, 13);
    final z = m.p(t.u1 - 12, .14, 13);
    final izq = m.p(t.u0 + 12, .14, 13).x;
    final x0 = a.x > izq ? a.x : izq;
    final der = m.p(t.u1 - 12, .9, 13).x;
    final x1 = z.x < der ? z.x : der;
    return Positioned(
      left: x0,
      top: a.y,
      width: x1 - x0,
      height: z.y - a.y,
      child: EnMovimiento(
        dura: const Duration(milliseconds: 2400),
        pintor: (t) => PintorBrasas(t, comal: false),
      ),
    );
  }

  Widget _lugarPlancha(int i, Cocina k) {
    final c = d.lugaresPlancha[i];
    final t = d.tramo(ColumnaCocina.plancha);
    final atras = i < 2;
    final w = (t.u1 - t.u0) * .46;
    const alto = 60.0;
    return Positioned(
      left: c.x - w / 2,
      top: c.y - alto / 2,
      width: w,
      height: alto,
      child: LugarPlancha(
        lugar: i,
        tam: atras ? 65 : 70,
        coccion: i < k.plancha.length && !planchaLlegando.contains(i)
            ? k.plancha[i]
            : null,
        cerrado: i >= k.plancha.length,
        alTocar: () => tocar(AccionCocina.plancha(i)),
      ),
    );
  }

  Widget _freidora(Cocina k, List<Ingrediente> fritos, int pieza) {
    final t = d.tramo(ColumnaCocina.freidora);
    final tina = d.tina(pieza);
    final u = (t.u0 + t.u1) / 2;
    final w = (t.u1 - t.u0) * .94;
    const alto = 124.0;
    return Positioned(
      left: tina.c.x - w / 2,
      top: tina.c.y - alto / 2,
      width: w,
      height: alto,
      child: Freidora(
        coccion: k.freidora.firstOrNull,
        ingrediente: fritos.first,
        dibujo: (cosa, punto) => d.svgCanastilla(pieza, cosa, punto),
        tina: Size(tina.ancho, tina.alto),
        inclina: d.mesa.p(u, .9).x - d.mesa.p(u, .17).x,
        enCazo: pieza <= 1,
        alTocar: () => tocar(const AccionCocina.freidora(0)),
      ),
    );
  }

  Widget _plato(int i, Cocina k) {
    final c = d.lugaresPlatos[i];
    final t = d.tramo(ColumnaCocina.platos);
    final w = (t.u1 - t.u0) / 2 * d.mesa.escala(i < 2 ? .6 : .15);
    final arriba = i < 2 ? 54.0 : 46.0;
    return Positioned(
      left: c.x - w * .53,
      top: c.y - arriba,
      width: w,
      height: arriba + 18,
      child: PlatoDeArmado(
        key: ValueKey('plato$i'),
        indice: i,
        plato: sinLoQueVuela(k.platos[i], capasLlegando[i] ?? 0),
        listo: ReglasCocina.clienteParaPlato(estado, i) != null,
        seleccionado: k.platoSeleccionado == i,
        centro: Offset(w * .53, arriba),
        menu: estado.nivel.menu,
        alTocar: () => tocar(AccionCocina.plato(i)),
      ),
    );
  }

  Widget _vaso(int i, Cocina k, List<Ingrediente> bebidas) {
    final t = d.tramo(ColumnaCocina.aguas);
    final c = d.vaso(i);
    final llave = d.llave(i);
    final w = (t.u1 - t.u0) / bebidas.length * .96;
    final x = (c.x + llave.x) / 2 - w / 2;
    const y = 10.0;
    return Positioned(
      left: x,
      top: y,
      width: w,
      height: 136,
      child: VasoDeAgua(
        bebida: bebidas[i],
        vaso: k.bebidas.elementAtOrNull(i),
        centro: Offset(c.x - x, c.y - y),
        llave: Offset(llave.x - x, llave.y - y),
        alTocar: () => tocar(AccionCocina.bebida(i)),
      ),
    );
  }

  Widget _espera(
    Tramo t,
    int i,
    int n,
    Ingrediente? cosa,
    VoidCallback alTocar,
  ) {
    final c = d.lugarRepisa(t, i, n);
    final w = (t.u1 - t.u0) / n;
    return Positioned(
      left: c.x - w / 2,
      top: c.y - 38,
      width: w,
      height: 72,
      child: LugarDeEspera(cosa: cosa, tam: 58, alTocar: alTocar),
    );
  }

  Widget _crudo(Ingrediente i) {
    final c = svgCrudoMesa(d.mesa, d.crudo.u0, d.crudo.u1, i);
    return Positioned(
      left: c.x,
      top: c.y,
      width: c.ancho,
      height: c.alto,
      child: Crudo(
        svg: c.svg,
        ingrediente: i,
        alTocar: () => tocar(AccionCocina.ingrediente(i)),
      ),
    );
  }

  Widget _traste(int i, Ingrediente ingrediente) {
    final c = d.traste(i);
    final e = d.escalaTraste;
    return Positioned(
      left: c.x + cajaTraste.x * e,
      top: c.y + cajaTraste.y * e + 3,
      width: cajaTraste.ancho * e,
      height: cajaTraste.alto * e,
      child: Traste(
        ingrediente: ingrediente,
        alTocar: () => tocar(AccionCocina.ingrediente(ingrediente)),
      ),
    );
  }
}

/// La mesa y el equipo vacío, pintados una sola vez. En la Hora de fiesta la
/// mesa cambia de color sin que se mueva nada.
class _MesaPuesta extends StatelessWidget {
  const _MesaPuesta({
    required this.d,
    required this.piezas,
    required this.abiertos,
    required this.estilo,
    required this.fiesta,
  });

  final DistribucionCocina d;
  final Modificadores piezas;
  final int abiertos;
  final String estilo;
  final bool fiesta;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      CambioAFiesta(
        fiesta: fiesta,
        normal: Quieto(barraDe(estilo, d.ancho)),
        deFiesta: Quieto(barraDe('fiesta', d.ancho)),
      ),
      Quieto(equipoDe(d, piezas, abiertos: abiertos)),
    ],
  );
}

final _barras = <(String, double), String>{};
final _equipos = <String, String>{};

/// La mesa de un estilo, a lo ancho de la pantalla (se arma una vez).
String barraDe(String estilo, double ancho) =>
    _barras.putIfAbsent((estilo, ancho), () => svgBarra(estilo, ancho: ancho));

/// El equipo vacío de un nivel con esas piezas (se arma una vez).
String equipoDe(
  DistribucionCocina d,
  Modificadores piezas, {
  required int abiertos,
}) => _equipos.putIfAbsent(
  '${d.nivel.id}|${d.ancho}|${d.tiene(ColumnaCocina.tutorial)}|${piezas.piezaPlancha}|${piezas.piezaFreidora}|${piezas.piezaAguas}|$abiertos',
  () => d.svgEquipoPuesto(piezas, abiertos: abiertos),
);

/// Los dibujos de la mesa que dependen de la pantalla y de las piezas, para
/// leerlos antes de empezar.
Iterable<String> dibujosDeLaMesa(
  DistribucionCocina d,
  Modificadores piezas, {
  required String estilo,
}) => [
  barraDe('fiesta', d.ancho),
  svgCrudoMesa(d.mesa, d.crudo.u0, d.crudo.u1, d.nivel.menu.enPlancha).svg,
  for (final i in d.ingredientesTrastes) svgTraste(i),
  svgBoteMesa,
  for (final roja in const [true, false]) svgTapaBoteMesa(roja: roja),
  if (d.tiene(ColumnaCocina.freidora)) ...[
    d.svgCanastilla(piezas.piezaFreidora, null, 0),
    for (var k = 0; k <= 2 * pasosDeCoccion; k++)
      d.svgCanastilla(
        piezas.piezaFreidora,
        d.nivel.freidora.first,
        k / pasosDeCoccion,
      ),
  ],
];

/// Lo que adorna los lados de la mesa: el adorno del jugador o, si no puso,
/// una maceta.
class _Adorno extends StatelessWidget {
  const _Adorno({required this.id, required this.alto});

  final String? id;
  final double alto;

  @override
  Widget build(BuildContext context) {
    final adorno = id;
    if (adorno == null) return Maceta(alto: alto);
    return IgnorePointer(
      child: SvgPicture.string(
        svgAdorno(adorno),
        width: alto * .9,
        height: alto * .9,
      ),
    );
  }
}

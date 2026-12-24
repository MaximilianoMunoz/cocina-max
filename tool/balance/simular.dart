// ignore_for_file: avoid_print
/// Juega cientos de partidas con jugadores automáticos para ver cuánto se
/// gana en cada nivel contra sus metas, con y sin la piñata:
///
///     dart run tool/balance/simular.dart [partidas] [inicio|medio|lujo] [sin]
///
/// (`sin`: nadie rompe la piñata ni gana por sacarla en su punto.) Cada
/// celda: lo que ganan los de abajo, en medio y arriba, el porcentaje que
/// llega a 1/2/3 estrellas, fiestas por partida, qué parte del dinero salió
/// de ellas, clientes atendidos y, en los niveles por clientes, cuántos
/// segundos dura.
///
/// Cada jugador toca una vez cada tantos segundos y a veces se distrae; no
/// es una persona, pero sirve para comparar un ajuste contra otro.
library;

import 'dart:math';

import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/nivel.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/pedido.dart';
import 'package:cocina_max/features/partida/domain/reglas_cocina.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';

const jugadores = {
  'principiante': 1.7,
  'tranquilo': 1.1,
  'normal': .75,
  'rápido': .5,
};

const equipos = {
  'inicio': Modificadores(),
  'medio': Modificadores(
    velocidadPlancha: 1.25,
    velocidadFreidora: 1.25,
    velocidadBebidas: 1.25,
    paciencia: 1.15,
    propina: 1.2,
  ),
  'lujo': Modificadores(
    lugaresPlancha: 4,
    velocidadPlancha: 1.5,
    velocidadFreidora: 1.5,
    velocidadBebidas: 1.5,
    paciencia: 1.3,
    propina: 1.4,
  ),
};

/// Qué tocaría alguien que sabe jugar; `null` si no hay nada que hacer.
AccionCocina? decidir(EstadoPartida e, {required bool conPinata}) {
  final k = e.cocina;
  final fila = [...e.clientes]..sort((a, b) => a.id.compareTo(b.id));
  if (conPinata &&
      e.picos >= ReglasPartida.picosPinata &&
      !e.enFiesta &&
      fila.length >= 2) {
    return const AccionCocina.pinata();
  }
  // Lo dorado, antes de que se queme.
  for (var i = 0; i < k.plancha.length; i++) {
    final c = k.plancha[i];
    if (c == null) continue;
    final s = ReglasCocina.estado(c);
    if (s == EstadoCoccion.quemado) return AccionCocina.plancha(i);
    if ((s == EstadoCoccion.listo || s == EstadoCoccion.quemandose) &&
        ReglasCocina.platoPara(e, c.ingrediente) != null) {
      return AccionCocina.plancha(i);
    }
  }
  for (var i = 0; i < k.platos.length; i++) {
    if (ReglasCocina.clienteParaPlato(e, i) != null) {
      return AccionCocina.plato(i);
    }
  }
  for (var i = 0; i < k.escurridor.length; i++) {
    if (ReglasCocina.clienteParaExtra(e, k.escurridor[i]) != null) {
      return AccionCocina.escurridor(i);
    }
  }
  for (var i = 0; i < k.charola.length; i++) {
    if (ReglasCocina.clienteParaExtra(e, k.charola[i]) != null) {
      return AccionCocina.charola(i);
    }
  }
  // Lo que le falta a cada quien, en orden de llegada.
  final base = e.nivel.menu.enPlancha;
  final libres = [...k.platos];
  var baseFalta = 0;
  AccionCocina? encima;
  for (final c in fila) {
    if (c.hamburguesaServida) continue;
    final sirven = [
      for (final p in libres)
        if (c.pedido.admite(p.relleno)) p,
    ]..sort((a, b) => b.relleno.length.compareTo(a.relleno.length));
    final plato = sirven.isEmpty ? const Plato() : sirven.first;
    if (sirven.isNotEmpty) libres.remove(plato);
    for (final f in Pedido.faltan(c.pedido.relleno, plato.relleno)) {
      if (f == base) {
        baseFalta++;
      } else if (f != Ingrediente.carnePastor ||
          ReglasCocina.trompoListo(k) >= 1) {
        encima ??= AccionCocina.ingrediente(f);
      }
    }
  }
  final enPlancha = k.plancha.whereType<Coccion>().length;
  final hayLugar = k.plancha.contains(null);
  if (hayLugar && enPlancha < baseFalta) return AccionCocina.ingrediente(base);
  if (encima != null) return encima;
  for (var i = 0; i < k.freidora.length; i++) {
    if (k.freidora[i] == null &&
        k.escurridor.length < ReglasCocina.lugaresEscurridor) {
      return AccionCocina.freidora(i);
    }
  }
  // Adelanta una para el que sigue.
  if (hayLugar && enPlancha < baseFalta + 1 && libres.any((p) => p.vacio)) {
    return AccionCocina.ingrediente(base);
  }
  // Un plato que ya no es de nadie y estorba.
  final sobra = k.platos.indexWhere(
    (p) => !p.vacio && !fila.any((c) => c.pedido.admite(p.relleno)),
  );
  if (sobra >= 0 && k.platos.every((p) => !p.vacio)) {
    return k.platoSeleccionado == sobra
        ? const AccionCocina.basura()
        : AccionCocina.plato(sobra);
  }
  return null;
}

typedef Fin = ({EstadoPartida e, int fiestas, int enFiesta, double segundos});

Fin jugar(
  Nivel nivel,
  int semilla,
  double ritmo, {
  required bool conPinata,
  required Modificadores m,
}) {
  final azar = Random(semilla * 31 + 7);
  var e = ReglasPartida.inicial(
    nivel,
    semilla: semilla,
    modificadores: m,
    conCuentaRegresiva: false,
  );
  var espera = 1.0;
  var fiestas = 0;
  var enFiesta = 0;
  var segundos = 0.0;
  const dt = 1 / 20;
  while (!e.terminada) {
    segundos += dt;
    final antes = e.monedas;
    final fiesta = e.enFiesta;
    espera -= dt;
    if (espera <= 0) {
      final accion = decidir(e, conPinata: conPinata);
      if (accion != null) {
        if (accion is AccionPinata) fiestas++;
        e = ReglasCocina.tocar(e, accion);
        espera = ritmo * (.7 + azar.nextDouble() * .6);
        // De vez en cuando se distrae buscando qué sigue.
        if (azar.nextInt(8) == 0) espera += ritmo;
      }
    }
    e = ReglasPartida.avanzar(e, dt);
    if (fiesta) enFiesta += e.monedas - antes;
  }
  return (e: e, fiestas: fiestas, enFiesta: enFiesta, segundos: segundos);
}

/// Lo que ganan [n] partidas: la cuarta parte de abajo, la de en medio y la
/// de arriba, qué porcentaje llega a 1, 2 y 3 estrellas y cuánto de eso
/// salió de las fiestas.
String caso(
  Nivel nivel,
  double ritmo,
  Modificadores m,
  int n, {
  required bool conPinata,
}) {
  final partidas = [
    for (var s = 1; s <= n; s++)
      jugar(nivel, s, ritmo, conPinata: conPinata, m: m),
  ];
  // Antes de la piñata tampoco había premio por sacarla en su punto.
  int gano(Fin f) =>
      f.e.monedas -
      (conPinata ? 0 : f.e.enSuPunto * ReglasPartida.propinaEnSuPunto);
  double media(num Function(Fin f) valor) =>
      partidas.fold(0.0, (suma, f) => suma + valor(f)) / n;
  String estrellas(int k) {
    final si = media(
      (f) =>
          f.e.strikes < ReglasPartida.maxStrikes &&
              ReglasPartida.estrellasPara(gano(f), nivel.metas) >= k
          ? 100
          : 0,
    );
    return si.round().toString().padLeft(3);
  }

  final orden = partidas.map(gano).toList()..sort();
  final dinero = [
    for (final f in const [.25, .5, .75])
      orden[(n * f).floor()].toString().padLeft(4),
  ].join(' ');
  final fiesta = 100 * media((f) => f.enFiesta) / max(1, media(gano));
  return '$dinero ${estrellas(1)}/${estrellas(2)}/${estrellas(3)}'
      ' f${media((f) => f.fiestas).toStringAsFixed(1)}'
      ' ${fiesta.round()}%'
      ' c${media((f) => f.e.clientesAtendidos).toStringAsFixed(0)}'
      '${nivel.porClientes ? ' ${media((f) => f.segundos).round()}s' : ''}';
}

void main(List<String> args) {
  final n = args.isEmpty ? 30 : int.parse(args.first);
  final m = equipos[args.length > 1 ? args[1] : 'inicio']!;
  final conPinata = !args.contains('sin');
  print('nivel | metas | ${jugadores.keys.join(' | ')}');
  for (final nivel in CatalogoNiveles.todos) {
    final celdas = [
      for (final ritmo in jugadores.values)
        caso(nivel, ritmo, m, n, conPinata: conPinata),
    ];
    print('${nivel.id} | ${nivel.metas.join('/')} | ${celdas.join(' | ')}');
  }
}

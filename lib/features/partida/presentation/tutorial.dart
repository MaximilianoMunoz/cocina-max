import '../domain/cocina.dart';
import '../domain/estado_partida.dart';
import '../domain/ingrediente.dart';
import '../domain/pedido.dart';
import '../domain/reglas_cocina.dart';
import '../domain/reglas_partida.dart';
import 'textos_partida.dart';

/// Lo que dice el tutorial y a qué apunta la mano (`null` = a nada).
typedef PasoTutorial = ({String texto, AccionCocina? senalar});

/// El primer nivel enseña a jugar: según cómo va la cocina, dice qué tocar
/// y la mano lo señala. Va de lo más urgente a lo que sigue. Siempre dice
/// algo: si la tarjeta se quitara, la cocina se movería de lugar a media
/// partida.
PasoTutorial pasoTutorial(EstadoPartida e) {
  if (e.enCuentaRegresiva) {
    return (texto: 'Aquí te voy diciendo qué tocar.', senalar: null);
  }
  if (e.clientes.isEmpty) {
    return (texto: 'Ahí viene otro cliente. ¡Prepárate!', senalar: null);
  }
  final k = e.cocina;
  EstadoCoccion? estadoEn(int i) =>
      k.plancha[i] == null ? null : ReglasCocina.estado(k.plancha[i]!);

  for (var i = 0; i < k.plancha.length; i++) {
    if (estadoEn(i) == EstadoCoccion.quemado) {
      return (
        texto: 'Se quemó: tócala para tirarla.',
        senalar: AccionCocina.plancha(i),
      );
    }
  }
  for (var i = 0; i < k.platos.length; i++) {
    if (ReglasCocina.clienteParaPlato(e, i) != null) {
      return (
        texto: '¡Ya quedó! Toca el plato para entregarlo.',
        senalar: AccionCocina.plato(i),
      );
    }
  }
  if (ReglasCocina.platoPara(e, Ingrediente.carne) != null) {
    for (var i = 0; i < k.plancha.length; i++) {
      final s = estadoEn(i);
      if (s == EstadoCoccion.listo || s == EstadoCoccion.quemandose) {
        return (
          texto: ReglasCocina.enSuPunto(k.plancha[i]!)
              ? '¡Está en su punto! Tócala ya y te dan más propina.'
              : '¡Ya está dorada! Tócala para pasarla al plato.',
          senalar: AccionCocina.plancha(i),
        );
      }
    }
  }
  if (e.picos >= ReglasPartida.picosPinata && !e.enFiesta) {
    return (
      texto: '¡La piñata está llena! Pégale y todo sale al instante.',
      senalar: const AccionCocina.pinata(),
    );
  }

  const vasBien = (texto: '¡Vas muy bien! Sigue así.', senalar: null);
  // Lo que le falta a la hamburguesa del que llegó primero (el mismo orden
  // que sigue `ReglasCocina.platoPara`).
  final cliente =
      (e.clientes.where((c) => !c.hamburguesaServida).toList()
            ..sort((a, b) => a.id.compareTo(b.id)))
          .firstOrNull;
  if (cliente == null) return vasBien;
  final pedido = cliente.pedido;
  var tiene = const <Ingrediente>[];
  for (final p in k.platos) {
    if (pedido.admite(p.relleno) && p.relleno.length > tiene.length) {
      tiene = p.relleno;
    }
  }
  final faltan = Pedido.faltan(pedido.relleno, tiene);
  final faltaCarne = faltan.contains(Ingrediente.carne);
  final enLaPlancha = k.plancha.whereType<Coccion>().length;
  if (faltaCarne && enLaPlancha == 0) {
    return (
      texto: 'Toca la carne cruda para ponerla en la plancha.',
      senalar: const AccionCocina.ingrediente(Ingrediente.carne),
    );
  }
  final verdura = faltan.where((i) => i != Ingrediente.carne).firstOrNull;
  if (verdura != null) {
    return (
      texto:
          'Ponle ${verdura.nombre.toLowerCase()} como lo pidió: toca su '
          'tazón.',
      senalar: AccionCocina.ingrediente(verdura),
    );
  }
  if (faltaCarne) {
    return (
      texto: 'La carne se está dorando: tócala en cuanto el aro sea dorado.',
      senalar: null,
    );
  }
  return vasBien;
}

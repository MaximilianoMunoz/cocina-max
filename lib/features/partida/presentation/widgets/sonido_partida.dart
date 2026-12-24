import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/application/sonido_providers.dart';
import '../../../../shared/sonido/sonidos.dart';
import '../../../jugador/application/perfil_providers.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/resultado_partida.dart';

/// Todo lo que suena en una partida, según cómo cambia el estado de un
/// frame al otro: cada aviso nuevo (entregar, cobrar, se fue, se quemó…),
/// la cuenta regresiva, el rush (la música se acelera), el final, la pausa
/// y el chisporroteo mientras hay algo en la lumbre. También vibra al
/// cobrar, al sacar algo en su punto, al romper la piñata y cuando se va un
/// cliente enojado. La Hora de fiesta trae su propia música.
class SonidoDePartida extends ConsumerStatefulWidget {
  const SonidoDePartida({super.key, required this.estado, required this.child});

  final EstadoPartida estado;
  final Widget child;

  @override
  ConsumerState<SonidoDePartida> createState() => _SonidoDePartidaState();
}

class _SonidoDePartidaState extends ConsumerState<SonidoDePartida> {
  final _oidos = <int>{};
  bool _lumbre = false;

  /// Se guarda al iniciar: en `dispose` ya no se puede usar `ref`.
  late final Sonidos _s;

  @override
  void initState() {
    super.initState();
    _s = ref.read(sonidosProvider);
    _oidos.addAll(widget.estado.eventos.map((e) => e.id));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _s
        ..velocidadMusica(1)
        ..musica(Musica.partida);
      if (widget.estado.enCuentaRegresiva) _s.tocar(Sonido.cuenta);
    });
  }

  @override
  void dispose() {
    _s
      ..lumbre(encendida: false)
      ..velocidadMusica(1);
    super.dispose();
  }

  static Sonido? _deEvento(EventoPartida e) => switch (e.tipo) {
    TipoEvento.movimiento => switch (e.hacia) {
      EnPlancha() => Sonido.carne,
      EnCliente() => Sonido.entrega,
      EnBasura() when e.pila.isNotEmpty => Sonido.basura,
      EnBasura() => null,
      _ => Sonido.poner,
    },
    TipoEvento.cobro => Sonido.monedas,
    TipoEvento.propina => Sonido.propina,
    TipoEvento.combo => Sonido.deCombo(e.valor),
    TipoEvento.enSuPunto => Sonido.enSuPunto,
    TipoEvento.picos => Sonido.pico,
    TipoEvento.pinataLlena => Sonido.pinataLlena,
    TipoEvento.fiesta => Sonido.pinataRota,
    TipoEvento.seFue => Sonido.enojado,
    TipoEvento.quemado => Sonido.quemado,
    TipoEvento.basura => null,
    TipoEvento.powerUp => Sonido.powerup,
    TipoEvento.estrella => Sonido.estrella,
    TipoEvento.sinPlato ||
    TipoEvento.planchaLlena ||
    TipoEvento.escurridorLleno ||
    TipoEvento.charolaLlena ||
    TipoEvento.nadieLoPidio ||
    TipoEvento.eligePlato ||
    TipoEvento.leFalta ||
    TipoEvento.trompoCrudo => Sonido.error,
  };

  static bool _algoEnLaLumbre(EstadoPartida e) =>
      e.cocina.plancha.any((c) => c != null) ||
      e.cocina.freidora.any((c) => c != null);

  @override
  void didUpdateWidget(SonidoDePartida old) {
    super.didUpdateWidget(old);
    final a = old.estado;
    final b = widget.estado;
    final s = _s;
    final vibrar = ref.read(vibracionActivaProvider);

    for (final ev in b.eventos) {
      if (!_oidos.add(ev.id)) continue;
      final sonido = _deEvento(ev);
      if (sonido != null) s.tocar(sonido);
      if (!vibrar) continue;
      switch (ev.tipo) {
        case TipoEvento.cobro || TipoEvento.enSuPunto:
          HapticFeedback.mediumImpact();
        case TipoEvento.seFue || TipoEvento.fiesta:
          HapticFeedback.heavyImpact();
        default:
          break;
      }
    }
    final vigentes = {for (final ev in b.eventos) ev.id};
    _oidos.retainWhere(vigentes.contains);

    if (a.enCuentaRegresiva && b.enCuentaRegresiva) {
      if (b.segundosCuenta.ceil() != a.segundosCuenta.ceil()) {
        s.tocar(Sonido.cuenta);
      }
    } else if (a.enCuentaRegresiva && !b.terminada) {
      s.tocar(Sonido.arranque);
    }
    if (a.enFiesta != b.enFiesta && !b.terminada) {
      s
        ..musica(b.enFiesta ? Musica.fiesta : Musica.partida)
        ..velocidadMusica(b.enRush && !b.enFiesta ? 1.12 : 1);
    }
    if (!a.enRush && b.enRush) {
      s
        ..tocar(Sonido.rush)
        ..velocidadMusica(b.enFiesta ? 1 : 1.12);
    }
    if (!a.terminada && b.terminada) {
      s
        ..musica(null)
        ..tocar(
          b.resultado is PartidaGanada ? Sonido.victoria : Sonido.derrota,
        );
    }
    if (a.pausada != b.pausada) s.pausar(pausado: b.pausada);
    final lumbre = !b.terminada && !b.pausada && _algoEnLaLumbre(b);
    if (lumbre != _lumbre) {
      _lumbre = lumbre;
      s.lumbre(encendida: lumbre);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Una partida que se juega sola en el teléfono o el simulador, para ver la
/// escena en movimiento y medir si se traba:
///
///     flutter run -t tool/balance/partida_sola.dart
///
/// Otro nivel: `--dart-define=NIVEL=centro-3`.
///
/// Cada pocos segundos, y aparte en la fiesta, escribe cuánto tardan los
/// cuadros (en milisegundos).
/// Para medir de verdad hay que correrla con `--profile` en un teléfono; en
/// debug todo tarda varias veces más.
library;

import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/reglas_cocina.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/presentation/escena/escena_partida.dart';
import 'package:cocina_max/features/partida/presentation/escena/geometria.dart';
import 'package:cocina_max/features/partida/presentation/widgets/hud_partida.dart';
import 'package:cocina_max/shared/presentation/arte/precarga.dart';
import 'package:cocina_max/shared/presentation/widgets/tamano_minimo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'simular.dart' show decidir, equipos;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  svg.cache.maximumSize = dibujosGuardados;
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) => TamanoMinimo(child: child!),
      home: const Scaffold(body: PartidaSola()),
    ),
  );
}

class PartidaSola extends StatefulWidget {
  const PartidaSola({super.key});

  @override
  State<PartidaSola> createState() => _PartidaSolaState();
}

class _PartidaSolaState extends State<PartidaSola>
    with SingleTickerProviderStateMixin {
  static const _ritmo = .5;

  late final Ticker _ticker = createTicker(_alTick);
  Duration _antes = Duration.zero;
  double _espera = 1;
  double _sinReporte = 0;
  final _tiempos = <FrameTiming>[];
  int _semilla = 1;
  late EstadoPartida _estado = _nueva();

  EstadoPartida _nueva() => ReglasPartida.inicial(
    CatalogoNiveles.porId(
      const String.fromEnvironment('NIVEL', defaultValue: 'mercado-3'),
    ),
    semilla: _semilla++,
    modificadores: equipos['medio']!.copyWith(
      piezaPlancha: 2,
      piezaFreidora: 2,
      piezaAguas: 2,
    ),
  );

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addTimingsCallback(_tiempos.addAll);
    _ticker.start();
  }

  @override
  void dispose() {
    SchedulerBinding.instance.removeTimingsCallback(_tiempos.addAll);
    _ticker.dispose();
    super.dispose();
  }

  void _alTick(Duration t) {
    final dt = ((t - _antes).inMicroseconds / 1e6).clamp(0.0, .1);
    _antes = t;
    var e = _estado.terminada ? _nueva() : _estado;
    _espera -= dt;
    if (_espera <= 0 && !e.enCuentaRegresiva) {
      final accion = decidir(e, conPinata: true);
      if (accion != null) {
        e = ReglasCocina.tocar(e, accion);
        _espera = _ritmo;
      }
    }
    e = ReglasPartida.avanzar(e, dt);
    _sinReporte += dt;
    // La fiesta se mide aparte: es lo que más cuesta pintar.
    if (_sinReporte >= 6.5 || e.enFiesta != _estado.enFiesta) _reportar();
    setState(() => _estado = e);
  }

  void _reportar() {
    String resumen(int Function(FrameTiming f) micros) {
      final ms = _tiempos.map((f) => micros(f) / 1000).toList()..sort();
      String en(double q) =>
          ms[((ms.length - 1) * q).round()].toStringAsFixed(1);
      return 'mitad ${en(.5)}, 90 % ${en(.9)}, peor ${en(1)}';
    }

    if (_tiempos.isNotEmpty) {
      debugPrint(
        'CUADROS ${_tiempos.length} en ${_sinReporte.toStringAsFixed(1)} s'
        '${_estado.enFiesta ? ' (fiesta)' : ''} · '
        'armar: ${resumen((f) => f.buildDuration.inMicroseconds)} · '
        'pintar: ${resumen((f) => f.rasterDuration.inMicroseconds)}',
      );
    }
    _tiempos.clear();
    _sinReporte = 0;
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned.fill(
        child: EscenaPartida(
          estado: _estado,
          acciones: AccionesPartida(tocar: _tocar, powerUp: (_) {}),
        ),
      ),
      Positioned(
        left: 0,
        right: 0,
        top: 0,
        child: HudPartida(
          estado: _estado,
          alPausar: () {},
          alUsarPowerUp: (_) {},
        ),
      ),
    ],
  );

  void _tocar(AccionCocina accion) =>
      setState(() => _estado = ReglasCocina.tocar(_estado, accion));
}

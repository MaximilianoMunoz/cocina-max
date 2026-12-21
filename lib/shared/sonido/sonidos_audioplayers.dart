import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'sonidos.dart';

/// Sonidos con audioplayers: cada efecto tiene su grupo de reproductores
/// precargados (para que no haya retraso al tocar), la música y la lumbre
/// van en bucle. En iOS respeta el interruptor de silencio y se mezcla con
/// la música de otras apps. Si algo falla al sonar, el juego sigue.
class SonidosAudioplayers implements Sonidos {
  SonidosAudioplayers() {
    unawaited(_seguro(_configurar));
    _ciclo = AppLifecycleListener(
      onHide: () => _segundoPlano(true),
      onShow: () => _segundoPlano(false),
    );
  }

  final _grupos = <Sonido, Future<AudioPool>>{};
  final _musica = AudioPlayer(playerId: 'musica');
  final _lumbre = AudioPlayer(playerId: 'lumbre');
  late final AppLifecycleListener _ciclo;

  bool _efectos = true;
  bool _conMusica = true;
  Musica? _pista;
  double _velocidad = 1;
  bool _lumbreEncendida = false;
  bool _pausado = false;
  bool _enSegundoPlano = false;

  static Future<void> _seguro(Future<void> Function() accion) async {
    try {
      await accion();
    } catch (e) {
      debugPrint('Sonido: $e');
    }
  }

  /// En iOS, sesión "ambient" (respeta el silencio y se mezcla). En Android
  /// ningún reproductor pide el foco de audio: con el foco por defecto cada
  /// efecto se lo quitaba a la música y Android la pausaba para siempre.
  /// Además va como juego (volumen de multimedia), no como tono de llamada.
  static final _contexto = AudioContext(
    iOS: AudioContextConfig(respectSilence: true).buildIOS(),
    android: const AudioContextAndroid(
      contentType: AndroidContentType.sonification,
      usageType: AndroidUsageType.game,
      audioFocus: AndroidAudioFocus.none,
    ),
  );

  /// En Android el contexto global solo llega a los reproductores creados
  /// después, y la música y la lumbre se crean antes; por eso cada uno
  /// recibe el suyo. En iOS no hace falta (allá el contexto es uno solo).
  static AudioContext? get _contextoPorReproductor =>
      defaultTargetPlatform == TargetPlatform.android ? _contexto : null;

  Future<void> _configurar() async {
    await AudioPlayer.global.setAudioContext(_contexto);
    if (_contextoPorReproductor case final contexto?) {
      await _musica.setAudioContext(contexto);
      await _lumbre.setAudioContext(contexto);
    }
    await _musica.setReleaseMode(ReleaseMode.loop);
    await _musica.setVolume(.4);
    await _lumbre.setReleaseMode(ReleaseMode.loop);
    await _lumbre.setVolume(.3);
    for (final s in Sonido.values) {
      unawaited(_seguro(() async => _grupo(s)));
    }
  }

  Future<AudioPool> _grupo(Sonido s) => _grupos.putIfAbsent(
    s,
    () => AudioPool.create(
      source: AssetSource('sonidos/${s.name}.wav'),
      maxPlayers: 3,
      audioContext: _contextoPorReproductor,
    ),
  );

  bool get _callado => _pausado || _enSegundoPlano;

  @override
  void tocar(Sonido sonido) {
    if (!_efectos || _enSegundoPlano) return;
    unawaited(
      _seguro(() async {
        await (await _grupo(sonido)).start(volume: sonido.volumen);
      }),
    );
  }

  @override
  void musica(Musica? pista) {
    if (pista == _pista) return;
    _pista = pista;
    unawaited(_seguro(_actualizarMusica));
  }

  Future<void> _actualizarMusica() async {
    final pista = _pista;
    if (pista == null || !_conMusica) {
      await _musica.stop();
      return;
    }
    await _musica.stop();
    await _musica.setSource(AssetSource('sonidos/musica_${pista.name}.m4a'));
    if (pista != _pista) return;
    await _musica.setPlaybackRate(_velocidad);
    if (!_callado) await _musica.resume();
  }

  @override
  void velocidadMusica(double velocidad) {
    _velocidad = velocidad;
    unawaited(_seguro(() => _musica.setPlaybackRate(velocidad)));
  }

  @override
  void lumbre({required bool encendida}) {
    if (encendida == _lumbreEncendida) return;
    _lumbreEncendida = encendida;
    unawaited(_seguro(_actualizarLumbre));
  }

  Future<void> _actualizarLumbre() async {
    if (_lumbreEncendida && _efectos && !_callado) {
      await _lumbre.play(AssetSource('sonidos/chisporroteo.wav'));
    } else {
      await _lumbre.stop();
    }
  }

  @override
  void pausar({required bool pausado}) {
    _pausado = pausado;
    unawaited(_seguro(_aplicarPausa));
  }

  void _segundoPlano(bool valor) {
    _enSegundoPlano = valor;
    unawaited(_seguro(_aplicarPausa));
  }

  Future<void> _aplicarPausa() async {
    if (_callado) {
      await _musica.pause();
      await _lumbre.pause();
    } else {
      if (_pista != null && _conMusica) await _musica.resume();
      await _actualizarLumbre();
    }
  }

  @override
  void ajustar({required bool efectos, required bool musica}) {
    final cambioMusica = musica != _conMusica;
    _efectos = efectos;
    _conMusica = musica;
    if (cambioMusica) unawaited(_seguro(_actualizarMusica));
    unawaited(_seguro(_actualizarLumbre));
  }

  void liberar() {
    _ciclo.dispose();
    unawaited(_musica.dispose());
    unawaited(_lumbre.dispose());
  }
}

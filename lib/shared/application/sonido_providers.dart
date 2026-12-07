import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../sonido/sonidos.dart';
import '../sonido/sonidos_audioplayers.dart';

part 'sonido_providers.g.dart';

/// Lo que suena en el juego. En los tests se reemplaza por `SonidosMudos`.
@Riverpod(keepAlive: true)
Sonidos sonidos(Ref ref) {
  final sonidos = SonidosAudioplayers();
  ref.onDispose(sonidos.liberar);
  return sonidos;
}

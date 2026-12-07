/// Efectos del juego (archivos en assets/sonidos/, generados con
/// tool/sonidos/generar_sonidos.py). [volumen] los empareja entre sí.
enum Sonido {
  poner(.55),
  carne(.6),
  entrega(.8),
  monedas(.7),
  propina(.6),
  combo(.6),
  enojado(.75),
  quemado(.7),
  basura(.6),
  error(.5),
  estrella(.9),
  powerup(.7),
  cuenta(.6),
  arranque(.7),
  rush(.6),
  victoria(.9),
  derrota(.8);

  const Sonido(this.volumen);

  final double volumen;
}

enum Musica { menu, partida }

/// Lo que suena. La implementación real usa audioplayers
/// (`SonidosAudioplayers`); los tests usan [SonidosMudos].
abstract interface class Sonidos {
  void tocar(Sonido sonido);

  /// Cambia la música de fondo (`null` = silencio). Si ya suena esa, sigue.
  void musica(Musica? pista);

  /// 1 normal; más rápido en el rush.
  void velocidadMusica(double velocidad);

  /// Chisporroteo en bucle mientras haya algo en la lumbre.
  void lumbre({required bool encendida});

  /// Pausa (o reanuda) la música y la lumbre: pausa del juego o app en
  /// segundo plano.
  void pausar({required bool pausado});

  /// Lo que dicen los Ajustes del jugador.
  void ajustar({required bool efectos, required bool musica});
}

/// No suena nada (tests).
class SonidosMudos implements Sonidos {
  const SonidosMudos();

  @override
  void tocar(Sonido sonido) {}

  @override
  void musica(Musica? pista) {}

  @override
  void velocidadMusica(double velocidad) {}

  @override
  void lumbre({required bool encendida}) {}

  @override
  void pausar({required bool pausado}) {}

  @override
  void ajustar({required bool efectos, required bool musica}) {}
}

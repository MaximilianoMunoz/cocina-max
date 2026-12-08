/// Lo que el juego reporta para medir (Analytics) y los errores que no
/// truenan la app (Crashlytics). Dart puro: la implementación de Firebase
/// vive en `metricas_firebase.dart` y en las pruebas se usa [MetricasMudas].
abstract interface class Metricas {
  /// Quién juega (el uid de Firebase); `null` al cerrar sesión.
  void usuario(String? uid);

  /// Arrancó una partida.
  void inicioPartida({required String nivel, required String modo});

  /// Terminó una partida (ganada o perdida).
  void finPartida({
    required String nivel,
    required String modo,
    required bool gano,
    required int estrellas,
    required int monedas,
    required int clientes,
    required int comboMaximo,
    required int strikes,
    required int quemados,
    String? motivo,
    bool? retoCumplido,
  });

  void tutorialTerminado();

  void subioDeNivel(int nivel);

  /// Gastó monedas del juego en algo (una mejora o un power-up).
  void gasto({
    required String cosa,
    required int monedas,
    String moneda = 'monedas',
  });

  /// Entró o vinculó su cuenta ("google", "apple").
  void entro(String metodo);

  /// Un error que se atrapó pero conviene ver en Crashlytics.
  void error(Object error, StackTrace? pila, {String? motivo});
}

/// No reporta nada (pruebas y cuando Firebase no está listo).
class MetricasMudas implements Metricas {
  const MetricasMudas();

  @override
  void usuario(String? uid) {}

  @override
  void inicioPartida({required String nivel, required String modo}) {}

  @override
  void finPartida({
    required String nivel,
    required String modo,
    required bool gano,
    required int estrellas,
    required int monedas,
    required int clientes,
    required int comboMaximo,
    required int strikes,
    required int quemados,
    String? motivo,
    bool? retoCumplido,
  }) {}

  @override
  void tutorialTerminado() {}

  @override
  void subioDeNivel(int nivel) {}

  @override
  void gasto({
    required String cosa,
    required int monedas,
    String moneda = 'monedas',
  }) {}

  @override
  void entro(String metodo) {}

  @override
  void error(Object error, StackTrace? pila, {String? motivo}) {}
}

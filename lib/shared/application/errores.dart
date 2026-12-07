import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Error de una operación con el mensaje ya redactado para mostrarse tal
/// cual. Los controllers lo ponen en su `AsyncValue` para que la pantalla no
/// tenga que decidir qué texto sacar de cada excepción (mismo patrón que
/// Squeezade).
class ErrorDeOperacion implements Exception {
  const ErrorDeOperacion(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}

extension MensajeDeErrorAsync<T> on AsyncValue<T> {
  /// Mensaje listo para mostrar si la operación falló, o `null`.
  String? get mensajeDeError {
    if (isLoading || !hasError) return null;
    final e = error;
    return e is ErrorDeOperacion ? e.mensaje : e.toString();
  }
}

import '../../partida/domain/estado_partida.dart';
import 'sala.dart';

/// Contrato de las salas en pareja. Real: Firebase Realtime Database
/// (`RtdbSalaRepository`); tests: `FakeSalaRepository`.
abstract interface class SalaRepository {
  /// Crea una sala nueva con [anfitrion] adentro y regresa su código.
  Future<String> crear({
    required JugadorSala anfitrion,
    required ModoPareja modo,
    required String nivelId,
  });

  /// Entra a la sala [codigo]. Lanza [ErrorDeSala] si no existe, está
  /// llena o ya empezó.
  Future<void> unirse(String codigo, JugadorSala jugador);

  Stream<Sala?> observar(String codigo);

  Future<void> ponerListo(String codigo, String uid, {required bool listo});

  Future<void> configurar(
    String codigo, {
    required ModoPareja modo,
    required String nivelId,
  });

  /// El anfitrión arranca la partida con la misma semilla para los dos.
  Future<void> empezar(String codigo, {required int semilla});

  /// Regresa la sala a la espera para jugar otra (revancha).
  Future<void> reiniciar(String codigo);

  Future<void> salir(String codigo, String uid);

  Future<void> publicarMarcador(
    String codigo,
    String uid,
    MarcadorVersus marcador,
  );

  Future<void> mandarEmote(String codigo, String uid, Emote emote);

  // Cooperativo: el anfitrión publica la partida; el invitado manda toques.

  Future<void> publicarPartida(String codigo, EstadoPartida partida);

  Stream<EstadoPartida?> observarPartida(String codigo);

  Future<void> mandarToque(String codigo, ToqueCoop toque);

  /// Toques nuevos del invitado, en orden; cada uno se borra al leerlo.
  Stream<ToqueCoop> recibirToques(String codigo);

  /// `true` mientras este teléfono está conectado al servidor.
  Stream<bool> conectado();

  /// Marca al jugador como conectado y deja programado que el servidor lo
  /// marque desconectado si se pierde la conexión.
  Future<void> marcarConectado(String codigo, String uid);
}

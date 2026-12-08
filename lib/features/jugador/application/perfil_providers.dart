import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../shared/application/sonido_providers.dart';

import '../../../app/firebase/firebase_providers.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/application/metricas_providers.dart';
import '../../partida/domain/reglas_partida.dart';
import '../../partida/domain/resultado_partida.dart';
import '../../partida/application/partida_controller.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/domain/estado_partida.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../sesion/application/sesion_providers.dart';
import '../data/firestore_perfil_repository.dart';
import '../domain/apariencia_chef.dart';
import '../../truck/domain/catalogo_truck.dart';
import '../../truck/domain/reglas_truck.dart';
import '../../tienda/application/tienda_providers.dart';
import '../../tienda/domain/reglas_tienda.dart';
import '../../tienda/domain/tienda.dart';
import '../domain/equipo.dart';
import '../domain/perfil_jugador.dart';
import '../domain/perfil_repository.dart';
import '../domain/reglas_progreso.dart';

part 'perfil_providers.g.dart';

@Riverpod(keepAlive: true)
PerfilRepository perfilRepository(Ref ref) =>
    FirestorePerfilRepository(firestore: ref.watch(firebaseFirestoreProvider));

/// Perfil del jugador con sesión. Si todavía no existe en Firestore, emite
/// uno nuevo con los valores iniciales (se guarda en la primera compra o
/// partida).
@riverpod
Stream<PerfilJugador> perfil(Ref ref) {
  final usuario = ref.watch(sesionActualProvider).value;
  if (usuario == null) return const Stream.empty();
  return ref
      .watch(perfilRepositoryProvider)
      .observar(usuario.uid)
      // Las mejoras de antes se pasan al equipo nuevo (se guarda así en la
      // siguiente compra o partida).
      .map((p) => ReglasProgreso.migrar(p ?? PerfilJugador(uid: usuario.uid)));
}

@riverpod
AparienciaChef miApariencia(Ref ref) =>
    ref.watch(perfilProvider).value?.apariencia ?? const AparienciaChef();

@riverpod
bool vibracionActiva(Ref ref) =>
    ref.watch(perfilProvider).value?.ajustes.vibracion ?? true;

/// El nivel que se eligió en el mapa (`null` = el que toca jugar).
@Riverpod(keepAlive: true)
class NivelEnMapa extends _$NivelEnMapa {
  @override
  String? build() => null;

  void elegir(String id) => state = id;
}

/// El nivel que va a abrir la pre-partida.
@riverpod
Nivel nivelElegido(Ref ref) {
  final id = ref.watch(nivelEnMapaProvider);
  final perfil = ref.watch(perfilProvider).value;
  if (id == ReglasProgreso.idRapida && perfil != null) {
    return ReglasProgreso.nivelRapida(perfil);
  }
  if (id != null) return CatalogoNiveles.porId(id);
  return perfil == null
      ? CatalogoNiveles.todos.first
      : ReglasProgreso.nivelSiguiente(perfil);
}

/// El nivel que sigue al que se acaba de jugar, si ya quedó abierto.
@riverpod
Nivel? siguienteNivel(Ref ref) {
  final actual = ref.watch(partidaElegidaProvider).nivel;
  final perfil = ref.watch(perfilProvider).value;
  if (actual.id == ReglasProgreso.idRapida || perfil == null) return null;
  final siguiente = CatalogoNiveles.siguiente(actual);
  if (siguiente == null) return null;
  return ReglasProgreso.desbloqueado(perfil, siguiente) ? siguiente : null;
}

/// Monedas de la última partida ganada, que se pueden duplicar con un
/// anuncio (`null` = ya se duplicaron o no hay).
@Riverpod(keepAlive: true)
class MonedasParaDuplicar extends _$MonedasParaDuplicar {
  @override
  int? build() => null;

  void poner(int? monedas) => state = monedas;
}

/// Lo que se ganó en la última partida, ya redactado.
@Riverpod(keepAlive: true)
class UltimaRecompensa extends _$UltimaRecompensa {
  @override
  String? build() => null;

  void poner(String? texto) => state = texto;
}

/// Todo lo que cambia el perfil: resultado de partidas, compras, chef y
/// ajustes. El mensaje de error ya redactado queda en `state.mensajeDeError`.
@Riverpod(keepAlive: true)
class ProgresoController extends _$ProgresoController {
  @override
  Future<void> build() async {}

  Future<PerfilJugador> _perfilActual() async {
    // perfilProvider es autoDispose: se escucha mientras se lee.
    final sub = ref.listen(perfilProvider, (_, _) {});
    try {
      return await ref.read(perfilProvider.future);
    } finally {
      sub.close();
    }
  }

  Future<bool> _guardar(
    Future<PerfilJugador?> Function(PerfilJugador actual) cambio, {
    String? siNoAlcanza,
  }) async {
    state = const AsyncLoading();
    var ok = false;
    state = await AsyncValue.guard(() async {
      final actual = await _perfilActual();
      final nuevo = await cambio(actual);
      if (nuevo == null) {
        throw ErrorDeOperacion(siNoAlcanza ?? 'No se pudo guardar.');
      }
      await ref.read(perfilRepositoryProvider).guardar(nuevo);
      ok = true;
    });
    return ok;
  }

  /// Guarda lo que dejó una partida terminada.
  /// En pareja ([conEstrellas] = false) cuenta monedas y XP, no estrellas.
  Future<void> registrarPartida(
    EstadoPartida partida, {
    bool conEstrellas = true,
  }) async {
    ref.read(ultimaRecompensaProvider.notifier).poner(null);
    ref
        .read(monedasParaDuplicarProvider.notifier)
        .poner(
          partida.resultado is PartidaGanada && partida.monedas > 0
              ? partida.monedas
              : null,
        );
    final llevados = conEstrellas
        ? ref.read(partidaElegidaProvider).powerUps
        : const <PowerUp, int>{};
    PerfilJugador? guardado;
    await _guardar((actual) async {
      final (nuevo, r) = ReglasProgreso.aplicarPartida(
        actual,
        partida,
        llevados: llevados,
        conEstrellas: conEstrellas,
      );
      _medirPartida(actual, nuevo, partida, r, conEstrellas: conEstrellas);
      final partes = [
        '+\$${r.monedas} monedas para mejoras',
        '+${r.xp} XP',
        if (r.estrellasNuevas > 0)
          '¡${r.estrellasNuevas} estrella${r.estrellasNuevas == 1 ? '' : 's'} nueva${r.estrellasNuevas == 1 ? '' : 's'}!',
        if (r.premioReto > 0) '¡Reto cumplido! +\$${r.premioReto}',
        if (r.chiles > 0) '+${r.chiles} chiles de oro',
        if (r.menuNuevo case final m?)
          '¡Ya puedes tener ${m == Menu.hotDogs ? 'hot dogs' : 'tacos al pastor'}! Pruébalo gratis en Menús',
        if (r.recordRapida) '¡Nuevo récord!',
        if (r.subioDeNivel)
          '¡Subiste a nivel ${ReglasProgreso.nivelJugador(nuevo)}!',
      ];
      ref.read(ultimaRecompensaProvider.notifier).poner(partes.join(' · '));
      guardado = nuevo;
      return nuevo;
    });
    // Anuncio entre partidas cada tantas (si no compró quitarlos).
    final p = guardado;
    if (p != null &&
        !p.sinAnuncios &&
        p.partidasJugadas % ReglasTienda.partidasEntreAnuncios == 0) {
      ref.read(anunciosProvider).entrePartidas().ignore();
    }
  }

  /// Manda a Analytics cómo terminó la partida.
  void _medirPartida(
    PerfilJugador antes,
    PerfilJugador despues,
    EstadoPartida partida,
    Recompensa r, {
    required bool conEstrellas,
  }) {
    final metricas = ref.read(metricasProvider);
    final nivel = partida.nivel;
    final (gano, estrellas, motivo) = switch (partida.resultado) {
      PartidaGanada(:final estrellas) => (true, estrellas, null),
      PartidaPerdida(:final motivo) => (false, 0, motivo.name),
      PartidaEnCurso() => (false, 0, 'salio'),
    };
    metricas.finPartida(
      nivel: nivel.id,
      modo: !conEstrellas
          ? 'pareja'
          : nivel.id == ReglasProgreso.idRapida
          ? 'rapida'
          : 'aventura',
      gano: gano,
      estrellas: estrellas,
      monedas: partida.monedas,
      clientes: partida.clientesAtendidos,
      comboMaximo: partida.comboMaximo,
      strikes: partida.strikes,
      quemados: partida.quemados,
      motivo: motivo,
      retoCumplido: conEstrellas && nivel.reto != null
          ? ReglasPartida.retoCumplido(partida)
          : null,
    );
    final esTutorial = nivel.id == CatalogoNiveles.todos.first.id;
    if (conEstrellas &&
        esTutorial &&
        gano &&
        antes.estrellas[nivel.id] == null) {
      metricas.tutorialTerminado();
    }
    if (r.subioDeNivel) {
      metricas.subioDeNivel(ReglasProgreso.nivelJugador(despues));
    }
  }

  /// Compra la siguiente pieza de [equipo], con monedas o con chiles.
  Future<bool> comprarPieza(Equipo equipo, {required bool conChiles}) async {
    var precio = 0;
    final ok = await _guardar(
      (actual) async {
        final i = ReglasProgreso.siguientePieza(actual, equipo);
        if (i != null) {
          final pieza = CatalogoEquipo.pieza(equipo, i);
          precio = conChiles ? pieza.chiles : pieza.monedas;
        }
        return ReglasProgreso.comprarPieza(
          actual,
          equipo,
          conChiles: conChiles,
        );
      },
      siNoAlcanza: conChiles
          ? 'Te faltan chiles de oro.'
          : 'Te faltan monedas.',
    );
    if (ok) {
      ref
          .read(metricasProvider)
          .gasto(
            cosa: 'equipo_${equipo.name}',
            monedas: precio,
            moneda: conChiles ? 'chiles' : 'monedas',
          );
    }
    return ok;
  }

  /// Muestra un anuncio con recompensa y, si se vio completo, da el
  /// premio (monedas, chiles o duplicar las de la última partida).
  Future<bool> premiarAnuncio(PremioAnuncio premio) async {
    final perfil = await _perfilActual();
    final hoy = DateTime.now();
    if (ReglasTienda.quedan(perfil, premio, hoy) <= 0) return false;
    final duplicar = premio == PremioAnuncio.duplicar
        ? ref.read(monedasParaDuplicarProvider)
        : 0;
    if (duplicar == null) return false;
    final visto = await ref.read(anunciosProvider).conRecompensa();
    if (!visto) {
      state = AsyncError(
        const ErrorDeOperacion('No hay anuncio por ahora. Intenta en un rato.'),
        StackTrace.current,
      );
      return false;
    }
    if (premio == PremioAnuncio.duplicar) {
      ref.read(monedasParaDuplicarProvider.notifier).poner(null);
    }
    return _guardar(
      (actual) async =>
          ReglasTienda.premiar(actual, premio, hoy, duplicar: duplicar),
    );
  }

  /// Entrega lo que se compró con dinero.
  Future<bool> aplicarCompra(Producto producto) => _guardar(
    (actual) async => ReglasTienda.aplicarCompra(actual, producto),
  );

  /// Compra un menú nuevo (hot dogs o tacos).
  Future<bool> comprarMenu(Menu menu, {required bool conChiles}) async {
    final precio = CatalogoMenus.precios[menu.name];
    final ok = await _guardar(
      (actual) async =>
          ReglasProgreso.comprarMenu(actual, menu, conChiles: conChiles),
      siNoAlcanza: conChiles
          ? 'Te faltan chiles de oro.'
          : 'Te faltan monedas para este menú.',
    );
    if (ok && precio != null) {
      ref
          .read(metricasProvider)
          .gasto(
            cosa: 'menu_${menu.name}',
            monedas: conChiles ? precio.chiles : precio.monedas,
            moneda: conChiles ? 'chiles' : 'monedas',
          );
    }
    return ok;
  }

  /// Compra un cosmético del truck o la cocina y lo pone.
  Future<bool> comprarCosmetico(
    TipoCosmetico tipo,
    String id, {
    required bool conChiles,
  }) async {
    final c = CatalogoTruck.buscar(tipo, id);
    final ok = await _guardar(
      (actual) async =>
          ReglasTruck.comprar(actual, tipo, id, conChiles: conChiles),
      siNoAlcanza: conChiles
          ? 'Te faltan chiles de oro.'
          : 'Te faltan monedas.',
    );
    if (ok && c != null) {
      ref
          .read(metricasProvider)
          .gasto(
            cosa: '${tipo.name}_$id',
            monedas: conChiles ? c.chiles : c.monedas,
            moneda: conChiles ? 'chiles' : 'monedas',
          );
    }
    return ok;
  }

  /// Pone un cosmético que ya se tiene (un adorno puesto se quita).
  Future<bool> ponerCosmetico(TipoCosmetico tipo, String id) =>
      _guardar((actual) async => ReglasTruck.poner(actual, tipo, id));

  Future<bool> ponerMascota(String mascota) => _guardar(
    (actual) async => ReglasTruck.ponerMascota(actual, mascota),
    siNoAlcanza: 'Ese letrero llega con su menú.',
  );

  /// Cambia el nombre del truck (sin groserías, hasta 20 letras).
  Future<bool> nombrarTruck(String nombre) => _guardar(
    (actual) async => ReglasTruck.nombrar(actual, nombre),
    siNoAlcanza: 'Ese nombre no se puede. Prueba con otro.',
  );

  Future<bool> comprarPowerUp(PowerUp powerUp) async {
    final ok = await _guardar(
      (actual) async => ReglasProgreso.comprarPowerUp(actual, powerUp),
      siNoAlcanza:
          'Te faltan monedas: cuesta \$${ReglasProgreso.precioPowerUp}.',
    );
    if (ok) {
      ref
          .read(metricasProvider)
          .gasto(
            cosa: 'powerup_${powerUp.name}',
            monedas: ReglasProgreso.precioPowerUp,
          );
    }
    return ok;
  }

  Future<bool> guardarChef({
    required AparienciaChef apariencia,
    required String nombre,
  }) => _guardar(
    (actual) async => actual.copyWith(
      apariencia: apariencia,
      nombre: nombre.trim().isEmpty ? 'Max' : nombre.trim(),
      chefCreado: true,
    ),
  );

  Future<bool> cambiarVibracion({required bool activa}) => _guardar(
    (actual) async =>
        actual.copyWith(ajustes: actual.ajustes.copyWith(vibracion: activa)),
  );

  Future<bool> cambiarMusica({required bool activa}) => _guardar(
    (actual) async =>
        actual.copyWith(ajustes: actual.ajustes.copyWith(musica: activa)),
  );

  Future<bool> cambiarEfectos({required bool activa}) => _guardar(
    (actual) async =>
        actual.copyWith(ajustes: actual.ajustes.copyWith(efectos: activa)),
  );
}

/// Pasa al sonido lo que dicen los Ajustes (música y efectos). La app lo
/// observa desde la raíz para que siempre esté al día.
@Riverpod(keepAlive: true)
void sonidoSegunAjustes(Ref ref) {
  final ajustes =
      ref.watch(perfilProvider).value?.ajustes ?? const AjustesJugador();
  ref
      .read(sonidosProvider)
      .ajustar(efectos: ajustes.efectos, musica: ajustes.musica);
}

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../jugador/application/perfil_providers.dart';
import '../data/anuncios_admob.dart';
import '../data/compras_tienda.dart';
import '../domain/tienda.dart';

part 'tienda_providers.g.dart';

// OJO: son los IDs de PRUEBA de Google (siempre muestran anuncios de
// prueba). Antes de publicar se cambian por los de la cuenta de AdMob, aquí
// y en AndroidManifest.xml / Info.plist (el id de la app).
const _recompensaAndroid = 'ca-app-pub-3940256099942544/5224354917';
const _recompensaIos = 'ca-app-pub-3940256099942544/1712485313';
const _entrePartidasAndroid = 'ca-app-pub-3940256099942544/1033173712';
const _entrePartidasIos = 'ca-app-pub-3940256099942544/4411468910';

/// Anuncios (AdMob). Sin Firebase (pruebas) no hay anuncios.
@Riverpod(keepAlive: true)
AnunciosRepository anuncios(Ref ref) {
  if (Firebase.apps.isEmpty) return const TiendaApagada();
  final android = defaultTargetPlatform == TargetPlatform.android;
  final anuncios = AnunciosAdmob(
    idRecompensa: android ? _recompensaAndroid : _recompensaIos,
    idEntrePartidas: android ? _entrePartidasAndroid : _entrePartidasIos,
  );
  anuncios.iniciar().ignore();
  return anuncios;
}

/// Compras con dinero (App Store / Google Play).
@Riverpod(keepAlive: true)
ComprasRepository compras(Ref ref) {
  if (Firebase.apps.isEmpty) return const TiendaApagada();
  final compras = ComprasTienda();
  ref.onDispose(compras.cerrar);
  return compras;
}

/// Los productos con su precio (vacío si las tiendas no los tienen aún).
@riverpod
Future<List<ProductoEnTienda>> productosTienda(Ref ref) =>
    ref.watch(comprasProvider).productos();

/// Entrega al perfil cada compra terminada. La app lo observa desde la raíz.
@Riverpod(keepAlive: true)
void entregarCompras(Ref ref) {
  ref
      .watch(comprasProvider)
      .entregarCon(
        (p) => ref.read(progresoControllerProvider.notifier).aplicarCompra(p),
      );
}

import 'dart:async';

import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../domain/tienda.dart';

/// Anuncios de AdMob: uno con recompensa (lo elige el jugador) y uno entre
/// partidas. Se carga el siguiente en cuanto se cierra uno.
class AnunciosAdmob implements AnunciosRepository {
  AnunciosAdmob({required this.idRecompensa, required this.idEntrePartidas});

  final String idRecompensa;
  final String idEntrePartidas;

  RewardedAd? _recompensa;
  InterstitialAd? _entrePartidas;

  static const _pedido = AdRequest(nonPersonalizedAds: true);

  @override
  Future<void> iniciar() async {
    await MobileAds.instance.initialize();
    _cargarRecompensa();
    _cargarEntrePartidas();
  }

  void _cargarRecompensa() => RewardedAd.load(
    adUnitId: idRecompensa,
    request: _pedido,
    rewardedAdLoadCallback: RewardedAdLoadCallback(
      onAdLoaded: (ad) => _recompensa = ad,
      onAdFailedToLoad: (_) => _recompensa = null,
    ),
  );

  void _cargarEntrePartidas() => InterstitialAd.load(
    adUnitId: idEntrePartidas,
    request: _pedido,
    adLoadCallback: InterstitialAdLoadCallback(
      onAdLoaded: (ad) => _entrePartidas = ad,
      onAdFailedToLoad: (_) => _entrePartidas = null,
    ),
  );

  @override
  Future<bool> conRecompensa() async {
    final ad = _recompensa;
    if (ad == null) {
      _cargarRecompensa();
      return false;
    }
    _recompensa = null;
    final listo = Completer<bool>();
    var gano = false;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _cargarRecompensa();
        if (!listo.isCompleted) listo.complete(gano);
      },
      onAdFailedToShowFullScreenContent: (a, _) {
        a.dispose();
        _cargarRecompensa();
        if (!listo.isCompleted) listo.complete(false);
      },
    );
    await ad.show(onUserEarnedReward: (_, _) => gano = true);
    return listo.future;
  }

  @override
  Future<void> entrePartidas() async {
    final ad = _entrePartidas;
    if (ad == null) {
      _cargarEntrePartidas();
      return;
    }
    _entrePartidas = null;
    final listo = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _cargarEntrePartidas();
        if (!listo.isCompleted) listo.complete();
      },
      onAdFailedToShowFullScreenContent: (a, _) {
        a.dispose();
        _cargarEntrePartidas();
        if (!listo.isCompleted) listo.complete();
      },
    );
    await ad.show();
    return listo.future;
  }
}

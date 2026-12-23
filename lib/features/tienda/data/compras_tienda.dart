import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

import '../domain/tienda.dart';

/// Compras con App Store / Google Play. Mientras los productos no estén
/// dados de alta en las tiendas, [productos] regresa vacío.
class ComprasTienda implements ComprasRepository {
  ComprasTienda({InAppPurchase? tienda})
    : _tienda = tienda ?? InAppPurchase.instance {
    _escucha = _tienda.purchaseStream.listen(_alComprar);
  }

  final InAppPurchase _tienda;
  late final StreamSubscription<List<PurchaseDetails>> _escucha;
  final _detalles = <String, ProductDetails>{};
  Future<bool> Function(Producto producto)? _entregar;

  /// Las que llegaron antes de saber a quién entregarlas.
  final _enEspera = <PurchaseDetails>[];

  @override
  void entregarCon(Future<bool> Function(Producto producto) entregar) {
    _entregar = entregar;
    final pendientes = [..._enEspera];
    _enEspera.clear();
    _alComprar(pendientes);
  }

  @override
  Future<List<ProductoEnTienda>> productos() async {
    if (!await _tienda.isAvailable()) return const [];
    final r = await _tienda.queryProductDetails({
      for (final p in Producto.values) p.id,
    });
    for (final d in r.productDetails) {
      _detalles[d.id] = d;
    }
    return [
      for (final p in Producto.values)
        if (_detalles[p.id] case final d?) (producto: p, precio: d.price),
    ];
  }

  @override
  Future<void> comprar(Producto producto) async {
    if (_detalles[producto.id] == null) await productos();
    final d = _detalles[producto.id];
    if (d == null) return;
    final param = PurchaseParam(productDetails: d);
    if (producto.unaVez) {
      await _tienda.buyNonConsumable(purchaseParam: param);
    } else {
      await _tienda.buyConsumable(purchaseParam: param);
    }
  }

  @override
  Future<void> restaurar() => _tienda.restorePurchases();

  Future<void> _alComprar(List<PurchaseDetails> lista) async {
    for (final compra in lista) {
      final producto = Producto.porId(compra.productID);
      final lista =
          compra.status == PurchaseStatus.purchased ||
          compra.status == PurchaseStatus.restored;
      if (producto != null && lista) {
        final entregar = _entregar;
        if (entregar == null) {
          _enEspera.add(compra);
          continue;
        }
        // Sin guardar en el perfil no se cierra: la tienda la reenvía.
        if (!await entregar(producto)) continue;
      }
      if (compra.pendingCompletePurchase) {
        await _tienda.completePurchase(compra);
      }
    }
  }

  Future<void> cerrar() => _escucha.cancel();
}

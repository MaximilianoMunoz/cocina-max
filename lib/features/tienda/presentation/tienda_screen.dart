import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/svg_cocina.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/arte/svg_tienda.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/presentation/barra_jugador.dart';
import '../../partida/presentation/textos_partida.dart';
import '../application/tienda_providers.dart';
import '../domain/reglas_tienda.dart';
import '../domain/tienda.dart';

/// Tienda, el puesto del tianguis: anuncios que el jugador elige ver
/// (monedas o chiles), chiles de oro y lo que se compra con dinero.
class TiendaScreen extends ConsumerWidget {
  const TiendaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    final estado = ref.watch(progresoControllerProvider);
    final productos = ref.watch(productosTiendaProvider).value ?? const [];
    final control = ref.read(progresoControllerProvider.notifier);
    final compras = ref.read(comprasProvider);
    String? precio(Producto p) =>
        productos.where((x) => x.producto == p).firstOrNull?.precio;
    return FondoMenu(
      lugar: Lugar.tianguis,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Tienda',
            aviso: estado.mensajeDeError,
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              _Restaurar(alTocar: compras.restaurar),
              const Saldo(enTienda: true),
            ],
          ),
          Expanded(
            child: perfil == null
                ? const Center(child: CircularProgressIndicator())
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 350),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 22, bottom: 24),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 9,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (final premio in const [
                                    PremioAnuncio.monedas,
                                    PremioAnuncio.chiles,
                                  ]) ...[
                                    if (premio == PremioAnuncio.chiles)
                                      const SizedBox(width: 14),
                                    Expanded(
                                      child: _PremioConAnuncio(
                                        perfil: perfil,
                                        premio: premio,
                                        alVer: estado.isLoading
                                            ? null
                                            : () => control.premiarAnuncio(
                                                premio,
                                              ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),
                            Expanded(
                              flex: 19,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    flex: 45,
                                    child: _ChilesDeOro(
                                      precio: precio,
                                      alComprar: compras.comprar,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    flex: 30,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Expanded(
                                          flex: 5,
                                          child: _PaqueteLucha(
                                            precio: precio(
                                              Producto.paqueteLucha,
                                            ),
                                            listo: perfil.cosmeticos.contains(
                                              'adorno:mascara',
                                            ),
                                            alComprar: () => compras.comprar(
                                              Producto.paqueteLucha,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        Expanded(
                                          flex: 3,
                                          child: _SinAnuncios(
                                            precio: precio(
                                              Producto.sinAnuncios,
                                            ),
                                            listo: perfil.sinAnuncios,
                                            alComprar: () => compras.comprar(
                                              Producto.sinAnuncios,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Restaurar extends StatelessWidget {
  const _Restaurar({required this.alTocar});

  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: alTocar,
    etiqueta: 'Restaurar compras',
    builder: (context, hundido) => Transform.scale(
      scale: hundido ? .95 : 1,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: decoracionNoche(19),
        child: Text(
          'Restaurar compras',
          style: CocinaTexto.ui(
            tamano: 13,
            peso: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    ),
  );
}

/// Lo que se gana al ver un anuncio, y cuántos quedan hoy.
class _PremioConAnuncio extends StatelessWidget {
  const _PremioConAnuncio({
    required this.perfil,
    required this.premio,
    required this.alVer,
  });

  final PerfilJugador perfil;
  final PremioAnuncio premio;
  final VoidCallback? alVer;

  @override
  Widget build(BuildContext context) {
    final quedan = ReglasTienda.quedan(perfil, premio, DateTime.now());
    final chiles = premio == PremioAnuncio.chiles;
    final que = chiles
        ? '+${ReglasTienda.chilesPorAnuncio} chiles'
        : '+${formatoMonedas(ReglasTienda.monedasPorAnuncio)}';
    return Relieve(
      tonos: Tonos.morado,
      radio: 16,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 2),
        child: Row(
          children: [
            IconoJuego(chiles ? Icono.chile : Icono.moneda, tam: 42),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    que,
                    style: CocinaTexto.display(21)
                        .copyWith(color: const Color(0xFFFFE27A), height: 1.15),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      switch (quedan) {
                        0 => 'Ya los viste hoy. Vuelve mañana.',
                        1 => 'Con un anuncio. Te queda 1 hoy.',
                        _ => 'Con un anuncio. Te quedan $quedan hoy.',
                      },
                      style: CocinaTexto.ui(
                        tamano: 12.5,
                        peso: FontWeight.w500,
                        color: const Color(0xFFF3E2FA),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            BotonCaramelo(
              texto: 'Ver',
              etiqueta: 'Ver un anuncio y ganar $que',
              icono: const IconoJuego(Icono.anuncio, tam: 20),
              tonos: Tonos.talavera,
              alto: 42,
              ancho: 86,
              radio: 13,
              tamanoTexto: 17,
              alPresionar: quedan > 0 ? alVer : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _ChilesDeOro extends StatelessWidget {
  const _ChilesDeOro({required this.precio, required this.alComprar});

  final String? Function(Producto p) precio;
  final void Function(Producto p) alComprar;

  static const _paquetes = [
    (Producto.chiles20, 3),
    (Producto.chiles60, 6),
    (Producto.chiles130, 11),
    (Producto.chiles300, 20),
  ];

  @override
  Widget build(BuildContext context) => Papel(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 15),
    child: Column(
      children: [
        FittedBox(
          alignment: Alignment.centerLeft,
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: 412,
            child: Row(
              children: [
                Text(
                  'Chiles de oro',
                  style: CocinaTexto.display(19)
                      .copyWith(color: CocinaColores.tintaTitulo),
                ),
                const SizedBox(width: 8),
                Text(
                  'Compra equipo, menús y pintura sin esperar.',
                  style: CocinaTexto.ui(
                    tamano: 12,
                    peso: FontWeight.w500,
                    color: CocinaColores.tintaApoyo,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 13),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (p, dibujados) in _paquetes) ...[
                if (p != Producto.chiles20) const SizedBox(width: 9),
                Expanded(
                  child: _Canasta(
                    producto: p,
                    dibujados: dibujados,
                    precio: precio(p),
                    alComprar: () => alComprar(p),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

/// Una canasta de chiles con su precio (el que da la tienda del teléfono).
class _Canasta extends StatelessWidget {
  const _Canasta({
    required this.producto,
    required this.dibujados,
    required this.precio,
    required this.alComprar,
  });

  final Producto producto;
  final int dibujados;
  final String? precio;
  final VoidCallback alComprar;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: precio == null ? null : alComprar,
    etiqueta:
        '${producto.chiles} chiles de oro, ${precio ?? 'todavía no se venden'}',
    builder: (context, hundido) => Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Positioned.fill(
          child: Relieve(
            tonos: Tonos.crema,
            radio: 16,
            hundido: hundido,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(4, 7, 4, 6),
              child: Column(
                children: [
                  Expanded(
                    child: SvgPicture.string(svgCanastaChiles(dibujados)),
                  ),
                  Text(
                    '${producto.chiles}',
                    style: CocinaTexto.display(
                      20,
                    ).copyWith(color: CocinaColores.tintaTitulo, height: 1.1),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      precio ?? 'Muy pronto',
                      style: CocinaTexto.ui(
                        tamano: 12.5,
                        peso: FontWeight.w700,
                        color: const Color(0xFF7A4A2E),
                      ).copyWith(height: 1.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (producto == Producto.chiles300)
          Positioned(
            top: -10,
            child: Transform.rotate(
              angle: -.05,
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 1, 8, 2),
                decoration: BoxDecoration(
                  color: CocinaColores.rojoJitomate,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Text(
                  'Rinde más',
                  style: CocinaTexto.display(11).copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

class _PaqueteLucha extends StatelessWidget {
  const _PaqueteLucha({
    required this.precio,
    required this.listo,
    required this.alComprar,
  });

  final String? precio;
  final bool listo;
  final VoidCallback alComprar;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: precio == null || listo ? null : alComprar,
    etiqueta:
        'Paquete Lucha: pintura jamaica, toldo verde, máscara y cocina de cantina. '
        '${listo ? 'Ya es tuyo' : precio ?? 'Todavía no se vende'}',
    builder: (context, hundido) => Relieve(
      tonos: Tonos.rosa,
      radio: 18,
      hundido: hundido,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 6, 12, 8),
        child: Row(
          children: [
            SvgPicture.string(svgAdorno('mascara'), width: 74),
            const SizedBox(width: 6),
            Expanded(
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: 190,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const TextoContorno(
                        'Paquete Lucha',
                        tamano: 19,
                        color: Colors.white,
                        borde: Color(0xFF4E0428),
                      ),
                      Text(
                        'Pintura, toldo, máscara y cocina de cantina.',
                        style: CocinaTexto.ui(
                          tamano: 12.5,
                          peso: FontWeight.w600,
                          color: Colors.white,
                        ).copyWith(height: 1.2),
                      ),
                      const SizedBox(height: 4),
                      _Etiqueta(listo ? 'Ya es tuyo' : precio ?? 'Muy pronto'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _Etiqueta extends StatelessWidget {
  const _Etiqueta(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(9, 1, 9, 2),
    decoration: BoxDecoration(
      color: const Color(0xFFFFE27A),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      texto,
      style: CocinaTexto.display(14).copyWith(color: const Color(0xFF4E0428)),
    ),
  );
}

class _SinAnuncios extends StatelessWidget {
  const _SinAnuncios({
    required this.precio,
    required this.listo,
    required this.alComprar,
  });

  final String? precio;
  final bool listo;
  final VoidCallback alComprar;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: precio == null || listo ? null : alComprar,
    etiqueta:
        'Sin anuncios: quita los de entre partidas. '
        '${listo ? 'Ya es tuyo' : precio ?? 'Todavía no se vende'}',
    builder: (context, hundido) => Relieve(
      tonos: Tonos.crema,
      radio: 16,
      hundido: hundido,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 2, 14, 4),
        child: Row(
          children: [
            const IconoJuego(Icono.sinAnuncios, tam: 36),
            const SizedBox(width: 10),
            Expanded(
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sin anuncios',
                      style: CocinaTexto.display(17)
                          .copyWith(color: CocinaColores.tintaTitulo),
                    ),
                    Text(
                      'Quita los de entre partidas.',
                      style: CocinaTexto.ui(
                        tamano: 12,
                        peso: FontWeight.w500,
                        color: CocinaColores.tintaApoyo,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (listo)
              const _Etiqueta('Ya es tuyo')
            else
              Text(
                precio ?? 'Muy pronto',
                style: CocinaTexto.display(14)
                    .copyWith(color: const Color(0xFF7A4A2E)),
              ),
          ],
        ),
      ),
    ),
  );
}

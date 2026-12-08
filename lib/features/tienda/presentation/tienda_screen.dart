import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/widgets/chile_de_oro.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../partida/presentation/textos_partida.dart';
import '../application/tienda_providers.dart';
import '../domain/reglas_tienda.dart';
import '../domain/tienda.dart';

/// Tienda: anuncios que el jugador elige ver (monedas o chiles), chiles de
/// oro y cosas que se compran con dinero, y "Restaurar compras".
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
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Tienda',
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              if (perfil != null) ...[
                PildoraDato(
                  icono: Icons.monetization_on_rounded,
                  texto: formatoMonedas(perfil.monedas),
                ),
                const SizedBox(width: 8),
                PildoraDato(
                  figura: const ChileDeOro(),
                  texto: '${perfil.chiles}',
                ),
              ],
            ],
          ),
          SizedBox(
            height: 20,
            child: estado.mensajeDeError == null
                ? null
                : Text(
                    estado.mensajeDeError!,
                    style: CocinaTexto.ui(
                      peso: FontWeight.w700,
                      color: CocinaColores.amarilloMostaza,
                    ),
                  ),
          ),
          Expanded(
            child: perfil == null
                ? const Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.fromLTRB(40, 4, 40, 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _Seccion(
                            titulo: 'Gratis con un anuncio',
                            children: [
                              for (final premio in const [
                                PremioAnuncio.monedas,
                                PremioAnuncio.chiles,
                              ])
                                _OfertaAnuncio(
                                  perfil: perfil,
                                  premio: premio,
                                  alVer: estado.isLoading
                                      ? null
                                      : () => control.premiarAnuncio(premio),
                                ),
                              Text(
                                'Tú decides cuándo verlos.',
                                style: CocinaTexto.ui(
                                  tamano: 12,
                                  peso: FontWeight.w600,
                                  color: const Color(0xFF6B4A36),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _Seccion(
                            titulo: 'Chiles de oro',
                            children: [
                              GridView.count(
                                crossAxisCount: 2,
                                shrinkWrap: true,
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                                childAspectRatio: 1.7,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  for (final p in const [
                                    Producto.chiles20,
                                    Producto.chiles60,
                                    Producto.chiles130,
                                    Producto.chiles300,
                                  ])
                                    _PaqueteChiles(
                                      producto: p,
                                      precio: precio(p),
                                      alComprar: () => compras.comprar(p),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _Seccion(
                            titulo: 'Extras',
                            children: [
                              _Extra(
                                titulo: 'Paquete Lucha Libre',
                                detalle:
                                    'Pintura jamaica, toldo verde, máscara y cocina cantina',
                                precio: precio(Producto.paqueteLucha),
                                listo: perfil.cosmeticos.contains(
                                  'adorno:mascara',
                                ),
                                alComprar: () =>
                                    compras.comprar(Producto.paqueteLucha),
                              ),
                              _Extra(
                                titulo: 'Quitar anuncios',
                                detalle: 'Los de entre partidas',
                                precio: precio(Producto.sinAnuncios),
                                listo: perfil.sinAnuncios,
                                alComprar: () =>
                                    compras.comprar(Producto.sinAnuncios),
                              ),
                              Center(
                                child: TextButton(
                                  onPressed: () => compras.restaurar(),
                                  child: Text(
                                    'Restaurar compras',
                                    style: CocinaTexto.ui(
                                      tamano: 13,
                                      peso: FontWeight.w700,
                                      color: const Color(0xFF6B4A36),
                                    ).copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Seccion extends StatelessWidget {
  const _Seccion({required this.titulo, required this.children});

  final String titulo;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
    decoration: BoxDecoration(
      color: CocinaColores.cremaTortilla,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
      boxShadow: const [
        BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 3),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(titulo, style: CocinaTexto.display(18)),
        const SizedBox(height: 6),
        for (final c in children)
          Padding(padding: const EdgeInsets.only(bottom: 8), child: c),
      ],
    ),
  );
}

class _OfertaAnuncio extends StatelessWidget {
  const _OfertaAnuncio({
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
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 6, 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Row(
        children: [
          if (chiles)
            const ChileDeOro(tam: 26)
          else
            const Icon(
              Icons.monetization_on_rounded,
              color: CocinaColores.amarilloMostaza,
              size: 28,
            ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chiles
                      ? '+${ReglasTienda.chilesPorAnuncio} chiles'
                      : '+${formatoMonedas(ReglasTienda.monedasPorAnuncio)}',
                  style: CocinaTexto.display(16),
                ),
                Text(
                  quedan > 0 ? 'Te quedan $quedan hoy' : 'Vuelve mañana',
                  style: CocinaTexto.ui(tamano: 11, peso: FontWeight.w600),
                ),
              ],
            ),
          ),
          Semantics(
            button: true,
            label: 'Ver anuncio',
            child: GestureDetector(
              onTap: quedan > 0 ? alVer : null,
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: quedan > 0 && alVer != null
                      ? CocinaColores.turquesaTalavera
                      : CocinaColores.deshabilitado,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.play_arrow_rounded, color: Colors.white),
                    TextoContorno('Ver', tamano: 14),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PaqueteChiles extends StatelessWidget {
  const _PaqueteChiles({
    required this.producto,
    required this.precio,
    required this.alComprar,
  });

  final Producto producto;
  final String? precio;
  final VoidCallback alComprar;

  @override
  Widget build(BuildContext context) {
    final disponible = precio != null;
    return Semantics(
      button: true,
      label: '${producto.chiles} chiles de oro, ${precio ?? 'no disponible'}',
      child: GestureDetector(
        onTap: disponible ? alComprar : null,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const ChileDeOro(tam: 20),
                  const SizedBox(width: 3),
                  Text('${producto.chiles}', style: CocinaTexto.display(18)),
                ],
              ),
              Text(
                precio ?? 'Muy pronto',
                style: CocinaTexto.ui(
                  tamano: 12,
                  peso: FontWeight.w700,
                  color: disponible
                      ? const Color(0xFF3E8A1E)
                      : const Color(0xFF8A7A6A),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Extra extends StatelessWidget {
  const _Extra({
    required this.titulo,
    required this.detalle,
    required this.precio,
    required this.listo,
    required this.alComprar,
  });

  final String titulo;
  final String detalle;
  final String? precio;
  final bool listo;
  final VoidCallback alComprar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 6, 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: CocinaTexto.display(15)),
                Text(
                  detalle,
                  maxLines: 2,
                  style: CocinaTexto.ui(tamano: 11, peso: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          if (listo)
            const Icon(
              Icons.check_circle_rounded,
              color: CocinaColores.verdeAguacate,
              size: 30,
            )
          else
            Semantics(
              button: true,
              label: 'Comprar $titulo',
              child: GestureDetector(
                onTap: precio == null ? null : alComprar,
                child: Container(
                  height: 36,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: precio == null
                        ? CocinaColores.deshabilitado
                        : CocinaColores.verdeAguacate,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: CocinaColores.tintaMole,
                      width: 2.5,
                    ),
                  ),
                  child: TextoContorno(precio ?? 'Pronto', tamano: 13),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

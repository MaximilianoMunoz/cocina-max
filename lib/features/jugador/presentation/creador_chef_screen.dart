import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_chef.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../application/perfil_providers.dart';
import '../domain/apariencia_chef.dart';

enum _Pestana {
  piel('Piel'),
  pelo('Pelo'),
  gorro('Gorro'),
  mandil('Mandil'),
  extras('Extras');

  const _Pestana(this.nombre);

  final String nombre;
}

/// Creador de chef, frente al espejo: piel, pelo, gorro, mandil, extras y
/// nombre.
class CreadorChefScreen extends ConsumerStatefulWidget {
  const CreadorChefScreen({super.key});

  @override
  ConsumerState<CreadorChefScreen> createState() => _CreadorChefScreenState();
}

class _CreadorChefScreenState extends ConsumerState<CreadorChefScreen> {
  // Borrador local hasta que se toca "¡Listo!"; ahí se guarda en el perfil.
  AparienciaChef? _borrador;
  final _nombre = TextEditingController();
  final _azar = math.Random();

  /// El campo se mueve de lugar cuando sale el teclado: con la llave no
  /// pierde lo escrito ni el foco.
  final _llaveCampo = GlobalKey();
  _Pestana _pestana = _Pestana.piel;

  static const _pieles = [
    0xFFF3CBA5,
    0xFFE0AC80,
    0xFFC98B5E,
    0xFF8D5A3B,
    0xFF5E3720,
  ];
  static const _pelos = [
    0xFF1E120B,
    0xFF2B1A12,
    0xFF8A4B22,
    0xFFE7C46A,
    0xFFE4157A,
    0xFFCFCFCF,
  ];
  static const _mandiles = [
    0xFF17B2A6,
    0xFFE4157A,
    0xFFFF8A1F,
    0xFF6A2C8F,
    0xFFE8412C,
    0xFF6CBF3A,
  ];

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  Future<void> _guardar(AparienciaChef a) async {
    final ok = await ref
        .read(progresoControllerProvider.notifier)
        .guardarChef(apariencia: a, nombre: _nombre.text);
    if (ok && mounted) const InicioRoute().go(context);
  }

  T _uno<T>(List<T> de) => de[_azar.nextInt(de.length)];

  AparienciaChef _sorpresa() => AparienciaChef(
    piel: _uno(_pieles),
    pelo: _uno(PeloChef.values),
    colorPelo: _uno(_pelos),
    gorro: _uno(GorroChef.values),
    mandil: _uno(_mandiles),
    estampado: _uno(EstampadoMandil.values),
    accesorio: _uno(AccesorioChef.values),
  );

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilProvider).value;
    final guardando = ref.watch(progresoControllerProvider);
    if (perfil != null && _borrador == null) {
      _borrador = perfil.apariencia;
      _nombre.text = perfil.nombre;
    }
    final a = _borrador ?? const AparienciaChef();
    void cambiar(AparienciaChef nueva) => setState(() => _borrador = nueva);

    final campo = Semantics(
      label: 'Nombre de tu chef',
      child: TextField(
        key: _llaveCampo,
        controller: _nombre,
        maxLength: 12,
        style: CocinaTexto.display(20)
            .copyWith(color: CocinaColores.tintaTitulo),
        textInputAction: TextInputAction.done,
        decoration: decoracionCampo(pista: 'Lupita'),
      ),
    );

    // Con el teclado abierto (en horizontal tapa más de la mitad), todo se
    // compacta arriba: el chef chiquito, el campo y "Listo".
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      return FondoMenu(
        lugar: Lugar.vestidor,
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AvatarChef(apariencia: a, tam: 70),
              const SizedBox(width: 14),
              Expanded(
                child: Papel(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Letrero('Nombre de tu chef'),
                      const SizedBox(height: 4),
                      campo,
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              BotonCaramelo(
                texto: 'Listo',
                alto: 48,
                ancho: 110,
                alPresionar: () => FocusScope.of(context).unfocus(),
              ),
            ],
          ),
        ),
      );
    }

    return FondoMenu(
      lugar: Lugar.vestidor,
      adornos: [_FrenteAlEspejo(apariencia: a)],
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Arma tu chef',
            aviso: guardando.mensajeDeError,
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              BotonCaramelo(
                texto: '¡Listo!',
                alto: 44,
                ancho: 128,
                radio: 16,
                tamanoTexto: 21,
                alPresionar: guardando.isLoading ? null : () => _guardar(a),
              ),
            ],
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: 488,
                height: 296,
                child: Papel(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          for (final p in _Pestana.values) ...[
                            if (p != _Pestana.values.first)
                              const SizedBox(width: 6),
                            Expanded(
                              child: _Lengueta(
                                texto: p.nombre,
                                activa: _pestana == p,
                                alTocar: () => setState(() => _pestana = p),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 74,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: _opciones(a, cambiar),
                        ),
                      ),
                      const Spacer(),
                      const RayaPapel(),
                      const Spacer(),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const _Letrero('Nombre de tu chef'),
                                const SizedBox(height: 3),
                                campo,
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          BotonCaramelo(
                            texto: 'Sorpréndeme',
                            tonos: Tonos.talavera,
                            alto: 42,
                            radio: 14,
                            tamanoTexto: 17,
                            icono: const IconoJuego(Icono.dado, tam: 24),
                            alPresionar: () => cambiar(_sorpresa()),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const _Letrero('Ya armados'),
                          const SizedBox(width: 4),
                          for (final e in AparienciaChef.ejemplos.entries)
                            Expanded(
                              child: Presionable(
                                etiqueta: 'Usar a ${e.key}',
                                elegido: e.value == a,
                                alPresionar: () {
                                  _nombre.text = e.key;
                                  cambiar(e.value);
                                },
                                builder: (context, hundido) => Transform.scale(
                                  scale: hundido ? .92 : 1,
                                  child: Center(
                                    child: AvatarChef(
                                      apariencia: e.value,
                                      tam: 44,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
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

  /// Lo que se puede escoger en la parte abierta, ya puesto en tu chef.
  List<Widget> _opciones(
    AparienciaChef a,
    void Function(AparienciaChef) cambiar,
  ) {
    List<Widget> fila(List<(String, AparienciaChef)> variantes) => [
      for (final (i, (nombre, v)) in variantes.indexed) ...[
        if (i > 0) const SizedBox(width: 8),
        Expanded(
          child: OpcionChef(
            etiqueta: nombre,
            apariencia: v,
            elegida: v == a,
            soloMandil: _pestana == _Pestana.mandil,
            alTocar: () => cambiar(v),
          ),
        ),
      ],
    ];
    return switch (_pestana) {
      _Pestana.piel => fila([
        for (final (i, c) in _pieles.indexed)
          ('Tono de piel ${i + 1}', a.copyWith(piel: c)),
      ]),
      _Pestana.pelo => [
        ...fila([
          for (final p in PeloChef.values)
            (
              switch (p) {
                PeloChef.corto => 'Corto',
                PeloChef.chongo => 'Chongo',
                PeloChef.rizado => 'Rizado',
                PeloChef.largo => 'Largo',
                PeloChef.rapado => 'Rapado',
              },
              a.copyWith(pelo: p),
            ),
        ]),
        const SizedBox(width: 10),
        Muestras(
          colores: _pelos,
          actual: a.colorPelo,
          que: 'Color de pelo',
          alElegir: (c) => cambiar(a.copyWith(colorPelo: c)),
        ),
      ],
      _Pestana.gorro => fila([
        for (final g in GorroChef.values)
          (
            switch (g) {
              GorroChef.alto => 'Gorro de chef',
              GorroChef.bandana => 'Pañoleta',
              GorroChef.gorra => 'Gorra',
              GorroChef.ninguno => 'Sin gorro',
            },
            a.copyWith(gorro: g),
          ),
      ]),
      _Pestana.mandil => [
        ...fila([
          for (final e in EstampadoMandil.values)
            (
              switch (e) {
                EstampadoMandil.liso => 'Liso',
                EstampadoMandil.rayas => 'Rayas',
                EstampadoMandil.talavera => 'Talavera',
              },
              a.copyWith(estampado: e),
            ),
        ]),
        const SizedBox(width: 14),
        Muestras(
          colores: _mandiles,
          actual: a.mandil,
          que: 'Color del mandil',
          alElegir: (c) => cambiar(a.copyWith(mandil: c)),
        ),
      ],
      _Pestana.extras => fila([
        for (final x in AccesorioChef.values)
          (
            switch (x) {
              AccesorioChef.ninguno => 'Nada',
              AccesorioChef.bigote => 'Bigote',
              AccesorioChef.lentes => 'Lentes',
              AccesorioChef.paliacate => 'Paliacate',
            },
            a.copyWith(accesorio: x),
          ),
      ]),
    };
  }
}

class _Letrero extends StatelessWidget {
  const _Letrero(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Text(
    texto,
    style: CocinaTexto.ui(
      tamano: 12.5,
      peso: FontWeight.w700,
      color: CocinaColores.tintaApoyo,
    ),
  );
}

/// El espejo con focos y tu chef enfrente, saludando.
class _FrenteAlEspejo extends StatelessWidget {
  const _FrenteAlEspejo({required this.apariencia});

  final AparienciaChef apariencia;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      // El espacio a la izquierda del panel; en pantallas altas crece.
      final margen = margenDe(context);
      final libre = c.maxWidth - margen - 488;
      final e = math.min(libre / 316, (c.maxHeight - 60) / 330);
      final centro = libre / 2 + 8;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: centro - 132 * e,
            bottom: 42 * e,
            child: SvgPicture.string(
              svgEspejo,
              width: 264 * e,
              height: 290 * e,
            ),
          ),
          Positioned(
            left: centro - anchoChef * 1.62 * e / 2,
            bottom: 60 - (altoChef - 170) * 1.62 * e,
            child: ChefFigura(
              apariencia: apariencia,
              alto: altoChef * 1.62 * e,
            ),
          ),
        ],
      );
    },
  );
}

/// Pestaña del creador: dorada la que está abierta.
class _Lengueta extends StatelessWidget {
  const _Lengueta({
    required this.texto,
    required this.activa,
    required this.alTocar,
  });

  final String texto;
  final bool activa;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: alTocar,
    etiqueta: texto,
    elegido: activa,
    builder: (context, hundido) => SizedBox(
      height: 36,
      child: activa
          ? Relieve(
              tonos: Tonos.oro,
              radio: 12,
              child: Center(
                child: TextoRelieve(texto, tonos: Tonos.oro, tamano: 16),
              ),
            )
          : DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xFFEAD3AE),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  texto,
                  style: CocinaTexto.display(16)
                      .copyWith(color: const Color(0xFF7A4A2E)),
                ),
              ),
            ),
    ),
  );
}

/// Una opción puesta en tu chef; la elegida va en verde.
class OpcionChef extends StatelessWidget {
  const OpcionChef({
    super.key,
    required this.etiqueta,
    required this.apariencia,
    required this.elegida,
    required this.alTocar,
    this.soloMandil = false,
  });

  final String etiqueta;
  final AparienciaChef apariencia;
  final bool elegida;
  final VoidCallback alTocar;

  /// Enseña el mandil en lugar de la cara.
  final bool soloMandil;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: alTocar,
    etiqueta: etiqueta,
    elegido: elegida,
    builder: (context, hundido) => Transform.scale(
      scale: hundido ? .95 : 1,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: elegida ? const Color(0xFFE6F8D3) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: elegida ? const Color(0xFF3F8A1B) : const Color(0xFFC9A06A),
            width: elegida ? 3 : 2,
          ),
        ),
        child: Center(
          child: soloMandil
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: SvgPicture.string(svgMandilChef(apariencia)),
                )
              : FittedBox(child: AvatarChef(apariencia: apariencia, tam: 56)),
        ),
      ),
    ),
  );
}

/// Colores en dos filas.
class Muestras extends StatelessWidget {
  const Muestras({
    super.key,
    required this.colores,
    required this.actual,
    required this.que,
    required this.alElegir,
  });

  final List<int> colores;
  final int actual;
  final String que;
  final void Function(int) alElegir;

  static const _tam = 37.0;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: _tam * (colores.length / 2).ceil(),
    child: Wrap(
      children: [
        for (final (i, c) in colores.indexed)
          Presionable(
            etiqueta: '$que ${i + 1}',
            elegido: c == actual,
            alPresionar: () => alElegir(c),
            builder: (context, hundido) => Container(
              width: _tam - 6,
              height: _tam - 6,
              margin: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Color(c),
                shape: BoxShape.circle,
                border: Border.all(
                  color: c == actual
                      ? const Color(0xFF3F8A1B)
                      : const Color(0xFFC9A06A),
                  width: c == actual ? 4 : 2,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

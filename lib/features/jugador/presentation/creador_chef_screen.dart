import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/panel_madera.dart';
import '../application/perfil_providers.dart';
import '../domain/apariencia_chef.dart';

enum _Pestana { piel, pelo, gorro, mandil, extras }

/// Creador de chef: piel, pelo, gorro, mandil, accesorio y nombre.
class CreadorChefScreen extends ConsumerStatefulWidget {
  const CreadorChefScreen({super.key});

  @override
  ConsumerState<CreadorChefScreen> createState() => _CreadorChefScreenState();
}

class _CreadorChefScreenState extends ConsumerState<CreadorChefScreen> {
  // Borrador local hasta que se toca "¡Listo!"; ahí se guarda en el perfil.
  AparienciaChef? _borrador;
  final _nombre = TextEditingController();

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

    final campo = TextField(
      key: _llaveCampo,
      controller: _nombre,
      maxLength: 12,
      textAlign: TextAlign.center,
      style: CocinaTexto.display(20),
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        labelText: 'Nombre de tu chef',
        counterText: '',
        filled: true,
        fillColor: CocinaColores.cremaTortilla,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: CocinaColores.tintaMole,
            width: 3,
          ),
        ),
      ),
    );

    // Con el teclado abierto (en horizontal tapa más de la mitad), todo se
    // compacta arriba: el chef chiquito, el campo y "Listo".
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      return FondoMenu(
        calle: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(40, 8, 40, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ChefFigura(apariencia: a, alto: 70),
              const SizedBox(width: 12),
              Expanded(child: campo),
              const SizedBox(width: 12),
              BotonCaramelo(
                texto: 'Listo',
                alto: 46,
                tamanoTexto: 18,
                alPresionar: () => FocusScope.of(context).unfocus(),
              ),
            ],
          ),
        ),
      );
    }

    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Arma tu chef',
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              BotonCaramelo(
                texto: '¡Listo, a cocinar!',
                alto: 46,
                tamanoTexto: 18,
                alPresionar: guardando.isLoading ? null : () => _guardar(a),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(40, 10, 40, 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 250,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ChefFigura(apariencia: a, alto: 200),
                        const SizedBox(height: 8),
                        SizedBox(width: 220, child: campo),
                        if (guardando.mensajeDeError != null)
                          Text(
                            guardando.mensajeDeError!,
                            style: CocinaTexto.ui(
                              color: CocinaColores.cremaTortilla,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: PanelMadera(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              for (final p in _Pestana.values)
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 2,
                                    ),
                                    child: ChipOpcion(
                                      texto: switch (p) {
                                        _Pestana.piel => 'Piel',
                                        _Pestana.pelo => 'Pelo',
                                        _Pestana.gorro => 'Gorro',
                                        _Pestana.mandil => 'Mandil',
                                        _Pestana.extras => 'Extras',
                                      },
                                      elegido: _pestana == p,
                                      alTocar: () =>
                                          setState(() => _pestana = p),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ...switch (_pestana) {
                            _Pestana.piel => [
                              Muestras(
                                colores: _pieles,
                                actual: a.piel,
                                alElegir: (c) => cambiar(a.copyWith(piel: c)),
                              ),
                            ],
                            _Pestana.pelo => [
                              Opciones(
                                opciones: {
                                  for (final p in PeloChef.values) p.name: p,
                                },
                                actual: a.pelo,
                                alElegir: (p) => cambiar(a.copyWith(pelo: p)),
                              ),
                              const SizedBox(height: 8),
                              Muestras(
                                colores: _pelos,
                                actual: a.colorPelo,
                                alElegir: (c) =>
                                    cambiar(a.copyWith(colorPelo: c)),
                              ),
                            ],
                            _Pestana.gorro => [
                              Opciones(
                                opciones: {
                                  for (final g in GorroChef.values) g.name: g,
                                },
                                actual: a.gorro,
                                alElegir: (g) => cambiar(a.copyWith(gorro: g)),
                              ),
                            ],
                            _Pestana.mandil => [
                              Opciones(
                                opciones: {
                                  for (final e in EstampadoMandil.values)
                                    e.name: e,
                                },
                                actual: a.estampado,
                                alElegir: (e) =>
                                    cambiar(a.copyWith(estampado: e)),
                              ),
                              const SizedBox(height: 8),
                              Muestras(
                                colores: _mandiles,
                                actual: a.mandil,
                                alElegir: (c) => cambiar(a.copyWith(mandil: c)),
                              ),
                            ],
                            _Pestana.extras => [
                              Opciones(
                                opciones: {
                                  for (final x in AccesorioChef.values)
                                    x.name: x,
                                },
                                actual: a.accesorio,
                                alElegir: (x) =>
                                    cambiar(a.copyWith(accesorio: x)),
                              ),
                            ],
                          },
                          const SizedBox(height: 12),
                          Text(
                            'Combinaciones de ejemplo',
                            style: CocinaTexto.ui(
                              tamano: 12,
                              peso: FontWeight.w700,
                              color: const Color(0xFF8A5A3C),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              for (final e in AparienciaChef.ejemplos.entries)
                                Flexible(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Semantics(
                                      button: true,
                                      label: e.key,
                                      child: GestureDetector(
                                        onTap: () {
                                          _nombre.text = e.key;
                                          cambiar(e.value);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(2),
                                          child: AvatarChef(
                                            apariencia: e.value,
                                            tam: 52,
                                          ),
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChipOpcion extends StatelessWidget {
  const ChipOpcion({
    super.key,
    required this.texto,
    required this.elegido,
    required this.alTocar,
  });

  final String texto;
  final bool elegido;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: elegido,
      child: GestureDetector(
        onTap: alTocar,
        child: Container(
          height: 40,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: elegido ? CocinaColores.rojoJitomate : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
          ),
          child: Text(
            _bonito(texto),
            style: CocinaTexto.ui(
              tamano: 13,
              peso: FontWeight.w700,
              color: elegido ? Colors.white : CocinaColores.tintaMole,
            ),
          ),
        ),
      ),
    );
  }

  static String _bonito(String nombre) => switch (nombre) {
    'alto' => 'Gorro alto',
    'ninguno' => 'Nada',
    'paliacate' => 'Paliacate',
    _ => nombre[0].toUpperCase() + nombre.substring(1),
  };
}

class Opciones<T> extends StatelessWidget {
  const Opciones({
    super.key,
    required this.opciones,
    required this.actual,
    required this.alElegir,
  });

  final Map<String, T> opciones;
  final T actual;
  final void Function(T) alElegir;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final e in opciones.entries)
          SizedBox(
            width: 96,
            child: ChipOpcion(
              texto: e.key,
              elegido: e.value == actual,
              alTocar: () => alElegir(e.value),
            ),
          ),
      ],
    );
  }
}

class Muestras extends StatelessWidget {
  const Muestras({
    super.key,
    required this.colores,
    required this.actual,
    required this.alElegir,
  });

  final List<int> colores;
  final int actual;
  final void Function(int) alElegir;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      children: [
        for (final c in colores)
          Semantics(
            button: true,
            selected: c == actual,
            label: 'Color',
            child: GestureDetector(
              onTap: () => alElegir(c),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Color(c),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CocinaColores.tintaMole,
                    width: 2.5,
                  ),
                  boxShadow: [
                    if (c == actual)
                      const BoxShadow(
                        color: CocinaColores.cremaTortilla,
                        spreadRadius: 3,
                      ),
                    if (c == actual)
                      const BoxShadow(
                        color: CocinaColores.tintaMole,
                        spreadRadius: 6,
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

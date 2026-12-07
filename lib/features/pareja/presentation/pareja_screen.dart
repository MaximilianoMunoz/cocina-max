import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/panel_madera.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../application/sala_providers.dart';
import '../domain/sala.dart';

/// En pareja: crear una sala (cooperativo o versus) o unirse con código.
class ParejaScreen extends ConsumerStatefulWidget {
  const ParejaScreen({super.key});

  @override
  ConsumerState<ParejaScreen> createState() => _ParejaScreenState();
}

class _ParejaScreenState extends ConsumerState<ParejaScreen> {
  // Lo que se va escribiendo y eligiendo en esta pantalla.
  ModoPareja _modo = ModoPareja.coop;
  String _codigo = '';

  Future<void> _crear() async {
    final codigo = await ref.read(salaControllerProvider.notifier).crear(_modo);
    if (codigo != null && mounted) SalaRoute(codigo: codigo).go(context);
  }

  Future<void> _unirse() async {
    final ok = await ref.read(salaControllerProvider.notifier).unirse(_codigo);
    if (ok && mounted) SalaRoute(codigo: _codigo).go(context);
  }

  @override
  Widget build(BuildContext context) {
    final estado = ref.watch(salaControllerProvider);
    return FondoMenu(
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'En pareja',
            alVolver: () => const InicioRoute().go(context),
          ),
          if (estado.mensajeDeError != null)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              decoration: BoxDecoration(
                color: CocinaColores.rojoJitomate,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                estado.mensajeDeError!,
                style: CocinaTexto.ui(
                  peso: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(40, 26, 40, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: PanelMadera(
                      titulo: 'Crear sala',
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              for (final m in ModoPareja.values)
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: TarjetaModoPareja(
                                      modo: m,
                                      elegido: _modo == m,
                                      alTocar: () => setState(() => _modo = m),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          BotonCaramelo(
                            texto: 'Crear sala',
                            color: CocinaColores.rojoJitomate,
                            alPresionar: estado.isLoading ? null : _crear,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: PanelMadera(
                      titulo: 'Unirme',
                      colorListon: CocinaColores.moradoJamaica,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CasillasCodigo(codigo: _codigo),
                          const SizedBox(height: 6),
                          TecladoCodigo(
                            alTeclear: (letra) => setState(() {
                              if (_codigo.length < 5) _codigo += letra;
                            }),
                            alBorrar: () => setState(() {
                              if (_codigo.isNotEmpty) {
                                _codigo = _codigo.substring(
                                  0,
                                  _codigo.length - 1,
                                );
                              }
                            }),
                          ),
                          const SizedBox(height: 4),
                          BotonCaramelo(
                            texto: '¡Unirme!',
                            alto: 48,
                            tamanoTexto: 20,
                            alPresionar:
                                _codigo.length == 5 && !estado.isLoading
                                ? _unirse
                                : null,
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

class TarjetaModoPareja extends StatelessWidget {
  const TarjetaModoPareja({
    super.key,
    required this.modo,
    required this.elegido,
    required this.alTocar,
  });

  final ModoPareja modo;
  final bool elegido;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final coop = modo == ModoPareja.coop;
    return Semantics(
      button: true,
      selected: elegido,
      child: GestureDetector(
        onTap: alTocar,
        child: Container(
          height: 118,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: coop
                ? CocinaColores.turquesaTalavera
                : CocinaColores.rosaMexicano,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: CocinaColores.tintaMole, width: 3),
            boxShadow: [
              if (elegido)
                const BoxShadow(
                  color: CocinaColores.amarilloMostaza,
                  spreadRadius: 4,
                ),
              const BoxShadow(
                color: CocinaColores.tintaMole,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                coop ? Icons.favorite_rounded : Icons.sports_mma_rounded,
                color: CocinaColores.cremaTortilla,
                size: 30,
              ),
              TextoContorno(coop ? 'Cooperativo' : 'Versus', tamano: 20),
              Text(
                coop
                    ? 'Misma cocina, cada quien en su cel.'
                    : 'Mismos clientes, gana quien junte más.',
                textAlign: TextAlign.center,
                style: CocinaTexto.ui(
                  tamano: 11,
                  color: CocinaColores.cremaTortilla,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CasillasCodigo extends StatelessWidget {
  const CasillasCodigo({super.key, required this.codigo, this.tam = 40});

  final String codigo;
  final double tam;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Código: ${codigo.split('').join(' ')}',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < 5; i++)
            Container(
              width: tam,
              height: tam * 1.2,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: i < codigo.length
                    ? Colors.white
                    : const Color(0xFFF2DDB0),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: CocinaColores.tintaMole, width: 3),
              ),
              child: Text(
                i < codigo.length ? codigo[i] : '',
                style: CocinaTexto.display(tam * .7)
                    .copyWith(color: CocinaColores.moradoJamaica),
              ),
            ),
        ],
      ),
    );
  }
}

class TecladoCodigo extends StatelessWidget {
  const TecladoCodigo({
    super.key,
    required this.alTeclear,
    required this.alBorrar,
  });

  final void Function(String) alTeclear;
  final VoidCallback alBorrar;

  @override
  Widget build(BuildContext context) {
    // Sin espacio entre teclas: cada una ya trae su margen tocable.
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        for (final letra in alfabetoCodigo.split(''))
          Tecla(texto: letra, alTocar: () => alTeclear(letra)),
        Tecla(
          texto: 'Borrar',
          icono: Icons.backspace_rounded,
          ancho: 60,
          alTocar: alBorrar,
        ),
      ],
    );
  }
}

class Tecla extends StatelessWidget {
  const Tecla({
    super.key,
    required this.texto,
    required this.alTocar,
    this.ancho = 30,
    this.icono,
  });

  final String texto;
  final VoidCallback alTocar;
  final double ancho;

  /// Si tiene ícono, se dibuja el ícono y [texto] queda como etiqueta.
  final IconData? icono;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: texto,
      child: GestureDetector(
        onTap: alTocar,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          // El margen también cuenta para el toque.
          padding: const EdgeInsets.all(2),
          child: Container(
            width: ancho,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: CocinaColores.tintaMole, width: 2),
              boxShadow: const [
                BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 2)),
              ],
            ),
            child: ExcludeSemantics(
              child: icono == null
                  ? Text(texto, style: CocinaTexto.display(15))
                  : Icon(icono, size: 18, color: CocinaColores.tintaMole),
            ),
          ),
        ),
      ),
    );
  }
}

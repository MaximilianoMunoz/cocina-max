import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/svg_chef.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../application/sala_providers.dart';
import '../domain/sala.dart';

const _alto = 300.0;

/// En pareja, en la plaza de noche: crear una sala (cooperativo o versus) o
/// entrar con el código de alguien.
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
    final faltan = largoCodigo - _codigo.length;
    return FondoMenu(
      lugar: Lugar.plazaNoche,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'En pareja',
            aviso: estado.mensajeDeError,
            alVolver: () => const InicioRoute().go(context),
          ),
          Expanded(
            child: Center(
              child: SizedBox(
                height: _alto,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Papel(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const _Titulo('Crea una sala'),
                            const SizedBox(height: 11),
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (final m in ModoPareja.values) ...[
                                    if (m != ModoPareja.values.first)
                                      const SizedBox(width: 15),
                                    Expanded(
                                      child: TarjetaModoPareja(
                                        modo: m,
                                        elegido: _modo == m,
                                        alTocar: () =>
                                            setState(() => _modo = m),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(height: 15),
                            BotonCaramelo(
                              texto: 'Crear sala',
                              alto: 48,
                              tamanoTexto: 23,
                              alPresionar: estado.isLoading ? null : _crear,
                            ),
                            const SizedBox(height: 4),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Papel(
                        padding: const EdgeInsets.fromLTRB(10, 12, 10, 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(left: 4),
                              child: _Titulo('O entra con su código'),
                            ),
                            const Spacer(),
                            CasillasCodigo(codigo: _codigo),
                            const Spacer(),
                            TecladoCodigo(
                              alTeclear: (letra) => setState(() {
                                if (_codigo.length < largoCodigo) {
                                  _codigo += letra;
                                }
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
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
                              child: BotonCaramelo(
                                texto: switch (faltan) {
                                  0 => 'Entrar',
                                  1 => 'Falta 1 letra',
                                  _ => 'Faltan $faltan letras',
                                },
                                alto: 40,
                                radio: 14,
                                tamanoTexto: faltan == 0 ? 21 : 17,
                                alPresionar: faltan == 0 && !estado.isLoading
                                    ? _unirse
                                    : null,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Text(
    texto,
    style: CocinaTexto.display(19).copyWith(color: CocinaColores.tintaTitulo),
  );
}

/// El color de cada modo.
Tonos tonosDeModo(ModoPareja modo) => switch (modo) {
  ModoPareja.coop => Tonos.talavera,
  ModoPareja.versus => Tonos.rosa,
};

String nombreDeModo(ModoPareja modo) => switch (modo) {
  ModoPareja.coop => 'Cooperativo',
  ModoPareja.versus => 'Versus',
};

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

  static final _duetos = {
    for (final m in ModoPareja.values)
      m: svgDueto(versus: m == ModoPareja.versus),
  };

  @override
  Widget build(BuildContext context) {
    final tonos = tonosDeModo(modo);
    final detalle = switch (modo) {
      ModoPareja.coop => 'Una cocina para los dos',
      ModoPareja.versus => 'Gana quien junte más',
    };
    return Presionable(
      alPresionar: alTocar,
      etiqueta: '${nombreDeModo(modo)}. $detalle',
      elegido: elegido,
      builder: (context, hundido) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            if (elegido)
              const BoxShadow(
                color: Color(0xFFFFE27A),
                spreadRadius: 5,
                offset: Offset(0, 2),
              ),
          ],
        ),
        child: Relieve(
          tonos: tonos,
          radio: 17,
          hundido: hundido,
          child: Column(
            children: [
              const SizedBox(height: 8),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: SvgPicture.string(
                    _duetos[modo]!,
                    alignment: Alignment.bottomCenter,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              TextoRelieve(nombreDeModo(modo), tonos: tonos, tamano: 20),
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 1, 6, 9),
                child: FittedBox(
                  child: Text(
                    detalle,
                    style: CocinaTexto.ui(
                      tamano: 13,
                      peso: FontWeight.w700,
                      color: Colors.white,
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
}

/// Las casillas del código. La que sigue va en dorado; con [enSala] ya está
/// completo y va en morado, para copiarlo.
class CasillasCodigo extends StatelessWidget {
  const CasillasCodigo({super.key, required this.codigo, this.enSala = false});

  final String codigo;
  final bool enSala;

  @override
  Widget build(BuildContext context) {
    const morado = Color(0xFF7431A6);
    return Semantics(
      label: 'Código: ${codigo.split('').join(' ')}',
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < largoCodigo; i++)
            Container(
              width: enSala ? 48 : 46,
              height: enSala ? 54 : 44,
              margin: EdgeInsets.symmetric(horizontal: enSala ? 3.5 : 4),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: enSala
                      ? morado
                      : i == codigo.length
                      ? CocinaColores.amarilloMostaza
                      : CocinaColores.orillaPapel,
                  width: i == codigo.length ? 3 : 2,
                ),
                boxShadow: [
                  if (enSala)
                    const BoxShadow(color: morado, offset: Offset(0, 4)),
                ],
              ),
              child: Text(
                i < codigo.length ? codigo[i] : '',
                style: CocinaTexto.display(enSala ? 33 : 28)
                    .copyWith(color: CocinaColores.moradoNoche),
              ),
            ),
        ],
      ),
    );
  }
}

/// El teclado del código: solo las letras y números que se usan.
class TecladoCodigo extends StatelessWidget {
  const TecladoCodigo({
    super.key,
    required this.alTeclear,
    required this.alBorrar,
  });

  final void Function(String) alTeclear;
  final VoidCallback alBorrar;

  static const _porFila = 9;

  @override
  Widget build(BuildContext context) {
    final letras = alfabetoCodigo.split('');
    return LayoutBuilder(
      builder: (context, c) {
        final ancho = c.maxWidth / _porFila;
        return Column(
          children: [
            for (var i = 0; i < letras.length; i += _porFila)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final letra in letras.skip(i).take(_porFila))
                    Tecla(
                      texto: letra,
                      ancho: ancho,
                      alTocar: () => alTeclear(letra),
                    ),
                  if (i + _porFila >= letras.length)
                    Tecla(
                      texto: 'Borrar',
                      icono: Icono.borrar,
                      ancho: ancho * 2,
                      tonos: Tonos.rojo,
                      alTocar: alBorrar,
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class Tecla extends StatelessWidget {
  const Tecla({
    super.key,
    required this.texto,
    required this.ancho,
    required this.alTocar,
    this.icono,
    this.tonos = Tonos.crema,
  });

  final String texto;
  final double ancho;
  final VoidCallback alTocar;

  /// Si tiene ícono, se dibuja el ícono y [texto] queda como etiqueta.
  final Icono? icono;
  final Tonos tonos;

  @override
  Widget build(BuildContext context) {
    final icono = this.icono;
    return Presionable(
      alPresionar: alTocar,
      etiqueta: texto,
      builder: (context, hundido) => SizedBox(
        width: ancho,
        height: 36,
        // El margen también cuenta para el toque.
        child: Padding(
          padding: const EdgeInsets.fromLTRB(2, 1, 2, 5),
          child: Relieve(
            tonos: tonos,
            radio: 9,
            hundido: hundido,
            child: Center(
              child: icono == null
                  ? Text(
                      texto,
                      style: CocinaTexto.display(17)
                          .copyWith(color: CocinaColores.tintaTitulo),
                    )
                  : IconoJuego(icono, tam: 22),
            ),
          ),
        ),
      ),
    );
  }
}

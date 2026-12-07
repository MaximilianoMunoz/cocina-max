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
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../partida/domain/niveles.dart';
import '../application/sala_providers.dart';
import '../domain/sala.dart';
import 'pareja_screen.dart';

/// Sala de espera: el código para el compa, los dos lugares y "¡Listo!".
class SalaScreen extends ConsumerWidget {
  const SalaScreen({super.key, required this.codigo});

  final String codigo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Cuando el anfitrión arranca, los dos se van a la partida.
    ref.listen(salaProvider(codigo), (_, actual) {
      if (actual.value?.estado == EstadoSala.jugando) {
        PartidaParejaRoute(codigo: codigo).go(context);
      }
    });
    final sala = ref.watch(salaProvider(codigo));
    final uid = ref.watch(miUidProvider);
    final control = ref.read(salaControllerProvider.notifier);
    final operacion = ref.watch(salaControllerProvider);

    void salir() {
      control.salir(codigo);
      const ParejaRoute().go(context);
    }

    return FondoMenu(
      child: Column(
        children: [
          EncabezadoMenu(titulo: 'Sala $codigo', alVolver: salir),
          Expanded(
            child: sala.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text('No se pudo abrir la sala: $e')),
              data: (s) {
                if (s == null || uid == null) {
                  return Center(
                    child: PanelMadera(
                      titulo: 'La sala se cerró',
                      ancho: 340,
                      child: BotonCaramelo(
                        texto: 'Volver',
                        alPresionar: () => const ParejaRoute().go(context),
                      ),
                    ),
                  );
                }
                final yo = s.jugador(uid);
                final compa = s.rivalDe(uid);
                final soyAnfitrion = s.anfitrion == uid;
                return Padding(
                  padding: const EdgeInsets.fromLTRB(40, 6, 40, 8),
                  child: Row(
                    children: [
                      Expanded(child: LugarJugador(jugador: yo, soyYo: true)),
                      SizedBox(
                        width: 330,
                        child: PanelMadera(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Pásale este código a tu compa',
                                style: CocinaTexto.ui(peso: FontWeight.w700),
                              ),
                              const SizedBox(height: 4),
                              CasillasCodigo(codigo: codigo, tam: 42),
                              const SizedBox(height: 8),
                              if (soyAnfitrion)
                                ConfigSala(sala: s)
                              else
                                Text(
                                  '${s.modo == ModoPareja.coop ? 'Cooperativo' : 'Versus'} · '
                                  '${CatalogoNiveles.porId(s.nivelId).colonia} ${CatalogoNiveles.porId(s.nivelId).numero}',
                                  style: CocinaTexto.ui(
                                    tamano: 14,
                                    peso: FontWeight.w700,
                                  ),
                                ),
                              if (operacion.mensajeDeError != null)
                                Text(
                                  operacion.mensajeDeError!,
                                  style: CocinaTexto.ui(
                                    color: CocinaColores.rojoJitomate,
                                  ),
                                ),
                              const SizedBox(height: 8),
                              if (soyAnfitrion && s.todosListos)
                                BotonCaramelo(
                                  texto: '¡A cocinar!',
                                  alPresionar: operacion.isLoading
                                      ? null
                                      : () => control.empezar(codigo),
                                )
                              else
                                BotonCaramelo(
                                  texto: yo?.listo ?? false
                                      ? 'Ya no estoy listo'
                                      : '¡Listo!',
                                  color: yo?.listo ?? false
                                      ? CocinaColores.deshabilitado
                                      : CocinaColores.amarilloMostaza,
                                  alPresionar: () => control.listo(
                                    codigo,
                                    listo: !(yo?.listo ?? false),
                                  ),
                                ),
                              if (soyAnfitrion && !s.todosListos)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    'Cuando los dos estén listos, tú arrancas.',
                                    style: CocinaTexto.ui(
                                      tamano: 12,
                                      color: const Color(0xFF6B4A36),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: LugarJugador(jugador: compa, soyYo: false),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class LugarJugador extends StatelessWidget {
  const LugarJugador({super.key, required this.jugador, required this.soyYo});

  final JugadorSala? jugador;
  final bool soyYo;

  @override
  Widget build(BuildContext context) {
    final j = jugador;
    if (j == null) {
      return const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: CocinaColores.rosaMexicano),
          SizedBox(height: 10),
          TextoContorno('Esperando a tu compa…', tamano: 18),
        ],
      );
    }
    final color = j.numero == 2
        ? CocinaColores.rosaMexicano
        : CocinaColores.turquesaTalavera;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextoContorno(j.nombre, tamano: 22),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: CocinaColores.tintaMole, width: 2),
          ),
          child: Text(
            soyYo
                ? 'Tú · jugador ${j.numero}'
                : 'Tu compa · jugador ${j.numero}',
            style: CocinaTexto.ui(
              tamano: 11,
              peso: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        ChefFigura(apariencia: j.apariencia, jugador: j.numero, alto: 150),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
          decoration: BoxDecoration(
            color: !j.conectado
                ? CocinaColores.naranjaPapaya
                : j.listo
                ? CocinaColores.verdeAguacate
                : CocinaColores.deshabilitado,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
          ),
          child: TextoContorno(
            !j.conectado
                ? 'Reconectando…'
                : j.listo
                ? '¡Listo!'
                : 'Eligiendo…',
            tamano: 15,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

/// El anfitrión elige el modo y el nivel (de los que ya abrió).
class ConfigSala extends ConsumerWidget {
  const ConfigSala({super.key, required this.sala});

  final Sala sala;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilProvider).value;
    final niveles = CatalogoNiveles.todos
        .where((n) => perfil == null || ReglasProgreso.desbloqueado(perfil, n))
        .toList();
    final control = ref.read(salaControllerProvider.notifier);
    return Column(
      children: [
        SegmentedButton<ModoPareja>(
          segments: const [
            ButtonSegment(value: ModoPareja.coop, label: Text('Cooperativo')),
            ButtonSegment(value: ModoPareja.versus, label: Text('Versus')),
          ],
          selected: {sala.modo},
          onSelectionChanged: (s) => control.configurar(
            sala.codigo,
            modo: s.first,
            nivelId: sala.nivelId,
          ),
        ),
        const SizedBox(height: 6),
        DropdownButton<String>(
          value: niveles.any((n) => n.id == sala.nivelId) ? sala.nivelId : null,
          hint: const Text('Nivel'),
          items: [
            for (final n in niveles)
              DropdownMenuItem(
                value: n.id,
                child: Text(
                  '${n.colonia} · ${n.numero}${n.esEvento ? ' (fiesta)' : ''}',
                ),
              ),
          ],
          onChanged: (id) {
            if (id != null) {
              control.configurar(sala.codigo, modo: sala.modo, nivelId: id);
            }
          },
        ),
      ],
    );
  }
}

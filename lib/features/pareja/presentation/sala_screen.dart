import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
import '../../../shared/presentation/widgets/dialogo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/apariencia_chef.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../application/sala_providers.dart';
import '../domain/sala.dart';
import 'pareja_screen.dart';

/// Sala de espera: el código para el compa, los dos chefs en su tarima, a
/// qué van a jugar y "¡Estoy listo!".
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
    final operacion = ref.watch(salaControllerProvider);

    void salir() {
      ref.read(salaControllerProvider.notifier).salir(codigo);
      const ParejaRoute().go(context);
    }

    return FondoMenu(
      lugar: Lugar.plazaNoche,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Sala de espera',
            aviso: operacion.mensajeDeError,
            alVolver: salir,
          ),
          Expanded(
            child: sala.when(
              loading: () => const Center(
                child: CircularProgressIndicator(
                  color: CocinaColores.orillaDorada,
                ),
              ),
              error: (_, _) => const _SalaCerrada('No se pudo abrir la sala'),
              data: (s) => s == null || uid == null
                  ? const _SalaCerrada('La sala se cerró')
                  : Row(
                      children: [
                        Expanded(
                          child: LugarJugador(
                            jugador: s.jugador(uid),
                            numero: s.jugador(uid)?.numero ?? 1,
                          ),
                        ),
                        SizedBox(
                          width: 320,
                          child: _Mesa(sala: s, uid: uid),
                        ),
                        Expanded(
                          child: LugarJugador(
                            jugador: s.rivalDe(uid),
                            numero: s.anfitrion == uid ? 2 : 1,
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

class _SalaCerrada extends StatelessWidget {
  const _SalaCerrada(this.titulo);

  final String titulo;

  @override
  Widget build(BuildContext context) => Center(
    child: PanelMadera(
      titulo: titulo,
      ancho: 340,
      child: BotonCaramelo(
        texto: 'Volver',
        alPresionar: () => const ParejaRoute().go(context),
      ),
    ),
  );
}

/// Lo de en medio: el código, a qué se juega y el botón.
class _Mesa extends ConsumerWidget {
  const _Mesa({required this.sala, required this.uid});

  final Sala sala;
  final String uid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final control = ref.read(salaControllerProvider.notifier);
    final ocupado = ref.watch(salaControllerProvider).isLoading;
    final soyAnfitrion = sala.anfitrion == uid;
    final listo = sala.jugador(uid)?.listo ?? false;
    final arranca = soyAnfitrion && sala.todosListos;
    final nota = arranca
        ? '¡Ya están los dos!'
        : !sala.llena
        ? 'Tócalo para copiarlo.'
        : soyAnfitrion
        ? 'Cuando los dos estén listos, tú arrancas.'
        : listo
        ? 'Ya mero: arranca quien hizo la sala.'
        : 'Escoge quien hizo la sala.';
    final apoyo = CocinaTexto.ui(
      tamano: 13,
      peso: FontWeight.w700,
      color: CocinaColores.tintaApoyo,
    );
    return Center(
      child: Papel(
        radio: 22,
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Pásale este código',
              textAlign: TextAlign.center,
              style: apoyo.copyWith(fontSize: 14),
            ),
            const SizedBox(height: 6),
            Presionable(
              etiqueta: 'Copiar el código ${sala.codigo.split('').join(' ')}',
              alPresionar: () {
                Clipboard.setData(ClipboardData(text: sala.codigo));
                avisar(context, 'Código copiado');
              },
              builder: (context, hundido) => Transform.scale(
                scale: hundido ? .97 : 1,
                child: CasillasCodigo(codigo: sala.codigo, enSala: true),
              ),
            ),
            const SizedBox(height: 9),
            Text(
              nota,
              textAlign: TextAlign.center,
              style: apoyo.copyWith(fontSize: 12.5),
            ),
            const SizedBox(height: 7),
            ConfigSala(sala: sala, puede: soyAnfitrion),
            const SizedBox(height: 12),
            BotonCaramelo(
              texto: arranca
                  ? '¡A cocinar!'
                  : listo
                  ? 'Espérame tantito'
                  : '¡Estoy listo!',
              alto: 54,
              tamanoTexto: listo && !arranca ? 20 : 27,
              tonos: listo && !arranca ? Tonos.crema : Tonos.verde,
              alPresionar: arranca
                  ? (ocupado ? null : () => control.empezar(sala.codigo))
                  : () => control.listo(sala.codigo, listo: !listo),
            ),
          ],
        ),
      ),
    );
  }
}

/// Un chef en su tarima con su nombre y si ya está listo. Sin [jugador] se
/// ve su sombra: todavía no llega.
class LugarJugador extends StatelessWidget {
  const LugarJugador({super.key, required this.jugador, required this.numero});

  final JugadorSala? jugador;
  final int numero;

  @override
  Widget build(BuildContext context) {
    final j = jugador;
    final listo = j != null && j.conectado && j.listo;
    final (nombre, estado) = switch (j) {
      null => ('Tu compa', 'ya viene…'),
      JugadorSala(conectado: false) => (j.nombre, 'reconectando…'),
      _ => (j.nombre, j.listo ? '¡Listo!' : 'eligiendo…'),
    };
    final chef = ChefEnTarima(
      apariencia: j?.apariencia ?? const AparienciaChef(),
      pose: listo ? PoseChef.festeja : PoseChef.saluda,
      numero: numero,
      presente: j != null,
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(child: chef),
        const SizedBox(height: 2),
        Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          margin: const EdgeInsets.fromLTRB(4, 0, 4, 6),
          decoration: decoracionNoche(
            17,
            color: listo ? const Color(0xFF3F8A1B) : null,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Text(
                  nombre,
                  style: CocinaTexto.display(17).copyWith(color: Colors.white),
                ),
                const SizedBox(width: 7),
                Text(
                  estado,
                  style: CocinaTexto.ui(
                    tamano: 13.5,
                    peso: FontWeight.w700,
                    color: listo
                        ? const Color(0xFFE6FFC9)
                        : const Color(0xFFFFE27A),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// El chef sobre su tarima; si no ha llegado, solo su sombra.
class ChefEnTarima extends StatelessWidget {
  const ChefEnTarima({
    super.key,
    required this.apariencia,
    required this.pose,
    required this.numero,
    required this.presente,
  });

  final AparienciaChef apariencia;
  final PoseChef pose;
  final int numero;
  final bool presente;

  @override
  Widget build(BuildContext context) {
    final figura = ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 290),
      child: FittedBox(
        child: ChefFigura(
          apariencia: apariencia,
          pose: pose,
          jugador: numero,
          alto: 290,
        ),
      ),
    );
    if (presente) return figura;
    return ColorFiltered(
      colorFilter: const ColorFilter.mode(Color(0x992A0A3C), BlendMode.srcATop),
      child: Opacity(opacity: .75, child: figura),
    );
  }
}

/// A qué se juega: el modo y el nivel. Quien hizo la sala los escoge (de los
/// niveles que ya abrió); el otro solo los ve.
class ConfigSala extends ConsumerWidget {
  const ConfigSala({super.key, required this.sala, required this.puede});

  final Sala sala;
  final bool puede;

  Future<void> _elegirNivel(BuildContext context, WidgetRef ref) async {
    final perfil = ref.read(perfilProvider).value;
    final id = await mostrarPanel<String>(
      context,
      titulo: '¿Dónde cocinan?',
      ancho: 440,
      child: ElegirNivel(
        elegido: sala.nivelId,
        abiertos: [
          for (final n in CatalogoNiveles.todos)
            if (perfil == null || ReglasProgreso.desbloqueado(perfil, n)) n,
        ],
      ),
    );
    if (id == null) return;
    await ref
        .read(salaControllerProvider.notifier)
        .configurar(sala.codigo, modo: sala.modo, nivelId: id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nivel = CatalogoNiveles.porId(sala.nivelId);
    final nombre = '${nivel.colonia} · ${nivel.numero}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IgnorePointer(
          ignoring: !puede,
          child: Selector<ModoPareja>(
            alto: 40,
            tamanoTexto: 16,
            opciones: [
              for (final m in ModoPareja.values) (m, nombreDeModo(m), null),
            ],
            elegida: sala.modo,
            tonos: tonosDeModo,
            alElegir: (m) => ref
                .read(salaControllerProvider.notifier)
                .configurar(sala.codigo, modo: m, nivelId: sala.nivelId),
          ),
        ),
        const SizedBox(height: 9),
        Presionable(
          etiqueta: puede ? 'Cambiar nivel. $nombre' : 'Nivel $nombre',
          alPresionar: puede ? () => _elegirNivel(context, ref) : null,
          builder: (context, hundido) => Container(
            height: 38,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: hundido ? const Color(0xFFFFF1D8) : Colors.white,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: CocinaColores.orillaPapel, width: 2),
            ),
            child: Row(
              children: [
                Text(
                  'Nivel',
                  style: CocinaTexto.ui(
                    tamano: 13.5,
                    color: CocinaColores.tintaApoyo,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    nombre,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: CocinaTexto.display(17)
                        .copyWith(color: CocinaColores.tintaTitulo),
                  ),
                ),
                if (puede) const IconoJuego(Icono.abajo, tam: 18),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Los niveles abiertos, por colonia. Regresa el id del que se toca.
class ElegirNivel extends StatelessWidget {
  const ElegirNivel({super.key, required this.elegido, required this.abiertos});

  final String elegido;
  final List<Nivel> abiertos;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final c in CatalogoNiveles.colonias)
        if (abiertos.any((n) => n.colonia == c.nombre))
          Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: Row(
              children: [
                SizedBox(
                  width: 98,
                  child: Text(
                    c.nombre,
                    style: CocinaTexto.display(17)
                        .copyWith(color: CocinaColores.tintaTitulo),
                  ),
                ),
                for (final n in abiertos)
                  if (n.colonia == c.nombre)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: BotonCaramelo(
                        texto: '${n.numero}',
                        etiqueta: 'Nivel ${n.numero} de ${n.colonia}',
                        tonos: n.id == elegido
                            ? Tonos.verde
                            : n.esEvento
                            ? Tonos.oro
                            : Tonos.crema,
                        ancho: 42,
                        alto: 40,
                        tamanoTexto: 19,
                        alPresionar: () => Navigator.pop(context, n.id),
                      ),
                    ),
              ],
            ),
          ),
    ],
  );
}

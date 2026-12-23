import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../../jugador/presentation/barra_jugador.dart';
import '../../pareja/application/sala_providers.dart';
import '../../sesion/presentation/botones_cuenta.dart';
import '../../truck/presentation/truck_del_jugador.dart';
import '../application/amigos_providers.dart';
import '../domain/perfil_publico.dart';

/// Amigos, en la plaza: la lista (en línea, nivel, su truck, visitar e
/// invitar), las solicitudes, tu código y agregar con código. Pide haber
/// entrado con Google o Apple.
class AmigosScreen extends ConsumerStatefulWidget {
  const AmigosScreen({super.key});

  @override
  ConsumerState<AmigosScreen> createState() => _AmigosScreenState();
}

class _AmigosScreenState extends ConsumerState<AmigosScreen> {
  final _codigo = TextEditingController();
  final _llaveCampo = GlobalKey();

  @override
  void dispose() {
    _codigo.dispose();
    super.dispose();
  }

  Future<void> _agregar() async {
    FocusScope.of(context).unfocus();
    final ok = await ref
        .read(amigosControllerProvider.notifier)
        .agregar(_codigo.text);
    if (ok && mounted) {
      _codigo.clear();
      avisar(context, '¡Listo! Le mandamos tu solicitud.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final puede = ref.watch(puedeTenerAmigosProvider);
    if (!puede) return const AmigosSinCuenta();
    final yo = ref.watch(miUidProvider) ?? '';
    final codigo = ref.watch(miCodigoProvider).value;
    final amistades = ref.watch(misAmistadesProvider).value ?? const [];
    final estado = ref.watch(amigosControllerProvider);
    final campo = TextField(
      key: _llaveCampo,
      controller: _codigo,
      textCapitalization: TextCapitalization.characters,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _agregar(),
      style: CocinaTexto.display(19).copyWith(color: CocinaColores.tintaTitulo),
      decoration: decoracionCampo(pista: 'ABC-1234'),
    );
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      return FondoMenu(
        lugar: Lugar.plaza,
        child: Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Papel(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Letrero('El código de tu amigo'),
                      const SizedBox(height: 5),
                      campo,
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              BotonCaramelo(
                texto: 'Agregar',
                alto: 48,
                ancho: 126,
                alPresionar: _agregar,
              ),
            ],
          ),
        ),
      );
    }
    final aceptadas = [
      for (final a in amistades)
        if (a.aceptada) a,
    ];
    // Primero las que tú contestas.
    final pendientes = [
      for (final a in amistades)
        if (!a.aceptada) a,
    ]..sort((a, b) => (a.de == yo ? 1 : 0).compareTo(b.de == yo ? 1 : 0));
    return FondoMenu(
      lugar: Lugar.plaza,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Amigos',
            aviso: estado.mensajeDeError,
            alVolver: () => const InicioRoute().go(context),
            derecha: const [Saldo()],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: aceptadas.isEmpty && pendientes.isEmpty
                      ? const _SinAmigos()
                      : ListView(
                          clipBehavior: Clip.none,
                          padding: const EdgeInsets.only(top: 4, bottom: 24),
                          children: [
                            for (final a in pendientes)
                              FilaSolicitud(
                                uid: a.otro(yo),
                                meLaPidio: a.de != yo,
                              ),
                            for (final a in aceptadas)
                              FilaAmigo(uid: a.otro(yo)),
                          ],
                        ),
                ),
                const SizedBox(width: 20),
                SizedBox(
                  width: 264,
                  height: 292,
                  child: Papel(
                    padding: const EdgeInsets.fromLTRB(16, 13, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Tu código',
                          style: CocinaTexto.display(18)
                              .copyWith(color: CocinaColores.tintaTitulo),
                        ),
                        const SizedBox(height: 8),
                        _MiCodigo(codigo: codigo),
                        const SizedBox(height: 7),
                        Text(
                          'Tócalo para copiarlo y mandárselo a quien quieras.',
                          style: CocinaTexto.ui(
                            tamano: 12.5,
                            peso: FontWeight.w500,
                            color: CocinaColores.tintaApoyo,
                          ),
                        ),
                        const Spacer(),
                        const RayaPapel(),
                        const Spacer(),
                        const _Letrero('¿Te pasaron uno?'),
                        const SizedBox(height: 4),
                        campo,
                        const SizedBox(height: 9),
                        BotonCaramelo(
                          texto: 'Agregar',
                          alto: 40,
                          radio: 14,
                          tamanoTexto: 19,
                          alPresionar: estado.isLoading ? null : _agregar,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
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

class _MiCodigo extends StatelessWidget {
  const _MiCodigo({required this.codigo});

  final String? codigo;

  @override
  Widget build(BuildContext context) {
    final codigo = this.codigo;
    return Presionable(
      etiqueta: codigo == null ? 'Tu código' : 'Copiar tu código $codigo',
      alPresionar: codigo == null
          ? null
          : () {
              Clipboard.setData(ClipboardData(text: codigo));
              avisar(context, 'Código copiado');
            },
      builder: (context, hundido) => Transform.scale(
        scale: hundido ? .97 : 1,
        child: Container(
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFF6EAFC),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF7431A6), width: 2.5),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  codigo ?? '…',
                  style: CocinaTexto.display(25)
                      .copyWith(color: CocinaColores.moradoNoche),
                ),
                const SizedBox(width: 10),
                const IconoJuego(Icono.copiar, tam: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SinAmigos extends StatelessWidget {
  const _SinAmigos();

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 292,
    child: Papel(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.string(svgAmigos, height: 104),
            const SizedBox(height: 12),
            Text(
              'Aquí van a estar tus amigos',
              style: CocinaTexto.display(20)
                  .copyWith(color: CocinaColores.tintaTitulo),
            ),
            const SizedBox(height: 4),
            Text(
              'Pásales tu código o escribe el suyo.',
              style: CocinaTexto.ui(
                tamano: 14,
                peso: FontWeight.w500,
                color: CocinaColores.tintaApoyo,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Una solicitud: la que te mandaron (se contesta aquí) o la que mandaste.
class FilaSolicitud extends ConsumerWidget {
  const FilaSolicitud({super.key, required this.uid, required this.meLaPidio});

  final String uid;
  final bool meLaPidio;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilPublicoProvider(uid)).value;
    final control = ref.read(amigosControllerProvider.notifier);
    final nombre = perfil?.nombre ?? '…';
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: SizedBox(
        height: 58,
        child: Relieve(
          tonos: Tonos.morado,
          radio: 18,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 11, 2),
            child: Row(
              children: [
                SizedBox.square(
                  dimension: 44,
                  child: perfil == null
                      ? null
                      : AvatarChef(apariencia: perfil.chef, tam: 44),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nombre,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CocinaTexto.display(17)
                            .copyWith(color: Colors.white),
                      ),
                      Text(
                        meLaPidio
                            ? 'Quiere ser tu amigo'
                            : 'Le mandaste tu solicitud',
                        style: CocinaTexto.ui(
                          tamano: 12.5,
                          color: const Color(0xFFFFE27A),
                        ),
                      ),
                    ],
                  ),
                ),
                if (meLaPidio) ...[
                  BotonCaramelo(
                    texto: 'Va',
                    etiqueta: 'Aceptar a $nombre',
                    alto: 38,
                    ancho: 64,
                    radio: 13,
                    tamanoTexto: 17,
                    alPresionar: () => control.aceptar(uid),
                  ),
                  const SizedBox(width: 9),
                  BotonCaramelo(
                    texto: 'Ahora no',
                    etiqueta: 'Rechazar a $nombre',
                    tonos: Tonos.crema,
                    alto: 38,
                    ancho: 88,
                    radio: 13,
                    tamanoTexto: 14,
                    alPresionar: () => control.quitar(uid),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Un amigo: su chef, su truck, su nivel, si está en línea y qué se puede
/// hacer.
class FilaAmigo extends ConsumerWidget {
  const FilaAmigo({super.key, required this.uid});

  final String uid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilPublicoProvider(uid)).value;
    final presencia =
        ref.watch(presenciaDeProvider(uid)).value ?? const Presencia();
    final control = ref.read(amigosControllerProvider.notifier);
    final nombre = perfil?.nombre ?? '…';
    final truck = perfil?.truck.nombre ?? '';
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: SizedBox(
        height: 92,
        child: Papel(
          padding: const EdgeInsets.fromLTRB(11, 0, 12, 0),
          child: Row(
            children: [
              SizedBox.square(
                dimension: 56,
                child: perfil == null
                    ? null
                    : AvatarChef(
                        apariencia: perfil.chef,
                        tam: 56,
                        enLinea: presencia.enLinea,
                      ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            nombre,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: CocinaTexto.display(19)
                                .copyWith(color: CocinaColores.tintaTitulo),
                          ),
                        ),
                        if (perfil != null) ...[
                          const SizedBox(width: 7),
                          _Nivel(perfil.nivel),
                        ],
                      ],
                    ),
                    if (truck.isNotEmpty)
                      Text(
                        truck,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: CocinaTexto.ui(
                          tamano: 13,
                          color: CocinaColores.tintaApoyo,
                        ).copyWith(height: 1.2),
                      ),
                    Text(
                      !presencia.enLinea
                          ? 'Desconectado'
                          : presencia.jugando == null
                          ? 'En línea'
                          : 'Está jugando',
                      style: CocinaTexto.ui(
                        tamano: 12,
                        peso: FontWeight.w700,
                        color: presencia.enLinea
                            ? const Color(0xFF2F7A12)
                            : const Color(0xFF7A5C48),
                      ).copyWith(height: 1.25),
                    ),
                  ],
                ),
              ),
              if (perfil != null)
                ExcludeSemantics(
                  child: TruckDelJugador(truck: perfil.truck, ancho: 114),
                ),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BotonCaramelo(
                    texto: 'Visitar',
                    etiqueta: 'Visitar el truck de $nombre',
                    tonos: Tonos.talavera,
                    alto: presencia.enLinea ? 34 : 40,
                    ancho: 88,
                    radio: 12,
                    tamanoTexto: 15,
                    alPresionar: () => VisitaRoute(uid: uid).go(context),
                  ),
                  if (presencia.enLinea) ...[
                    const SizedBox(height: 7),
                    BotonCaramelo(
                      texto: 'Invitar',
                      etiqueta: 'Invitar a $nombre a jugar en pareja',
                      tonos: Tonos.rosa,
                      alto: 34,
                      ancho: 88,
                      radio: 12,
                      tamanoTexto: 15,
                      alPresionar: () async {
                        final sala = await control.invitar(uid);
                        if (sala != null && context.mounted) {
                          SalaRoute(codigo: sala).go(context);
                        }
                      },
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Nivel extends StatelessWidget {
  const _Nivel(this.nivel);

  final int nivel;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(7, 2, 7, 2),
    decoration: BoxDecoration(
      color: const Color(0xFF5E2388),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      'Nivel $nivel',
      style: CocinaTexto.display(11.5).copyWith(color: Colors.white),
    ),
  );
}

/// Sin cuenta: para tener amigos hay que entrar con Google o Apple (el
/// avance de invitado se queda).
class AmigosSinCuenta extends StatelessWidget {
  const AmigosSinCuenta({super.key});

  @override
  Widget build(BuildContext context) {
    return FondoMenu(
      lugar: Lugar.plaza,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Amigos',
            alVolver: () => const InicioRoute().go(context),
            derecha: const [Saldo()],
          ),
          Expanded(
            child: Center(
              child: SizedBox(
                width: 620,
                child: Papel(
                  radio: 22,
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      SizedBox(width: 190, child: SvgPicture.string(svgAmigos)),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Entra con tu cuenta para tener amigos',
                              style: CocinaTexto.display(22)
                                  .copyWith(color: CocinaColores.tintaTitulo),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              'Visita sus trucks e invítalos a jugar. Lo que llevas jugando se queda contigo.',
                              style: CocinaTexto.ui(
                                tamano: 14,
                                peso: FontWeight.w500,
                                color: CocinaColores.tintaApoyo,
                              ),
                            ),
                            const SizedBox(height: 14),
                            const BotonesCuenta(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

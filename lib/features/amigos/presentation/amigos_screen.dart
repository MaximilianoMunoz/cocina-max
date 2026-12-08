import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../pareja/application/sala_providers.dart';
import '../../sesion/presentation/botones_cuenta.dart';
import '../application/amigos_providers.dart';
import '../domain/perfil_publico.dart';

/// Amigos: lista (en línea, nivel, visitar e invitar), solicitudes, tu
/// código y agregar con código. Pide haber entrado con Google o Apple.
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
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Listo! Le mandamos tu solicitud.')),
      );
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
      style: CocinaTexto.ui(tamano: 16, peso: FontWeight.w700),
      decoration: InputDecoration(
        labelText: '¿Te pasaron un código?',
        hintText: 'ABC-1234',
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: CocinaColores.tintaMole),
        ),
      ),
    );
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      return FondoMenu(
        calle: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(40, 10, 40, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: campo),
              const SizedBox(width: 12),
              BotonCaramelo(
                texto: 'Agregar',
                alto: 46,
                tamanoTexto: 18,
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
    final pendientes = [
      for (final a in amistades)
        if (!a.aceptada) a,
    ];
    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Amigos',
            alVolver: () => const InicioRoute().go(context),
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
            child: Padding(
              padding: const EdgeInsets.fromLTRB(40, 0, 40, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _Panel(
                      titulo: 'Tus amigos',
                      child: aceptadas.isEmpty && pendientes.isEmpty
                          ? Center(
                              child: Text(
                                'Todavía no tienes amigos.\nPásales tu código.',
                                textAlign: TextAlign.center,
                                style: CocinaTexto.ui(
                                  tamano: 14,
                                  peso: FontWeight.w600,
                                ),
                              ),
                            )
                          : ListView(
                              children: [
                                for (final a in pendientes)
                                  FilaAmigo(
                                    uid: a.otro(yo),
                                    pendiente: true,
                                    meLaPidio: a.de != yo,
                                  ),
                                for (final a in aceptadas)
                                  FilaAmigo(uid: a.otro(yo)),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 280,
                    child: _Panel(
                      titulo: 'Agregar amigos',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Tu código',
                            style: CocinaTexto.ui(
                              tamano: 12,
                              peso: FontWeight.w700,
                              color: const Color(0xFF8A5A3C),
                            ),
                          ),
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: codigo == null
                                ? null
                                : () {
                                    Clipboard.setData(
                                      ClipboardData(text: codigo),
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Código copiado.'),
                                      ),
                                    );
                                  },
                            child: Container(
                              height: 46,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: CocinaColores.tintaMole,
                                  width: 2.5,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    codigo ?? '…',
                                    style: CocinaTexto.display(22),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.copy_rounded, size: 18),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          campo,
                          const SizedBox(height: 8),
                          BotonCaramelo(
                            texto: 'Agregar',
                            alto: 44,
                            tamanoTexto: 17,
                            alPresionar: estado.isLoading ? null : _agregar,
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

class _Panel extends StatelessWidget {
  const _Panel({required this.titulo, required this.child});

  final String titulo;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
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
        Expanded(child: child),
      ],
    ),
  );
}

/// Un amigo (o solicitud): su chef, nombre, truck, nivel, si está en línea
/// y qué se puede hacer.
class FilaAmigo extends ConsumerWidget {
  const FilaAmigo({
    super.key,
    required this.uid,
    this.pendiente = false,
    this.meLaPidio = false,
  });

  final String uid;
  final bool pendiente;
  final bool meLaPidio;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfil = ref.watch(perfilPublicoProvider(uid)).value;
    final presencia =
        ref.watch(presenciaDeProvider(uid)).value ?? const Presencia();
    final control = ref.read(amigosControllerProvider.notifier);
    final nombre = perfil?.nombre ?? '…';
    final truck = perfil?.truck.nombre ?? '';
    final (estado, color) = pendiente
        ? (
            meLaPidio ? 'Quiere ser tu amigo' : 'Esperando que acepte',
            const Color(0xFFA0660A),
          )
        : presencia.enLinea
        ? (
            presencia.jugando == null ? 'En línea' : 'Jugando',
            const Color(0xFF3E8A1E),
          )
        : ('Fuera de línea', const Color(0xFF6B4A36));
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: 38,
                height: 38,
                child: perfil == null
                    ? null
                    : AvatarChef(apariencia: perfil.chef, tam: 38),
              ),
              Positioned(
                right: -2,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: presencia.enLinea && !pendiente
                        ? CocinaColores.verdeAguacate
                        : CocinaColores.deshabilitado,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  truck.isEmpty ? nombre : '$nombre · $truck',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CocinaTexto.ui(tamano: 14, peso: FontWeight.w700),
                ),
                Text(
                  estado,
                  style: CocinaTexto.ui(
                    tamano: 12,
                    peso: FontWeight.w600,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          if (perfil != null && !pendiente)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: CocinaColores.moradoJamaica,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Nivel ${perfil.nivel}',
                style: CocinaTexto.ui(
                  tamano: 12,
                  peso: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          const SizedBox(width: 6),
          if (pendiente && meLaPidio) ...[
            _BotonChico(
              icono: Icons.check_rounded,
              color: CocinaColores.verdeAguacate,
              etiqueta: 'Aceptar a $nombre',
              alTocar: () => control.aceptar(uid),
            ),
            _BotonChico(
              icono: Icons.close_rounded,
              color: Colors.white,
              etiqueta: 'Rechazar a $nombre',
              alTocar: () => control.quitar(uid),
            ),
          ] else if (!pendiente) ...[
            _BotonChico(
              texto: 'Visitar',
              color: CocinaColores.turquesaTalavera,
              etiqueta: 'Visitar el truck de $nombre',
              alTocar: () => VisitaRoute(uid: uid).go(context),
            ),
            if (presencia.enLinea)
              _BotonChico(
                texto: 'Invitar',
                color: CocinaColores.rosaMexicano,
                etiqueta: 'Invitar a $nombre a jugar en pareja',
                alTocar: () async {
                  final sala = await control.invitar(uid);
                  if (sala != null && context.mounted) {
                    SalaRoute(codigo: sala).go(context);
                  }
                },
              ),
          ],
        ],
      ),
    );
  }
}

class _BotonChico extends StatelessWidget {
  const _BotonChico({
    required this.color,
    required this.etiqueta,
    required this.alTocar,
    this.texto,
    this.icono,
  });

  final Color color;
  final String etiqueta;
  final VoidCallback alTocar;
  final String? texto;
  final IconData? icono;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Semantics(
        button: true,
        label: etiqueta,
        child: GestureDetector(
          onTap: alTocar,
          child: Container(
            height: 34,
            constraints: const BoxConstraints(minWidth: 34),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: CocinaColores.tintaMole, width: 2),
            ),
            child: texto != null
                ? Text(
                    texto!,
                    style: CocinaTexto.ui(
                      tamano: 13,
                      peso: FontWeight.w700,
                      color: Colors.white,
                    ),
                  )
                : Icon(
                    icono,
                    size: 18,
                    color: color == Colors.white
                        ? CocinaColores.tintaMole
                        : Colors.white,
                  ),
          ),
        ),
      ),
    );
  }
}

/// Sin cuenta: para tener amigos hay que entrar con Google o Apple (el
/// avance de invitado se queda).
class AmigosSinCuenta extends StatelessWidget {
  const AmigosSinCuenta({super.key});

  @override
  Widget build(BuildContext context) {
    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Amigos',
            alVolver: () => const InicioRoute().go(context),
          ),
          Expanded(
            child: Center(
              child: Container(
                width: 520,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: CocinaColores.cremaTortilla,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: CocinaColores.maderaCajeta,
                    width: 5,
                  ),
                  boxShadow: const [
                    BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 3),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Para tener amigos, entra con tu cuenta',
                      textAlign: TextAlign.center,
                      style: CocinaTexto.display(22),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Así te encuentran aunque cambies de teléfono. Lo que llevas jugando se queda contigo.',
                      textAlign: TextAlign.center,
                      style: CocinaTexto.ui(tamano: 13, peso: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    const BotonesCuenta(),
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

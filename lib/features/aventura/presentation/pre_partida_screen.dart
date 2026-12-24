import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/arte_comun.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_cliente.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/barra_jugador.dart';
import '../../partida/application/partida_controller.dart';
import '../../partida/domain/cliente_en_fila.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/domain/config_partida.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/presentation/textos_partida.dart';

/// Antes de jugar: la comanda con las metas, quién llega y qué ayuda llevar.
class PrePartidaScreen extends ConsumerStatefulWidget {
  const PrePartidaScreen({super.key});

  @override
  ConsumerState<PrePartidaScreen> createState() => _PrePartidaScreenState();
}

class _PrePartidaScreenState extends ConsumerState<PrePartidaScreen> {
  // Selección de esta pantalla (máximo 2); se vuelve config al jugar.
  final Set<PowerUp> _llevar = {};

  /// La última que se tocó: abajo se explica qué hace.
  PowerUp _vista = PowerUp.congelarPaciencia;

  void _alternar(PowerUp p, {required bool tienes}) => setState(() {
    _vista = p;
    if (!tienes) return;
    if (!_llevar.remove(p) && _llevar.length < 2) _llevar.add(p);
  });

  void _cocinar(Nivel nivel) {
    final perfil = ref.read(perfilProvider).value;
    ref
        .read(partidaElegidaProvider.notifier)
        .elegir(
          ConfigPartida(
            nivel: nivel,
            modificadores: perfil == null
                ? const Modificadores()
                : ReglasProgreso.modificadores(perfil),
            powerUps: {for (final p in _llevar) p: 1},
          ),
        );
    const PartidaRoute().go(context);
  }

  @override
  Widget build(BuildContext context) {
    final nivel = ref.watch(nivelElegidoProvider);
    final perfil = ref.watch(perfilProvider).value;
    final esRapida = nivel.id == ReglasProgreso.idRapida;
    final llega = _quienLlega(nivel);
    return FondoMenu(
      lugar: Lugar.barra,
      adornos: [ClienteEnBarra(llega: llega)],
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Prepárate',
            alVolver: () => esRapida
                ? const InicioRoute().go(context)
                : const MapaRoute().go(context),
            derecha: const [Saldo()],
          ),
          Expanded(
            child: Row(
              children: [
                Comanda(nivel: nivel, recordRapida: perfil?.recordRapida ?? 0),
                const Spacer(),
                SizedBox(
                  width: PanelAyuda.ancho,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PanelAyuda(
                        tienes: perfil?.powerUps ?? const {},
                        elegidas: _llevar,
                        vista: _vista,
                        alTocar: _alternar,
                      ),
                      const SizedBox(height: 18),
                      BotonCaramelo(
                        texto: '¡A cocinar!',
                        ancho: PanelAyuda.ancho,
                        alto: 78,
                        tamanoTexto: 36,
                        radio: 24,
                        alPresionar: () => _cocinar(nivel),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Quién está esperando en la barra y qué dice: lo que trae este nivel
  /// que no había salido antes (un cliente, un ingrediente o la fiesta).
  static QuienLlega _quienLlega(Nivel n) {
    const contento = ExpresionCliente.contento;
    final ultimo = n.clientes.last;
    if (n.id == ReglasProgreso.idRapida) {
      return (
        tipo: ultimo,
        expresion: contento,
        titulo: '¡Un minuto!',
        texto: 'Junta todas las monedas que puedas.',
        ingrediente: null,
      );
    }
    final todos = CatalogoNiveles.todos;
    final i = todos.indexWhere((x) => x.id == n.id);
    if (i <= 0) {
      return (
        tipo: TipoCliente.abuelito,
        expresion: contento,
        titulo: '¡Primer día!',
        texto: 'Pan, carne y verdura: así de sencillo.',
        ingrediente: null,
      );
    }
    // La primera vez que no hay reloj, eso es lo nuevo.
    if (n.id == todos.firstWhere((x) => x.porClientes).id) {
      return (
        tipo: ultimo,
        expresion: contento,
        titulo: '¡Hoy venimos ${n.clientesTotales}!',
        texto: 'Sin reloj: acabas cuando nos atiendas a todos.',
        ingrediente: null,
      );
    }
    final previo = todos[i - 1];
    final nuevos = n.clientes.where((c) => !previo.clientes.contains(c));
    if (nuevos.isNotEmpty) {
      final c = nuevos.first;
      final nombre = c.nombre;
      return (
        tipo: c,
        expresion: contento,
        titulo: '¡Llega ${enMinuscula(nombre)}!',
        texto: c.rasgo,
        ingrediente: null,
      );
    }
    final antes = todos.sublist(0, i);
    final ingredientes = n.ingredientes.where(
      (x) => !antes.any((nivel) => nivel.ingredientes.contains(x)),
    );
    if (ingredientes.isNotEmpty) {
      return (
        tipo: ultimo,
        expresion: contento,
        titulo: '¡Hay algo nuevo!',
        texto: '${ingredientes.first.nombre}: se me antoja.',
        ingrediente: ingredientes.first,
      );
    }
    if (n.esEvento) {
      return (
        tipo: ultimo,
        expresion: ExpresionCliente.feliz,
        titulo: '¡Hoy hay fiesta!',
        texto: 'Llegamos más seguido. ¡Apúrate!',
        ingrediente: null,
      );
    }
    return (
      tipo: ultimo,
      expresion: contento,
      titulo: '¡Ya hace hambre!',
      texto: ultimo.rasgo,
      ingrediente: null,
    );
  }
}

typedef QuienLlega = ({
  TipoCliente tipo,
  ExpresionCliente expresion,
  String titulo,
  String texto,
  Ingrediente? ingrediente,
});

/// La comanda del nivel: a dónde vas, cuánto pide cada estrella y el reto.
class Comanda extends StatelessWidget {
  const Comanda({super.key, required this.nivel, required this.recordRapida});

  final Nivel nivel;
  final int recordRapida;

  static final _clip = documento(
    '0 0 40 30',
    '<path d="M8 6H32V18Q32 22 28 22H12Q8 22 8 18z" fill="url(#aceroVivo)" stroke="#4B5C66" stroke-width="1.6"/><circle cx="20" cy="8" r="4" fill="#4B5C66"/>',
  );

  @override
  Widget build(BuildContext context) {
    final esRapida = nivel.id == ReglasProgreso.idRapida;
    final reto = nivel.reto;
    return Transform.rotate(
      angle: -.028,
      child: SizedBox(
        width: 232,
        height: 304,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: const _PapelComanda(),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(17, 15, 17, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        esRapida ? 'Sin mapa' : nivel.colonia,
                        style: CocinaTexto.ui(
                          tamano: 13,
                          peso: FontWeight.w700,
                          color: const Color(0xFFA33A12),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                esRapida
                                    ? 'Partida rápida'
                                    : 'Nivel ${nivel.numero}',
                                style: CocinaTexto.display(27)
                                    .copyWith(color: CocinaColores.tintaTitulo),
                              ),
                            ),
                          ),
                          if (!esRapida) ...[
                            const SizedBox(width: 6),
                            FichaFin(nivel: nivel),
                          ],
                        ],
                      ),
                      const SizedBox(height: 5),
                      const SizedBox(
                        height: 2,
                        width: double.infinity,
                        child: ColoredBox(color: CocinaColores.tintaTitulo),
                      ),
                      if (esRapida) ...[
                        const SizedBox(height: 14),
                        _Record(recordRapida),
                      ] else
                        for (var i = 0; i < 3; i++)
                          FilaMeta(
                            estrellas: i + 1,
                            texto: formatoMonedas(nivel.metas[i]),
                          ),
                      const Spacer(),
                      if (!esRapida && reto != null) RetoDelNivel(reto: reto),
                      const SizedBox(height: 7),
                      Text(
                        'Pierdes con 3 clientes enojados.',
                        style: CocinaTexto.ui(
                          tamano: 11.5,
                          color: CocinaColores.tintaApoyo,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: -14,
              child: SvgPicture.string(_clip, width: 44, height: 33),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cómo se acaba el nivel: "1 minuto" o "12 clientes".
class FichaFin extends StatelessWidget {
  const FichaFin({super.key, required this.nivel});

  final Nivel nivel;

  @override
  Widget build(BuildContext context) => Semantics(
    label: nivel.porClientes
        ? 'Vienen ${nivel.comoAcaba}, sin reloj'
        : 'Dura ${nivel.comoAcaba}',
    excludeSemantics: true,
    child: Container(
      padding: const EdgeInsets.fromLTRB(4, 3, 8, 3),
      decoration: BoxDecoration(
        // La fila es amarilla: sobre papel se pierde.
        color: nivel.porClientes
            ? CocinaColores.moradoNoche
            : const Color(0xFFFFF1D8),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: nivel.porClientes
              ? CocinaColores.orillaDorada
              : CocinaColores.orillaPapel,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconoJuego(nivel.iconoFin, tam: 20),
          const SizedBox(width: 4),
          Text(
            nivel.comoAcaba,
            style: CocinaTexto.display(13).copyWith(
              color: nivel.porClientes
                  ? Colors.white
                  : CocinaColores.tintaTitulo,
            ),
          ),
        ],
      ),
    ),
  );
}

/// Papel de la comanda: con su sombra y la orilla de abajo picada.
class _PapelComanda extends CustomPainter {
  const _PapelComanda();

  @override
  void paint(Canvas canvas, Size size) {
    const radio = 7.0;
    final papel = Path()
      ..moveTo(5, 0)
      ..lineTo(size.width - 5, 0)
      ..quadraticBezierTo(size.width, 0, size.width, 5)
      ..lineTo(size.width, size.height);
    final picos = (size.width / 18).round();
    final paso = size.width / picos;
    for (var i = picos - 1; i >= 0; i--) {
      final x = i * paso;
      papel
        ..lineTo(x + paso / 2 + radio, size.height)
        ..arcToPoint(
          Offset(x + paso / 2 - radio, size.height),
          radius: const Radius.circular(radio),
          clockwise: false,
        );
    }
    papel
      ..lineTo(0, size.height)
      ..lineTo(0, 5)
      ..quadraticBezierTo(0, 0, 5, 0)
      ..close();
    canvas
      ..drawPath(
        papel.shift(const Offset(0, 7)),
        Paint()
          ..color = const Color(0x591A0A05)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
      )
      ..drawPath(papel, Paint()..color = const Color(0xFFFFFDF6));
  }

  @override
  bool shouldRepaint(_PapelComanda old) => false;
}

class FilaMeta extends StatelessWidget {
  const FilaMeta({super.key, required this.estrellas, required this.texto});

  final int estrellas;
  final String texto;

  @override
  Widget build(BuildContext context) => Semantics(
    label:
        '$texto para $estrellas ${estrellas == 1 ? 'estrella' : 'estrellas'}',
    excludeSemantics: true,
    child: CustomPaint(
      painter: const _Guiones(),
      child: SizedBox(
        height: 36,
        child: Row(
          children: [
            TresEstrellas(estrellas, tam: 21),
            const Spacer(),
            Text(
              texto,
              style: CocinaTexto.display(21)
                  .copyWith(color: CocinaColores.tintaTitulo),
            ),
          ],
        ),
      ),
    ),
  );
}

/// La raya de guiones debajo de cada renglón de la comanda.
class _Guiones extends CustomPainter {
  const _Guiones();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFFE3C79A)
      ..strokeWidth = 2;
    for (var x = 0.0; x < size.width; x += 9) {
      canvas.drawLine(
        Offset(x, size.height - 1),
        Offset((x + 5).clamp(0, size.width), size.height - 1),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_Guiones old) => false;
}

class _Record extends StatelessWidget {
  const _Record(this.record);

  final int record;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        record == 0 ? 'Tu primer récord' : 'Tu récord',
        style: CocinaTexto.ui(
          tamano: 14,
          peso: FontWeight.w700,
          color: CocinaColores.tintaApoyo,
        ),
      ),
      const SizedBox(height: 4),
      Row(
        children: [
          const IconoJuego(Icono.moneda, tam: 38),
          const SizedBox(width: 8),
          Text(
            record == 0 ? 'Está por verse' : formatoMonedas(record),
            style: CocinaTexto.display(record == 0 ? 21 : 34)
                .copyWith(color: CocinaColores.tintaTitulo),
          ),
        ],
      ),
    ],
  );
}

/// El reto opcional del nivel y lo que paga.
class RetoDelNivel extends StatelessWidget {
  const RetoDelNivel({super.key, required this.reto});

  final Reto reto;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Reto: ${descripcionReto(reto)}. Da ${reto.premio} monedas',
    excludeSemantics: true,
    child: Container(
      padding: const EdgeInsets.fromLTRB(7, 6, 9, 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E2FA),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF7D3BB0), width: 1.5),
      ),
      child: Row(
        children: [
          IconoJuego(reto.icono, tam: 24),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              descripcionReto(reto),
              maxLines: 2,
              style: CocinaTexto.ui(
                tamano: 12.5,
                peso: FontWeight.w700,
                color: const Color(0xFF43155F),
              ).copyWith(height: 1.15),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '+${formatoMonedas(reto.premio)}',
            style: CocinaTexto.display(15)
                .copyWith(color: const Color(0xFF43155F)),
          ),
        ],
      ),
    ),
  );
}

/// El cliente recargado en tu barra, con lo que dice en un globo.
class ClienteEnBarra extends StatelessWidget {
  const ClienteEnBarra({super.key, required this.llega});

  final QuienLlega llega;

  @override
  Widget build(BuildContext context) {
    final margen = margenDe(context);
    return LayoutBuilder(
      builder: (context, c) {
        // Va en el hueco entre la comanda y el panel de ayuda.
        final izquierda = margen + 232;
        final derecha = c.maxWidth - margen - PanelAyuda.ancho;
        final centro = (izquierda + derecha) / 2;
        const escala = 1.62;
        // Se asoma por atrás del filo de madera y apoya las manos en él.
        const orilla = altoBarraDeFrente + 4;
        final ingrediente = llega.ingrediente;
        return Stack(
          children: [
            Positioned(
              left: centro - anchoCliente * escala / 2,
              bottom: orilla - (altoCliente - barraCliente) * escala,
              child: ClienteAsomado(
                tipo: llega.tipo,
                expresion: llega.expresion,
                escala: escala,
              ),
            ),
            Positioned(
              left: centro - 100,
              width: 200,
              bottom: orilla + 172,
              child: Center(
                child: CustomPaint(
                  painter: const _Globo(),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 9),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (ingrediente != null) ...[
                          IngredienteIcono(ingrediente: ingrediente, tam: 44),
                          const SizedBox(width: 6),
                        ],
                        Flexible(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  llega.titulo,
                                  style: CocinaTexto.display(16)
                                      .copyWith(color: const Color(0xFF6E2BA0)),
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                llega.texto,
                                style: CocinaTexto.ui(
                                  tamano: 12.5,
                                  color: const Color(0xFF4A2A3A),
                                ).copyWith(height: 1.2),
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
        );
      },
    );
  }
}

class _Globo extends CustomPainter {
  const _Globo();

  @override
  void paint(Canvas canvas, Size size) {
    final globo = Path.combine(
      PathOperation.union,
      Path()..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(16)),
      ),
      Path()
        ..moveTo(size.width / 2 - 12, size.height - 2)
        ..lineTo(size.width / 2 + 2, size.height + 13)
        ..lineTo(size.width / 2 + 12, size.height - 2)
        ..close(),
    );
    canvas
      ..drawPath(
        globo.shift(const Offset(0, 5)),
        Paint()
          ..color = const Color(0x4D1A0A05)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      )
      ..drawPath(globo, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_Globo old) => false;
}

/// Las cuatro ayudas: cuántas tienes, cuáles llevas (hasta 2) y qué hace la
/// última que tocaste.
class PanelAyuda extends StatelessWidget {
  const PanelAyuda({
    super.key,
    required this.tienes,
    required this.elegidas,
    required this.vista,
    required this.alTocar,
  });

  static const ancho = 304.0;

  final Map<PowerUp, int> tienes;
  final Set<PowerUp> elegidas;
  final PowerUp vista;
  final void Function(PowerUp, {required bool tienes}) alTocar;

  @override
  Widget build(BuildContext context) {
    final hay = (tienes[vista] ?? 0) > 0;
    return Papel(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Lleva ayuda',
                style: CocinaTexto.display(18)
                    .copyWith(color: CocinaColores.tintaTitulo),
              ),
              const Spacer(),
              Text(
                'Elige hasta 2',
                style: CocinaTexto.ui(
                  tamano: 12.5,
                  color: const Color(0xFF7A4A2E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final (i, p) in PowerUp.values.indexed) ...[
                if (i > 0) const SizedBox(width: 9),
                Expanded(
                  child: TarjetaPowerUp(
                    powerUp: p,
                    tienes: tienes[p] ?? 0,
                    elegido: elegidas.contains(p),
                    alTocar: () => alTocar(p, tienes: (tienes[p] ?? 0) > 0),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 30,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${vista.nombre}: ',
                    style: CocinaTexto.ui(
                      tamano: 12,
                      peso: FontWeight.w700,
                      color: CocinaColores.tintaApoyo,
                    ),
                  ),
                  TextSpan(
                    text: hay
                        ? '${vista.descripcion}.'
                        : '${vista.descripcion}. Cómprala en Equipo.',
                  ),
                ],
              ),
              maxLines: 2,
              style: CocinaTexto.ui(
                tamano: 12,
                peso: FontWeight.w500,
                color: CocinaColores.tintaApoyo,
              ).copyWith(height: 1.2),
            ),
          ),
        ],
      ),
    );
  }
}

class TarjetaPowerUp extends StatelessWidget {
  const TarjetaPowerUp({
    super.key,
    required this.powerUp,
    required this.tienes,
    required this.elegido,
    required this.alTocar,
  });

  final PowerUp powerUp;
  final int tienes;
  final bool elegido;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final hay = tienes > 0;
    return Presionable(
      alPresionar: alTocar,
      etiqueta: '${powerUp.nombre}, tienes $tienes',
      elegido: elegido,
      builder: (context, hundido) => Stack(
        clipBehavior: Clip.none,
        children: [
          SizedBox(
            height: 100,
            width: double.infinity,
            child: Relieve(
              tonos: !hay
                  ? Tonos.gris
                  : elegido
                  ? Tonos.oro
                  : Tonos.crema,
              radio: 16,
              hundido: hundido && hay,
              child: Opacity(
                opacity: hay ? 1 : .55,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconoJuego(powerUp.icono, tam: 48),
                    const SizedBox(height: 3),
                    SizedBox(
                      height: 26,
                      child: Center(
                        child: Text(
                          powerUp.nombre,
                          textAlign: TextAlign.center,
                          style: CocinaTexto.ui(
                            tamano: 11,
                            peso: FontWeight.w700,
                            color: CocinaColores.tintaTitulo,
                          ).copyWith(height: 1.1),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: -6,
            top: -8,
            child: Globito(
              '$tienes',
              tam: 24,
              color: hay ? null : const Color(0xFF8A7A6C),
            ),
          ),
          if (elegido)
            const Positioned(left: 5, top: 5, child: Palomita(tam: 20)),
        ],
      ),
    );
  }
}

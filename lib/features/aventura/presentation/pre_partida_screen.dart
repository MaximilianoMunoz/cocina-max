import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/presentation/arte/figuras.dart';
import '../../../shared/presentation/arte/svg_cliente.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/panel_madera.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../partida/application/partida_controller.dart';
import '../../partida/domain/cliente_en_fila.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/domain/config_partida.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/presentation/textos_partida.dart';

/// Antes de jugar: metas, lo nuevo del nivel y qué power-ups llevar.
class PrePartidaScreen extends ConsumerStatefulWidget {
  const PrePartidaScreen({super.key});

  @override
  ConsumerState<PrePartidaScreen> createState() => _PrePartidaScreenState();
}

class _PrePartidaScreenState extends ConsumerState<PrePartidaScreen> {
  // Selección de esta pantalla (máximo 2); se vuelve config al jugar.
  final Set<PowerUp> _llevar = {};

  void _alternar(PowerUp p) => setState(() {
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
    final nuevo = _loNuevo(nivel);
    return FondoMenu(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 22),
          child: PanelMadera(
            titulo: esRapida
                ? 'Partida rápida'
                : '${nivel.colonia} · Nivel ${nivel.numero}',
            ancho: 640,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        esRapida
                            ? 'Junta todas las monedas que puedas en 1 minuto'
                            : 'Meta de monedas en 1 minuto',
                        style: CocinaTexto.ui(
                          tamano: 13,
                          peso: FontWeight.w700,
                          color: const Color(0xFF8A5A3C),
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (esRapida)
                        FilaMeta(
                          estrellas: 0,
                          texto: 'Récord: \$${perfil?.recordRapida ?? 0}',
                        )
                      else
                        for (var i = 0; i < 3; i++)
                          FilaMeta(
                            estrellas: i + 1,
                            texto: formatoMonedas(nivel.metas[i]),
                          ),
                      const SizedBox(height: 6),
                      Text(
                        'Si se te van 3 clientes enojados, pierdes.',
                        style: CocinaTexto.ui(
                          tamano: 12,
                          color: const Color(0xFF6B4A36),
                        ),
                      ),
                      if (!esRapida && nivel.reto != null) ...[
                        const SizedBox(height: 6),
                        RetoDelNivel(reto: nivel.reto!),
                      ],
                      if (nuevo != null) ...[
                        const SizedBox(height: 8),
                        LoNuevo(nuevo: nuevo),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                SizedBox(
                  width: 300,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Lleva power-ups (elige hasta 2)',
                        style: CocinaTexto.ui(
                          tamano: 13,
                          peso: FontWeight.w700,
                          color: const Color(0xFF8A5A3C),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final p in PowerUp.values)
                            TarjetaPowerUp(
                              powerUp: p,
                              tienes: perfil?.powerUps[p] ?? 0,
                              elegido: _llevar.contains(p),
                              alTocar: (perfil?.powerUps[p] ?? 0) > 0
                                  ? () => _alternar(p)
                                  : null,
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      BotonCaramelo(
                        texto: '¡A cocinar!',
                        alto: 56,
                        tamanoTexto: 28,
                        alPresionar: () => _cocinar(nivel),
                      ),
                      const SizedBox(height: 6),
                      TextButton(
                        onPressed: () => esRapida
                            ? const InicioRoute().go(context)
                            : const MapaRoute().go(context),
                        child: Text(
                          'Volver',
                          style: CocinaTexto.ui(
                            tamano: 14,
                            color: const Color(0xFF8A5A3C),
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
      ),
    );
  }

  /// Lo que trae este nivel que no había salido antes: un cliente o un
  /// ingrediente (los ingredientes rotan entre niveles).
  static ({String titulo, String detalle, Widget dibujo})? _loNuevo(Nivel n) {
    if (n.id == ReglasProgreso.idRapida) return null;
    final todos = CatalogoNiveles.todos;
    final i = todos.indexWhere((x) => x.id == n.id);
    if (i <= 0) {
      return (
        titulo: '¡Primer día!',
        detalle: 'Arma hamburguesas sencillas: pan, carne y verdura.',
        dibujo: const ClienteFigura(
          tipo: TipoCliente.abuelito,
          expresion: ExpresionCliente.contento,
          alto: 80,
        ),
      );
    }
    final antes = todos.sublist(0, i);
    final previo = todos[i - 1];
    final cliente = n.clientes.where((c) => !previo.clientes.contains(c));
    if (cliente.isNotEmpty) {
      final c = cliente.first;
      return (
        titulo: c.nombre,
        detalle: c.rasgo,
        dibujo: ClienteFigura(
          tipo: c,
          expresion: ExpresionCliente.contento,
          alto: 80,
        ),
      );
    }
    final ingrediente = n.ingredientes.where(
      (x) => !antes.any((nivel) => nivel.ingredientes.contains(x)),
    );
    if (ingrediente.isNotEmpty) {
      final x = ingrediente.first;
      return (
        titulo: x.nombre,
        detalle: 'Nuevo en la cocina.',
        dibujo: IngredienteIcono(ingrediente: x, tam: 56),
      );
    }
    if (n.esEvento) {
      return (
        titulo: '¡Fiesta!',
        detalle: 'Llegan clientes más seguido. ¡Apúrate!',
        dibujo: const Icon(
          Icons.celebration_rounded,
          size: 48,
          color: CocinaColores.rosaMexicano,
        ),
      );
    }
    return null;
  }
}

class FilaMeta extends StatelessWidget {
  const FilaMeta({super.key, required this.estrellas, required this.texto});

  final int estrellas;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2CFA8), width: 2),
      ),
      child: Row(
        children: [
          for (var i = 0; i < 3; i++)
            if (estrellas > 0)
              Icon(
                Icons.star_rounded,
                size: 20,
                color: i < estrellas
                    ? CocinaColores.amarilloMostaza
                    : const Color(0xFFE8D9B8),
              ),
          const SizedBox(width: 8),
          Text(texto, style: CocinaTexto.display(17)),
        ],
      ),
    );
  }
}

/// El reto opcional del nivel y lo que paga.
class RetoDelNivel extends StatelessWidget {
  const RetoDelNivel({super.key, required this.reto});

  final Reto reto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: CocinaColores.moradoJamaica,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.flag_rounded,
            size: 18,
            color: CocinaColores.amarilloMostaza,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              'Reto: ${descripcionReto(reto)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CocinaTexto.ui(
                tamano: 13,
                peso: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          Text(
            '+${formatoMonedas(reto.premio)}',
            style: CocinaTexto.display(15)
                .copyWith(color: CocinaColores.amarilloMostaza),
          ),
        ],
      ),
    );
  }
}

class LoNuevo extends StatelessWidget {
  const LoNuevo({super.key, required this.nuevo});

  final ({String titulo, String detalle, Widget dibujo}) nuevo;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(4, 4, 10, 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE6A6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Row(
        children: [
          SizedBox(height: 70, child: ClipRect(child: nuevo.dibujo)),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('¡Nuevo! ${nuevo.titulo}', style: CocinaTexto.display(16)),
                Text(nuevo.detalle, style: CocinaTexto.ui(tamano: 12)),
              ],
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
  final VoidCallback? alTocar;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: elegido,
      enabled: alTocar != null,
      label: '${powerUp.nombre}, tienes $tienes',
      child: GestureDetector(
        onTap: alTocar,
        child: Opacity(
          opacity: alTocar == null ? .5 : 1,
          child: Container(
            width: 146,
            height: 62,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: elegido
                  ? const Color(0xFF8A3DB8)
                  : CocinaColores.moradoJamaica,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: CocinaColores.tintaMole, width: 3),
              boxShadow: [
                if (elegido)
                  const BoxShadow(
                    color: CocinaColores.amarilloMostaza,
                    spreadRadius: 3,
                  ),
                const BoxShadow(
                  color: CocinaColores.tintaMole,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(powerUp.icono, color: CocinaColores.amarilloMostaza),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    powerUp.nombre,
                    maxLines: 2,
                    style: CocinaTexto.ui(
                      tamano: 12,
                      peso: FontWeight.w700,
                      color: CocinaColores.cremaTortilla,
                    ),
                  ),
                ),
                Text(
                  elegido ? '✓' : 'x$tienes',
                  style: CocinaTexto.display(14)
                      .copyWith(color: CocinaColores.amarilloMostaza),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../../shared/presentation/widgets/panel_madera.dart';
import '../../domain/estado_partida.dart';
import '../../domain/resultado_partida.dart';
import '../textos_partida.dart';

/// Victoria o derrota encima de la partida, con sus números.
class ResultadoPartidaOverlay extends StatelessWidget {
  const ResultadoPartidaOverlay({
    super.key,
    required this.estado,
    required this.alRepetir,
    required this.alSalir,
    this.alSiguiente,
    this.recompensa,
  });

  final EstadoPartida estado;
  final VoidCallback? alRepetir;
  final VoidCallback alSalir;
  final VoidCallback? alSiguiente;

  /// Texto de lo que se ganó para el progreso (monedas, estrellas nuevas).
  final String? recompensa;

  @override
  Widget build(BuildContext context) {
    final resultado = estado.resultado;
    if (resultado is PartidaEnCurso) return const SizedBox.shrink();
    final gano = resultado is PartidaGanada;
    final estrellas = resultado is PartidaGanada ? resultado.estrellas : 0;
    final (titulo, detalle) = switch (resultado) {
      PartidaGanada() => (
        '¡Ya quedó!',
        estrellas < 3
            ? '¡Te faltaron ${formatoMonedas(estado.nivel.metas[estrellas] - estado.monedas)} para la siguiente estrella!'
            : '¡Tres estrellas! Así se cocina.',
      ),
      PartidaPerdida(motivo: MotivoDerrota.clientesEnojados) => (
        '¡Se fueron enojados!',
        'Se te fueron 3 clientes. Los de poquita paciencia van primero.',
      ),
      PartidaPerdida(motivo: MotivoDerrota.metaNoAlcanzada) => (
        '¡Casi, casi!',
        'Te faltaron ${formatoMonedas(estado.nivel.metas.first - estado.monedas)} para la primera estrella.',
      ),
      PartidaEnCurso() => ('', ''),
    };

    return ColoredBox(
      color: CocinaColores.tintaMole.withValues(alpha: .6),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 30, bottom: 12),
          child: PanelMadera(
            titulo: titulo,
            colorListon: gano
                ? CocinaColores.verdeAguacate
                : CocinaColores.rojoJitomate,
            ancho: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (gano) EstrellasGanadas(estrellas: estrellas),
                Text(
                  detalle,
                  textAlign: TextAlign.center,
                  style: CocinaTexto.ui(tamano: 14, peso: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: [
                    DatoResultado(
                      icono: Icons.monetization_on_rounded,
                      texto: 'Monedas',
                      valor: formatoMonedas(estado.monedas),
                    ),
                    DatoResultado(
                      icono: Icons.favorite_rounded,
                      texto: 'Propinas',
                      valor: formatoMonedas(estado.propinas),
                    ),
                    DatoResultado(
                      icono: Icons.emoji_people_rounded,
                      texto: 'Clientes felices',
                      valor: '${estado.clientesAtendidos}',
                    ),
                    DatoResultado(
                      icono: Icons.bolt_rounded,
                      texto: 'Combo máximo',
                      valor: 'x${estado.comboMaximo}',
                    ),
                  ],
                ),
                if (recompensa != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    recompensa!,
                    textAlign: TextAlign.center,
                    style: CocinaTexto.ui(
                      tamano: 13,
                      peso: FontWeight.w700,
                      color: CocinaColores.moradoJamaica,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: BotonCaramelo(
                        texto: 'Salir',
                        color: CocinaColores.rojoJitomate,
                        alto: 50,
                        tamanoTexto: 19,
                        alPresionar: alSalir,
                      ),
                    ),
                    if (alRepetir != null) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: BotonCaramelo(
                          texto: gano ? 'Repetir' : 'Reintentar',
                          color: gano
                              ? CocinaColores.turquesaTalavera
                              : CocinaColores.verdeAguacate,
                          alto: 50,
                          tamanoTexto: 19,
                          alPresionar: alRepetir,
                        ),
                      ),
                    ],
                    if (gano && alSiguiente != null) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: BotonCaramelo(
                          texto: 'Siguiente',
                          alto: 50,
                          tamanoTexto: 19,
                          alPresionar: alSiguiente,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Las 3 estrellas cayendo una por una; las que faltan, punteadas.
class EstrellasGanadas extends StatelessWidget {
  const EstrellasGanadas({super.key, required this.estrellas});

  final int estrellas;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < 3; i++)
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: Duration(milliseconds: 500 + 400 * i),
              curve: Interval(i * .3, 1, curve: Curves.easeOutBack),
              builder: (context, t, child) => Opacity(
                opacity: t.clamp(0, 1),
                child: Transform.translate(
                  offset: Offset(0, -40 * (1 - t)),
                  child: child,
                ),
              ),
              child: Icon(
                Icons.star_rounded,
                size: i == 1 ? 64 : 50,
                color: i < estrellas
                    ? CocinaColores.amarilloMostaza
                    : CocinaColores.cremaTortilla,
                shadows: const [
                  Shadow(color: CocinaColores.tintaMole, blurRadius: 3),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class DatoResultado extends StatelessWidget {
  const DatoResultado({
    super.key,
    required this.icono,
    required this.texto,
    required this.valor,
  });

  final IconData icono;
  final String texto;
  final String valor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2CFA8), width: 2),
      ),
      child: Row(
        children: [
          Icon(icono, size: 20, color: CocinaColores.rosaMexicano),
          const SizedBox(width: 6),
          Expanded(child: Text(texto, style: CocinaTexto.ui(tamano: 12))),
          Text(valor, style: CocinaTexto.display(18)),
        ],
      ),
    );
  }
}

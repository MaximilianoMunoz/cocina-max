import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/arte/svg_truck.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/logo_cocina_max.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/truck_figura.dart';
import '../../jugador/domain/apariencia_chef.dart';
import '../../truck/domain/apariencia_truck.dart';
import '../../truck/domain/reglas_truck.dart';
import '../application/sesion_providers.dart';
import 'botones_cuenta.dart';

const _anchoPanel = 324.0;

/// Entrada rápida: jugar como invitado (sin formularios) o con Google o
/// Apple. El truck ya está abierto en la calle.
class EntradaScreen extends ConsumerWidget {
  const EntradaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entrar = ref.watch(entrarComoInvitadoProvider);
    final error = entrar.mensajeDeError;
    return FondoMenu(
      adornos: const [_Bienvenida()],
      child: Align(
        alignment: const Alignment(1, .1),
        child: SizedBox(
          width: _anchoPanel,
          child: Papel(
            radio: 22,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '¡Órale, a cocinar!',
                  textAlign: TextAlign.center,
                  style: CocinaTexto.display(27)
                      .copyWith(color: const Color(0xFFA3200F)),
                ),
                const SizedBox(height: 11),
                BotonCaramelo(
                  texto: entrar.isLoading ? 'Entrando…' : 'Jugar',
                  alto: 64,
                  radio: 22,
                  tamanoTexto: 34,
                  alPresionar: entrar.isLoading
                      ? null
                      : ref.read(entrarComoInvitadoProvider.notifier).entrar,
                ),
                const SizedBox(height: 14),
                Text(
                  error ?? 'O entra con tu cuenta y no pierdas tu avance',
                  textAlign: TextAlign.center,
                  style: CocinaTexto.ui(
                    tamano: 13,
                    peso: error == null ? FontWeight.w500 : FontWeight.w700,
                    color: error == null
                        ? CocinaColores.tintaApoyo
                        : const Color(0xFFA3200F),
                  ),
                ),
                const SizedBox(height: 10),
                const BotonesCuenta(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// El logo y, abajo, el truck abierto con su chef.
class _Bienvenida extends StatelessWidget {
  const _Bienvenida();

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final margen = margenDe(context);
      final libre = c.maxWidth - margen - _anchoPanel - 14;
      // El truck deja arriba lugar para el logo.
      final ancho = math.min(
        libre - margen * .6,
        (c.maxHeight - 168) * tamanoTruck.width / tamanoTruck.height,
      );
      final e = ancho / tamanoTruck.width;
      final x = (libre - ancho + margen * .4) / 2;
      const truck = AparienciaTruck();
      final colores = ReglasTruck.colores(truck);
      const pie = 38.0;
      final techo = pie + pisoTruck * e;
      return Stack(
        children: [
          Positioned(
            left: x - 48,
            bottom: pisoCalle - 24,
            child: SvgPicture.string(svgFarol, width: 108, height: 186),
          ),
          Positioned(
            left: x,
            width: ancho,
            top: 26,
            bottom: techo - 34 * e,
            child: Align(
              alignment: const Alignment(-.1, 0),
              child: LogoCocinaMax(
                alto: (c.maxHeight - techo - 20).clamp(110, 190),
              ),
            ),
          ),
          Positioned(
            left: x,
            bottom: pie - (tamanoTruck.height - pisoTruck) * e,
            child: TruckFigura(
              cuerpo: colores.cuerpo,
              toldoA: colores.toldoA,
              toldoB: colores.toldoB,
              mascota: MascotaTruck.hamburguesa,
              nombre: truck.nombre,
              chef: const AparienciaChef(),
              ancho: ancho,
            ),
          ),
        ],
      );
    },
  );
}

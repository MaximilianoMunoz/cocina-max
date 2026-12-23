import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../application/sesion_providers.dart';

/// Google y Apple (este solo en iPhone y iPad), con el botón oficial de
/// cada marca. Con sesión de invitado la cuenta se vincula (no se pierde el
/// avance). Debajo va el error, si lo hubo.
class BotonesCuenta extends ConsumerWidget {
  const BotonesCuenta({super.key, this.vincular = false, this.alto = 44});

  /// `true` en Ajustes: "Vincular con…" en vez de "Continuar con…".
  final bool vincular;
  final double alto;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cuenta = ref.watch(cuentaControllerProvider);
    final apple = ref.watch(appleDisponibleProvider);
    final control = ref.read(cuentaControllerProvider.notifier);
    final ocupado = cuenta.isLoading;
    final error = cuenta.mensajeDeError;
    final verbo = vincular ? 'Vincular' : 'Continuar';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BotonGoogle(
          texto: '$verbo con Google',
          alto: alto,
          alPresionar: ocupado ? null : control.entrarConGoogle,
        ),
        if (apple) ...[
          const SizedBox(height: 8),
          SizedBox(
            height: alto,
            child: SignInWithAppleButton(
              text: '$verbo con Apple',
              height: alto,
              borderRadius: const BorderRadius.all(Radius.circular(14)),
              onPressed: ocupado ? () {} : control.entrarConApple,
            ),
          ),
        ],
        if (error != null) ...[
          const SizedBox(height: 6),
          Text(
            error,
            textAlign: TextAlign.center,
            style: CocinaTexto.ui(
              tamano: 12,
              color: CocinaColores.rojoJitomate,
            ),
          ),
        ],
      ],
    );
  }
}

/// Botón "Continuar con Google" según la guía de marca de Google: fondo
/// blanco, borde gris y la "G" a 4 colores (copiado de Squeezade).
class BotonGoogle extends StatelessWidget {
  const BotonGoogle({
    super.key,
    required this.texto,
    required this.alPresionar,
    this.alto = 44,
  });

  final String texto;
  final VoidCallback? alPresionar;
  final double alto;

  static const _g = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 18 18">
  <path fill="#4285F4" d="M17.64 9.2045c0-.6381-.0573-1.2518-.1636-1.8409H9v3.4814h4.8436c-.2086 1.125-.8427 2.0782-1.7959 2.7164v2.2581h2.9087c1.7018-1.5668 2.6836-3.874 2.6836-6.615z"/>
  <path fill="#34A853" d="M9 18c2.43 0 4.4673-.806 5.9564-2.1805l-2.9087-2.2581c-.8059.54-1.8368.859-3.0477.859-2.344 0-4.3282-1.5831-5.036-3.7104H.9573v2.3318C2.4382 15.9832 5.4818 18 9 18z"/>
  <path fill="#FBBC05" d="M3.964 10.71c-.18-.54-.2822-1.1168-.2822-1.71s.1022-1.17.2822-1.71V4.9582H.9573C.3477 6.1732 0 7.5477 0 9s.3477 2.8268.9573 4.0418L3.964 10.71z"/>
  <path fill="#EA4335" d="M9 3.5795c1.3214 0 2.5077.4541 3.4405 1.346l2.5813-2.5814C13.4632.8918 11.426 0 9 0 5.4818 0 2.4382 2.0168.9573 4.9582L3.964 7.29C4.6718 5.1627 6.656 3.5795 9 3.5795z"/>
</svg>''';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: alto,
      child: OutlinedButton(
        onPressed: alPresionar,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFF747775), width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox.square(dimension: 20, child: SvgPicture.string(_g)),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                texto,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CocinaTexto.ui(
                  tamano: 15,
                  peso: FontWeight.w600,
                  color: const Color(0xFF1F1F1F),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

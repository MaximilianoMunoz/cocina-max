import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../application/sonido_providers.dart';
import '../../sonido/sonidos.dart';
import '../arte/svg_iconos.dart';
import '../arte/svg_lugares.dart';
import 'relieve.dart';
import 'texto_contorno.dart';

/// Lo que va de cada lado en las pantallas: los 40 del diseño, o más si la
/// cámara del teléfono necesita más.
double margenDe(BuildContext context) {
  final seguro = MediaQuery.viewPaddingOf(context);
  return math.max(40, math.max(seguro.left, seguro.right));
}

/// El fondo de un menú: un lugar de la colonia, a la medida de la pantalla.
/// Con él suena la música de los menús. [velo] lo oscurece para que
/// resalte lo de enfrente; [adornos] va sobre el fondo, sin márgenes.
class FondoMenu extends ConsumerStatefulWidget {
  const FondoMenu({
    super.key,
    required this.child,
    this.lugar = Lugar.calle,
    this.velo,
    this.adornos = const [],
  });

  final Widget child;
  final Lugar lugar;
  final Color? velo;
  final List<Widget> adornos;

  @override
  ConsumerState<FondoMenu> createState() => _FondoMenuState();
}

class _FondoMenuState extends ConsumerState<FondoMenu> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(sonidosProvider).musica(Musica.menu);
    });
  }

  @override
  Widget build(BuildContext context) {
    final velo = widget.velo;
    return Scaffold(
      backgroundColor: CocinaColores.moradoNoche,
      // El teclado tapa: cada pantalla con campos se acomoda sola.
      body: Stack(
        fit: StackFit.expand,
        children: [
          FondoLugar(widget.lugar),
          ...widget.adornos,
          if (velo != null) ColoredBox(color: velo),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: margenDe(context)),
            child: widget.child,
          ),
        ],
      ),
    );
  }
}

/// El dibujo de un lugar llenando su espacio.
class FondoLugar extends StatelessWidget {
  const FondoLugar(this.lugar, {super.key});

  final Lugar lugar;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => RepaintBoundary(
      child: SvgPicture.string(
        svgLugar(lugar, c.maxWidth, c.maxHeight),
        width: c.maxWidth,
        height: c.maxHeight,
        fit: BoxFit.fill,
      ),
    ),
  );
}

/// Volver + título, y a la derecha el saldo o lo que haga falta. [aviso] es
/// lo que no se pudo hacer (sale junto al título, sin mover lo demás).
class EncabezadoMenu extends StatelessWidget {
  const EncabezadoMenu({
    super.key,
    required this.titulo,
    required this.alVolver,
    this.derecha = const [],
    this.aviso,
  });

  final String titulo;
  final VoidCallback alVolver;
  final List<Widget> derecha;
  final String? aviso;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            BotonRedondo(
              icono: Icono.volver,
              etiqueta: 'Volver',
              alTocar: alVolver,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FittedBox(
                alignment: Alignment.centerLeft,
                fit: BoxFit.scaleDown,
                child: Row(
                  children: [
                    TextoContorno(
                      titulo,
                      tamano: 27,
                      color: Colors.white,
                      borde: const Color(0xFF2A0A3C),
                    ),
                    if (aviso != null) ...[
                      const SizedBox(width: 14),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 260),
                        child: AvisoError(aviso),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            for (final d in derecha) ...[const SizedBox(width: 7), d],
          ],
        ),
      ),
    );
  }
}

/// Superficie morada con orilla dorada: pastillas, avatares y selectores.
BoxDecoration decoracionNoche(double radio, {Color? color}) => BoxDecoration(
  color: color ?? CocinaColores.moradoNoche,
  borderRadius: BorderRadius.circular(radio),
  border: Border.all(color: CocinaColores.orillaDorada, width: 2),
  boxShadow: const [
    BoxShadow(color: Color(0x4D1A0A05), blurRadius: 6, offset: Offset(0, 3)),
  ],
);

/// Botón redondo morado con un ícono.
class BotonRedondo extends StatelessWidget {
  const BotonRedondo({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.alTocar,
    this.tam = 44,
  });

  final Icono icono;
  final String etiqueta;
  final VoidCallback alTocar;
  final double tam;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: alTocar,
    etiqueta: etiqueta,
    builder: (context, hundido) => Transform.scale(
      scale: hundido ? .93 : 1,
      child: Container(
        width: tam,
        height: tam,
        alignment: Alignment.center,
        decoration: decoracionNoche(tam / 2),
        child: IconoJuego(icono, tam: tam * .54),
      ),
    ),
  );
}

/// Pastilla de dato (monedas, chiles, estrellas). Con [alTocar] lleva un
/// "+" verde: ahí se consigue más.
class PildoraDato extends StatelessWidget {
  const PildoraDato({
    super.key,
    required this.icono,
    required this.texto,
    this.etiqueta,
    this.alTocar,
  });

  final Icono icono;
  final String texto;
  final String? etiqueta;
  final VoidCallback? alTocar;

  @override
  Widget build(BuildContext context) {
    final cuerpo = Container(
      height: 38,
      padding: EdgeInsets.only(left: 7, right: alTocar == null ? 13 : 4),
      decoration: decoracionNoche(19),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconoJuego(icono, tam: 25),
          const SizedBox(width: 6),
          Text(
            texto,
            style: CocinaTexto.display(18).copyWith(color: Colors.white),
          ),
          if (alTocar != null) ...[
            const SizedBox(width: 6),
            const IconoJuego(Icono.mas, tam: 26),
          ],
        ],
      ),
    );
    if (alTocar == null) {
      return Semantics(
        label: etiqueta,
        excludeSemantics: etiqueta != null,
        child: cuerpo,
      );
    }
    return Presionable(
      alPresionar: alTocar,
      etiqueta: '${etiqueta ?? texto}. Conseguir más',
      builder: (context, hundido) =>
          Transform.scale(scale: hundido ? .95 : 1, child: cuerpo),
    );
  }
}

/// Selector de una sola opción en fila. [noche]: morado (sobre el fondo);
/// si no, va dentro de un papel.
class Selector<T> extends StatelessWidget {
  const Selector({
    super.key,
    required this.opciones,
    required this.elegida,
    required this.alElegir,
    this.noche = false,
    this.alto = 36,
    this.tamanoTexto = 15,
    this.tonos,
  });

  /// Valor, texto y, si lleva, su ícono.
  final List<(T, String, Icono?)> opciones;
  final T elegida;
  final void Function(T) alElegir;
  final bool noche;
  final double alto;
  final double tamanoTexto;

  /// De qué color es la elegida (sin él, blanca).
  final Tonos? Function(T)? tonos;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: alto,
      padding: const EdgeInsets.all(3),
      decoration: noche
          ? decoracionNoche(alto * .37)
          : BoxDecoration(
              color: const Color(0xFFEAD3AE),
              borderRadius: BorderRadius.circular(13),
            ),
      child: Row(
        children: [
          for (final (valor, texto, icono) in opciones)
            Expanded(
              // Las palabras largas se llevan más espacio.
              flex: texto.length + (icono == null ? 6 : 9),
              child: Presionable(
                alPresionar: () => alElegir(valor),
                etiqueta: texto,
                elegido: valor == elegida,
                builder: (context, _) =>
                    _opcion(texto, icono, valor == elegida, tonos?.call(valor)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _opcion(String texto, Icono? icono, bool puesta, Tonos? t) {
    final tinta = puesta
        ? (t == null
              ? (noche ? CocinaColores.moradoNoche : CocinaColores.tintaTitulo)
              : (t.oscura ? t.linea : Colors.white))
        : (noche ? Colors.white : const Color(0xFF7A4A2E));
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: puesta
            ? (t?.base ?? (noche ? const Color(0xFFFFFDF6) : Colors.white))
            : Colors.transparent,
        borderRadius: BorderRadius.circular(noche ? alto * .3 : 10),
        boxShadow: [
          if (puesta)
            BoxShadow(
              color:
                  t?.linea ??
                  (noche ? const Color(0xFF2A0A3C) : const Color(0xFFC9A06A)),
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icono != null) ...[
              IconoJuego(icono, tam: tamanoTexto + 3),
              const SizedBox(width: 4),
            ],
            Text(
              texto,
              maxLines: 1,
              style: CocinaTexto.display(tamanoTexto).copyWith(color: tinta),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bolita roja con un número (cosas nuevas por ver).
class Globito extends StatelessWidget {
  const Globito(this.texto, {super.key, this.color, this.tam = 20});

  final String texto;
  final Color? color;
  final double tam;

  @override
  Widget build(BuildContext context) => Container(
    height: tam,
    constraints: BoxConstraints(minWidth: tam),
    padding: const EdgeInsets.symmetric(horizontal: 4),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color ?? CocinaColores.rojoJitomate,
      borderRadius: BorderRadius.circular(tam / 2),
      border: Border.all(color: Colors.white, width: 2),
    ),
    child: Text(
      texto,
      style: CocinaTexto.display(tam * .54)
          .copyWith(color: Colors.white, height: 1),
    ),
  );
}

/// Precio: moneda o chile y la cantidad.
class Precio extends StatelessWidget {
  const Precio({
    super.key,
    this.monedas,
    this.chiles,
    this.tamano = 15,
    this.color = CocinaColores.tintaTitulo,
  });

  /// Uno de los dos.
  final String? monedas;
  final int? chiles;
  final double tamano;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconoJuego(
        chiles == null ? Icono.moneda : Icono.chile,
        tam: tamano * 1.35,
      ),
      SizedBox(width: tamano * .25),
      Text(
        chiles == null ? monedas ?? '' : '$chiles',
        style: CocinaTexto.display(tamano).copyWith(color: color),
      ),
    ],
  );
}

/// El aviso de algo que no se pudo (sale arriba, debajo del encabezado).
class AvisoError extends StatelessWidget {
  const AvisoError(this.mensaje, {super.key});

  final String? mensaje;

  @override
  Widget build(BuildContext context) {
    final mensaje = this.mensaje;
    if (mensaje == null) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFFFE9E2),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: CocinaColores.rojoJitomate, width: 2),
        ),
        child: Text(
          mensaje,
          textAlign: TextAlign.center,
          style: CocinaTexto.ui(
            tamano: 13,
            peso: FontWeight.w700,
            color: const Color(0xFF8A1A0C),
          ),
        ),
      ),
    );
  }
}

/// El campo de texto de la app: blanco con orilla de madera, verde al
/// escribir.
InputDecoration decoracionCampo({String? pista}) {
  OutlineInputBorder orilla(Color color, double ancho) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color, width: ancho),
  );
  return InputDecoration(
    hintText: pista,
    hintStyle: CocinaTexto.display(19).copyWith(color: const Color(0xFFC9B49A)),
    counterText: '',
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
    filled: true,
    fillColor: Colors.white,
    enabledBorder: orilla(const Color(0xFFC9A06A), 2),
    focusedBorder: orilla(const Color(0xFF3F8A1B), 3),
  );
}

/// Un aviso corto de que algo salió bien; se quita solo.
void avisar(BuildContext context, String texto) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 2200),
        content: Text(texto, textAlign: TextAlign.center),
      ),
    );
}

/// Texto subrayado que se toca, para lo que casi no se usa.
class Enlace extends StatelessWidget {
  const Enlace(
    this.texto, {
    super.key,
    required this.alTocar,
    this.color = const Color(0xFF7A5C48),
  });

  final String texto;
  final VoidCallback? alTocar;
  final Color color;

  @override
  Widget build(BuildContext context) => Presionable(
    alPresionar: alTocar,
    etiqueta: texto,
    builder: (context, hundido) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 9),
      child: Opacity(
        opacity: hundido ? .6 : 1,
        child: Text(
          texto,
          style: CocinaTexto.ui(tamano: 13, peso: FontWeight.w700, color: color)
              .copyWith(
                decoration: TextDecoration.underline,
                decorationColor: color,
              ),
        ),
      ),
    ),
  );
}

/// Interruptor de prendido y apagado.
class Interruptor extends StatelessWidget {
  const Interruptor({
    super.key,
    required this.prendido,
    required this.etiqueta,
    required this.alCambiar,
  });

  final bool prendido;
  final String etiqueta;
  final void Function(bool) alCambiar;

  @override
  Widget build(BuildContext context) => Semantics(
    toggled: prendido,
    label: etiqueta,
    excludeSemantics: true,
    onTap: () => alCambiar(!prendido),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => alCambiar(!prendido),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 72,
          height: 36,
          padding: const EdgeInsets.all(1),
          alignment: prendido ? Alignment.centerRight : Alignment.centerLeft,
          decoration: BoxDecoration(
            color: prendido ? const Color(0xFF5DB52E) : const Color(0xFFB8A894),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: CocinaColores.tintaTitulo, width: 2),
          ),
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: CocinaColores.tintaTitulo, width: 2),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Color(0xFFE9DCC6)],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

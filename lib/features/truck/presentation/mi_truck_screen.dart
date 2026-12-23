import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/arte_comun.dart';
import '../../../shared/presentation/arte/cocina/svg_barra.dart';
import '../../../shared/presentation/arte/svg_cocina.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/arte/svg_lugares.dart';
import '../../../shared/presentation/arte/svg_truck.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/papel.dart';
import '../../../shared/presentation/widgets/relieve.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/equipo.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../jugador/presentation/barra_jugador.dart';
import '../../partida/presentation/textos_partida.dart';
import '../domain/apariencia_truck.dart';
import '../domain/catalogo_truck.dart';
import '../domain/filtro_nombres.dart';
import '../domain/reglas_truck.dart';
import 'truck_del_jugador.dart';
import 'ventana_cocina.dart';

/// Mi truck, en el taller: por fuera (pintura, toldo, letrero del techo y
/// nombre) o por dentro (la mesa y los adornos). Todo es de adorno; lo que
/// no se tiene se prueba primero y luego se compra.
class MiTruckScreen extends ConsumerStatefulWidget {
  const MiTruckScreen({super.key, this.porDentro = false});

  final bool porDentro;

  @override
  ConsumerState<MiTruckScreen> createState() => _MiTruckScreenState();
}

class _MiTruckScreenState extends ConsumerState<MiTruckScreen> {
  late var _porDentro = widget.porDentro;
  var _nombrando = false;

  /// Lo que se está probando sin tenerlo (tipo e id), para comprarlo.
  (TipoCosmetico, String)? _previa;
  final _nombre = TextEditingController();
  final _llaveCampo = GlobalKey();
  String? _errorNombre;

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  ProgresoController get _control =>
      ref.read(progresoControllerProvider.notifier);

  void _elegir(PerfilJugador p, TipoCosmetico t, String id) {
    if (ReglasTruck.tiene(p, t, id)) {
      setState(() => _previa = null);
      _control.ponerCosmetico(t, id);
    } else {
      setState(() => _previa = _previa == (t, id) ? null : (t, id));
    }
  }

  /// La apariencia con lo que se está probando puesto.
  AparienciaTruck _conPrevia(AparienciaTruck t) {
    final previa = _previa;
    if (previa == null) return t;
    final (tipo, id) = previa;
    return switch (tipo) {
      TipoCosmetico.pintura => t.copyWith(pintura: id),
      TipoCosmetico.toldo => t.copyWith(toldo: id),
      TipoCosmetico.estilo => t.copyWith(estilo: id),
      TipoCosmetico.adorno => t.copyWith(
        adornos: {...t.adornos, CatalogoTruck.buscar(tipo, id)!.lugar!: id},
      ),
    };
  }

  Future<void> _comprar(TipoCosmetico t, String id, bool conChiles) async {
    final ok = await _control.comprarCosmetico(t, id, conChiles: conChiles);
    if (ok && mounted) setState(() => _previa = null);
  }

  Future<void> _guardarNombre() async {
    final texto = _nombre.text.trim();
    if (!FiltroNombres.esLimpio(texto)) {
      setState(() => _errorNombre = 'Ese nombre no se puede. Prueba con otro.');
      return;
    }
    setState(() {
      _errorNombre = null;
      _nombrando = false;
    });
    FocusScope.of(context).unfocus();
    await _control.nombrarTruck(texto);
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilProvider).value;
    final compra = ref.watch(progresoControllerProvider);
    if (perfil == null) {
      return const FondoMenu(
        lugar: Lugar.taller,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final probado = _conPrevia(perfil.truck);
    final truck = _nombrando ? probado.copyWith(nombre: _nombre.text) : probado;
    final campo = _CampoNombre(
      key: _llaveCampo,
      control: _nombre,
      error: _errorNombre,
      alCambiar: () => setState(() => _errorNombre = null),
      alTerminar: _guardarNombre,
    );

    // Con el teclado abierto solo cabe el truck, el campo y "Listo".
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      return FondoMenu(
        lugar: Lugar.taller,
        child: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TruckDelJugador(truck: truck, ancho: 200),
              const SizedBox(width: 14),
              Expanded(child: Papel(child: campo)),
              const SizedBox(width: 14),
              BotonCaramelo(
                texto: 'Listo',
                alto: 48,
                ancho: 104,
                alPresionar: _guardarNombre,
              ),
            ],
          ),
        ),
      );
    }

    final previa = _previa;
    final probando = previa == null
        ? null
        : CatalogoTruck.buscar(previa.$1, previa.$2);
    int pieza(Equipo e) => ReglasProgreso.piezaDe(perfil, e) + 1;
    return FondoMenu(
      lugar: Lugar.taller,
      adornos: [
        if (_porDentro)
          _TallerPorDentro(
            cocina: VentanaCocina(
              truck: truck,
              plancha: pieza(Equipo.plancha),
              freidora: pieza(Equipo.freidora),
              aguas: pieza(Equipo.aguas),
            ),
          )
        else
          _TallerPorFuera(truck: truck),
      ],
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Mi truck',
            aviso: compra.mensajeDeError,
            alVolver: () => const InicioRoute().go(context),
            derecha: const [Saldo()],
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: _anchoPanel,
                height: 306,
                child: Papel(
                  padding: const EdgeInsets.all(12),
                  child: _nombrando
                      ? _PanelNombre(
                          campo: campo,
                          alGuardar: compra.isLoading ? null : _guardarNombre,
                          alCancelar: () => setState(() {
                            _nombrando = false;
                            _errorNombre = null;
                          }),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Selector(
                              opciones: const [
                                (false, 'Por fuera', null),
                                (true, 'Por dentro', null),
                              ],
                              elegida: _porDentro,
                              alElegir: (v) => setState(() {
                                _porDentro = v;
                                _previa = null;
                              }),
                            ),
                            const SizedBox(height: 5),
                            Expanded(
                              child: _porDentro
                                  ? _Dentro(
                                      perfil: perfil,
                                      truck: truck,
                                      alElegir: (t, id) =>
                                          _elegir(perfil, t, id),
                                    )
                                  : _Fuera(
                                      perfil: perfil,
                                      truck: truck,
                                      alElegir: (t, id) =>
                                          _elegir(perfil, t, id),
                                      alMascota: (m) {
                                        setState(() => _previa = null);
                                        _control.ponerMascota(m);
                                      },
                                      alNombrar: () => setState(() {
                                        _nombre.text = perfil.truck.nombre;
                                        _nombrando = true;
                                      }),
                                    ),
                            ),
                            const SizedBox(height: 5),
                            if (probando != null)
                              _Llevatelo(
                                cosa: probando,
                                alComprar: compra.isLoading
                                    ? null
                                    : () => _comprar(
                                        previa!.$1,
                                        previa.$2,
                                        probando.chiles > 0,
                                      ),
                              )
                            else
                              const _YaPuesto(),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

const _anchoPanel = 296.0;

/// Lo que queda libre a la izquierda del panel.
double _libre(BuildContext context, double ancho) =>
    ancho - margenDe(context) - _anchoPanel;

/// El truck sobre la rampa, con la lámpara y los botes de pintura.
class _TallerPorFuera extends StatelessWidget {
  const _TallerPorFuera({required this.truck});

  final AparienciaTruck truck;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final libre = _libre(context, c.maxWidth);
      final ancho = math.min(libre - 44, (c.maxHeight - 92) * 460 / 290);
      final x = (libre - ancho) / 2 + 2;
      final e = ancho / 460;
      return Stack(
        children: [
          Positioned(
            left: x + 232 * e - 250,
            top: -2,
            child: SvgPicture.string(
              svgLampara(c.maxHeight - 142),
              width: 500,
              height: c.maxHeight - 82,
            ),
          ),
          Positioned(
            left: 22,
            bottom: 262 * e,
            child: SvgPicture.string(svgRepisaPintura, width: 154, height: 46),
          ),
          Positioned(
            left: x + 2 * e,
            bottom: 22,
            child: SvgPicture.string(svgRampa, width: 456 * e, height: 40 * e),
          ),
          Positioned(
            left: x,
            bottom: 22 + 13 * e,
            child: TruckDelJugador(truck: truck, ancho: ancho),
          ),
        ],
      );
    },
  );
}

/// La cocina en grande, como se ve al cocinar.
class _TallerPorDentro extends StatelessWidget {
  const _TallerPorDentro({required this.cocina});

  final Widget cocina;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final m = margenDe(context);
      return Stack(
        children: [
          Positioned(
            left: m,
            width: _libre(context, c.maxWidth) - m - 18,
            top: 56,
            bottom: 0,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  cocina,
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 5, 16, 6),
                    decoration: decoracionNoche(16),
                    child: Text(
                      'Así se ve al cocinar',
                      style: CocinaTexto.display(15)
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 3),
    child: Text(
      texto,
      style: CocinaTexto.ui(
        tamano: 12.5,
        peso: FontWeight.w700,
        color: CocinaColores.tintaApoyo,
      ).copyWith(height: 1.15),
    ),
  );
}

String _precio(Cosmetico c) =>
    c.chiles > 0 ? '${c.chiles} chiles' : formatoMonedas(c.monedas);

/// Un cosmético para tocar: su dibujo, en verde si está puesto y con su
/// precio si todavía no es tuyo.
class MuestraCosmetico extends StatelessWidget {
  const MuestraCosmetico({
    super.key,
    required this.etiqueta,
    required this.puesto,
    required this.precio,
    required this.alTocar,
    required this.child,
    this.alto = 44,
  });

  final String etiqueta;
  final bool puesto;

  /// `null` si ya se tiene.
  final String? precio;
  final VoidCallback alTocar;
  final Widget child;
  final double alto;

  @override
  Widget build(BuildContext context) {
    final precio = this.precio;
    return Presionable(
      alPresionar: alTocar,
      etiqueta: precio == null ? etiqueta : '$etiqueta, cuesta $precio',
      elegido: puesto,
      builder: (context, hundido) => Transform.scale(
        scale: hundido ? .95 : 1,
        child: Container(
          height: alto,
          decoration: BoxDecoration(
            color: puesto ? const Color(0xFFE6F8D3) : Colors.white,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: puesto ? const Color(0xFF3F8A1B) : const Color(0xFFC9A06A),
              width: puesto ? 3 : 2,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              4,
              puesto ? 1 : 2,
              4,
              precio == null ? 1 : 2,
            ),
            child: Column(
              children: [
                Expanded(child: Center(child: child)),
                if (precio != null)
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      precio,
                      style: CocinaTexto.display(
                        10.5,
                      ).copyWith(color: const Color(0xFF7A4A2E), height: 1.15),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Muestras del mismo ancho en una fila.
class _Fila extends StatelessWidget {
  const _Fila(this.muestras);

  final List<Widget> muestras;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (final (i, m) in muestras.indexed) ...[
        if (i > 0) const SizedBox(width: 6),
        Expanded(child: m),
      ],
    ],
  );
}

class _Fuera extends StatelessWidget {
  const _Fuera({
    required this.perfil,
    required this.truck,
    required this.alElegir,
    required this.alMascota,
    required this.alNombrar,
  });

  final PerfilJugador perfil;
  final AparienciaTruck truck;
  final void Function(TipoCosmetico t, String id) alElegir;
  final void Function(String mascota) alMascota;
  final VoidCallback alNombrar;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Titulo('Pintura'),
          _Fila([
            for (final c in CatalogoTruck.pinturas)
              MuestraCosmetico(
                etiqueta: 'Pintura ${c.nombre}',
                puesto: truck.pintura == c.id,
                precio: ReglasTruck.tiene(perfil, TipoCosmetico.pintura, c.id)
                    ? null
                    : _precio(c),
                alTocar: () => alElegir(TipoCosmetico.pintura, c.id),
                child: SvgPicture.string(_lata(c.colores.first)),
              ),
          ]),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Titulo('Toldo'),
          _Fila([
            for (final c in CatalogoTruck.toldos)
              MuestraCosmetico(
                etiqueta: 'Toldo ${c.nombre}',
                puesto: truck.toldo == c.id,
                precio: ReglasTruck.tiene(perfil, TipoCosmetico.toldo, c.id)
                    ? null
                    : _precio(c),
                alTocar: () => alElegir(TipoCosmetico.toldo, c.id),
                child: SvgPicture.string(_minitoldo(c.colores), height: 27),
              ),
          ]),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Titulo('Letrero del techo'),
          Row(
            children: [
              for (final (id, nombre) in const [
                ('hamburguesa', 'hamburguesa'),
                ('hotDog', 'hot dog'),
                ('taco', 'taco'),
              ]) ...[
                Expanded(
                  child: Opacity(
                    opacity: ReglasTruck.tieneMascota(perfil, id) ? 1 : .55,
                    child: MuestraCosmetico(
                      etiqueta: 'Letrero de $nombre',
                      puesto: truck.mascota == id,
                      precio: ReglasTruck.tieneMascota(perfil, id)
                          ? null
                          : 'Con su menú',
                      alTocar: () => alMascota(id),
                      child: SvgPicture.string(svgMascota(mascotaTruck(id))),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
              ],
              BotonCaramelo(
                texto: 'Nombre',
                etiqueta: 'Cambiar el nombre del truck',
                icono: const IconoJuego(Icono.lapiz, tam: 17),
                tonos: Tonos.crema,
                alto: 42,
                ancho: 90,
                radio: 13,
                tamanoTexto: 13.5,
                alPresionar: alNombrar,
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class _Dentro extends StatelessWidget {
  const _Dentro({
    required this.perfil,
    required this.truck,
    required this.alElegir,
  });

  final PerfilJugador perfil;
  final AparienciaTruck truck;
  final void Function(TipoCosmetico t, String id) alElegir;

  @override
  Widget build(BuildContext context) {
    Widget adorno(Cosmetico c) => MuestraCosmetico(
      etiqueta: c.nombre,
      puesto: truck.adornos[c.lugar] == c.id,
      precio: ReglasTruck.tiene(perfil, TipoCosmetico.adorno, c.id)
          ? null
          : _precio(c),
      alto: 48,
      alTocar: () => alElegir(TipoCosmetico.adorno, c.id),
      child: SvgPicture.string(svgAdorno(c.id)),
    );
    const adornos = CatalogoTruck.adornos;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Titulo('Cocina'),
        _Fila([
          for (final c in CatalogoTruck.estilos)
            MuestraCosmetico(
              etiqueta: 'Cocina ${c.nombre}',
              puesto: truck.estilo == c.id,
              precio: ReglasTruck.tiene(perfil, TipoCosmetico.estilo, c.id)
                  ? null
                  : _precio(c),
              alto: 56,
              alTocar: () => alElegir(TipoCosmetico.estilo, c.id),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SvgPicture.string(
                  svgBarra(c.id, ancho: 440),
                  width: 82,
                  height: 42,
                  fit: BoxFit.cover,
                ),
              ),
            ),
        ]),
        const Spacer(),
        const _Titulo('Adornos'),
        _Fila([for (final c in adornos.take(5)) adorno(c)]),
        const SizedBox(height: 6),
        _Fila([
          for (final c in adornos.skip(5)) adorno(c),
          for (var i = adornos.length; i < 10; i++) const SizedBox(),
        ]),
        const Spacer(),
      ],
    );
  }
}

/// Lo que estás probando se compra aquí mismo.
class _Llevatelo extends StatelessWidget {
  const _Llevatelo({required this.cosa, required this.alComprar});

  final Cosmetico cosa;
  final VoidCallback? alComprar;

  @override
  Widget build(BuildContext context) => BotonCaramelo(
    texto: 'Llévatelo',
    etiqueta: 'Comprar ${cosa.nombre} por ${_precio(cosa)}',
    detalle: Precio(
      monedas: formatoMonedas(cosa.monedas),
      chiles: cosa.chiles > 0 ? cosa.chiles : null,
      tamano: 18,
      color: const Color(0xFFFFE680),
    ),
    alto: 40,
    radio: 14,
    tamanoTexto: 18,
    alPresionar: alComprar,
  );
}

class _YaPuesto extends StatelessWidget {
  const _YaPuesto();

  @override
  Widget build(BuildContext context) => Container(
    height: 40,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFFE6F8D3),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFF5DB52E), width: 2),
    ),
    child: Text(
      'Así lo ven tus amigos',
      style: CocinaTexto.display(16).copyWith(color: const Color(0xFF22500B)),
    ),
  );
}

class _PanelNombre extends StatelessWidget {
  const _PanelNombre({
    required this.campo,
    required this.alGuardar,
    required this.alCancelar,
  });

  final Widget campo;
  final VoidCallback? alGuardar;
  final VoidCallback alCancelar;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        '¿Cómo se llama tu truck?',
        style: CocinaTexto.display(19)
            .copyWith(color: CocinaColores.tintaTitulo),
      ),
      const SizedBox(height: 10),
      campo,
      const Spacer(),
      Row(
        children: [
          BotonCaramelo(
            texto: 'Cancelar',
            tonos: Tonos.crema,
            alto: 44,
            ancho: 112,
            tamanoTexto: 16,
            alPresionar: alCancelar,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: BotonCaramelo(
              texto: 'Guardar',
              alto: 44,
              alPresionar: alGuardar,
            ),
          ),
        ],
      ),
      const SizedBox(height: 4),
    ],
  );
}

class _CampoNombre extends StatelessWidget {
  const _CampoNombre({
    super.key,
    required this.control,
    required this.error,
    required this.alCambiar,
    required this.alTerminar,
  });

  final TextEditingController control;
  final String? error;
  final VoidCallback alCambiar;
  final VoidCallback alTerminar;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: control,
        autofocus: true,
        maxLength: ReglasTruck.largoNombre,
        textAlign: TextAlign.center,
        textInputAction: TextInputAction.done,
        textCapitalization: TextCapitalization.words,
        style: CocinaTexto.display(21)
            .copyWith(color: CocinaColores.tintaTitulo),
        onChanged: (_) => alCambiar(),
        onSubmitted: (_) => alTerminar(),
        decoration: decoracionCampo(pista: 'Mi truck'),
      ),
      const SizedBox(height: 7),
      Text(
        error ??
            'Hasta ${ReglasTruck.largoNombre} letras (llevas ${control.text.length}). Sin groserías.',
        style: CocinaTexto.ui(
          tamano: 12.5,
          peso: FontWeight.w600,
          color: error == null
              ? CocinaColores.tintaApoyo
              : const Color(0xFFB92A17),
        ),
      ),
    ],
  );
}

final _latas = <String, String>{};

/// Un bote de pintura de [color].
String _lata(String color) => _latas.putIfAbsent(
  color,
  () => documento(
    '-19 -41 38 45',
    '${trazo('M-15 -26Q0 -48 15 -26', '#6E7F89', 2)}'
        '<rect x="-15" y="-27" width="30" height="29" rx="3" fill="#DCE5EA" stroke="#33434D" stroke-width="1.5"/>'
        '<rect x="-15" y="-19" width="30" height="15" fill="$color"/>'
        '<ellipse cy="-27" rx="15" ry="4.5" fill="$color" stroke="#33434D" stroke-width="1.5"/>'
        '<path d="M4 -25v12a3.5 3.5 0 0 0 7 0v-13z" fill="$color"/>'
        '${trazo('M-11 -20v14', '#FFFFFF', 2.6, ' opacity=".5"')}',
  ),
);

/// Un pedacito de toldo con sus dos colores.
String _minitoldo(List<String> colores) => _latas.putIfAbsent(
  colores.join(),
  () => documento('0 0 44 26', () {
    final (a, b) = (colores.last, colores.first);
    final linea = oscuro(a, .5);
    return '${[for (var i = 0; i < 5; i++) '<path d="M${2 + i * 8} 2h8v17a4 4 0 0 1 -8 0z" fill="${i.isEven ? a : b}"/>'].join()}'
        '<path d="M2 2h40v17a4 4 0 0 1 -8 0a4 4 0 0 1 -8 0a4 4 0 0 1 -8 0a4 4 0 0 1 -8 0a4 4 0 0 1 -8 0z" fill="none" stroke="$linea" stroke-width="1.7" stroke-linejoin="round"/>';
  }()),
);

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/presentation/arte/svg_cocina.dart';
import '../../../shared/presentation/arte/svg_truck.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../../shared/presentation/widgets/chile_de_oro.dart';
import '../../../shared/presentation/widgets/menu.dart';
import '../../../shared/presentation/widgets/texto_contorno.dart';
import '../../../shared/presentation/widgets/truck_figura.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/perfil_jugador.dart';
import '../../jugador/presentation/equipo_screen.dart';
import '../../partida/presentation/textos_partida.dart';
import '../domain/apariencia_truck.dart';
import '../domain/catalogo_truck.dart';
import '../domain/filtro_nombres.dart';
import '../domain/reglas_truck.dart';

enum _Seccion { exterior, cocina, nombre }

/// Mi truck: pintura, toldo y letrero del techo (por fuera), estilo y
/// adornos de la cocina (por dentro) y el nombre. Todo es de adorno. Lo
/// que no se tiene se ve primero en vista previa, con su precio.
class MiTruckScreen extends ConsumerStatefulWidget {
  const MiTruckScreen({super.key});

  @override
  ConsumerState<MiTruckScreen> createState() => _MiTruckScreenState();
}

class _MiTruckScreenState extends ConsumerState<MiTruckScreen> {
  var _seccion = _Seccion.exterior;

  /// Lo que se está viendo sin tenerlo (tipo e id), para comprarlo.
  (TipoCosmetico, String)? _previa;
  final _nombre = TextEditingController();
  final _llaveCampo = GlobalKey();
  String? _errorNombre;

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  void _elegir(PerfilJugador p, TipoCosmetico t, String id) {
    final control = ref.read(progresoControllerProvider.notifier);
    if (ReglasTruck.tiene(p, t, id)) {
      setState(() => _previa = null);
      control.ponerCosmetico(t, id);
    } else {
      setState(() => _previa = (t, id));
    }
  }

  /// La apariencia con lo de la vista previa puesto.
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

  Future<void> _guardarNombre() async {
    final texto = _nombre.text.trim();
    if (!FiltroNombres.esLimpio(texto)) {
      setState(() => _errorNombre = 'Ese nombre no se puede. Prueba con otro.');
      return;
    }
    setState(() => _errorNombre = null);
    FocusScope.of(context).unfocus();
    await ref.read(progresoControllerProvider.notifier).nombrarTruck(texto);
  }

  @override
  Widget build(BuildContext context) {
    final perfil = ref.watch(perfilProvider).value;
    final compra = ref.watch(progresoControllerProvider);
    if (perfil == null) {
      return const FondoMenu(
        calle: false,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_nombre.text.isEmpty && perfil.truck.nombre.isNotEmpty) {
      _nombre.text = perfil.truck.nombre;
    }
    final truck = _conPrevia(perfil.truck);
    final colores = ReglasTruck.colores(truck);
    final campo = TextField(
      key: _llaveCampo,
      controller: _nombre,
      maxLength: ReglasTruck.largoNombre,
      textAlign: TextAlign.center,
      style: CocinaTexto.display(20),
      textInputAction: TextInputAction.done,
      onChanged: (_) => setState(() {}),
      onSubmitted: (_) => _guardarNombre(),
      decoration: InputDecoration(
        labelText: 'Nombre del truck',
        counterText: '${_nombre.text.length}/${ReglasTruck.largoNombre}',
        filled: true,
        fillColor: CocinaColores.cremaTortilla,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: CocinaColores.tintaMole,
            width: 3,
          ),
        ),
      ),
    );

    // Con el teclado abierto: el letrero, el campo y "Listo" arriba.
    if (MediaQuery.viewInsetsOf(context).bottom > 0) {
      return FondoMenu(
        calle: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(40, 8, 40, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TruckFigura(
                cuerpo: colores.cuerpo,
                toldoA: colores.toldoA,
                toldoB: colores.toldoB,
                mascota: mascotaTruck(truck.mascota),
                nombre: _nombre.text,
                ancho: 150,
              ),
              const SizedBox(width: 12),
              Expanded(child: campo),
              const SizedBox(width: 12),
              BotonCaramelo(
                texto: 'Listo',
                alto: 46,
                tamanoTexto: 18,
                alPresionar: _guardarNombre,
              ),
            ],
          ),
        ),
      );
    }

    final previa = _previa;
    final cosaPrevia = previa == null
        ? null
        : CatalogoTruck.buscar(previa.$1, previa.$2);
    return FondoMenu(
      calle: false,
      child: Column(
        children: [
          EncabezadoMenu(
            titulo: 'Mi truck',
            alVolver: () => const InicioRoute().go(context),
            derecha: [
              PildoraDato(
                icono: Icons.monetization_on_rounded,
                texto: formatoMonedas(perfil.monedas),
              ),
              const SizedBox(width: 8),
              PildoraDato(
                figura: const ChileDeOro(),
                texto: '${perfil.chiles}',
              ),
            ],
          ),
          SizedBox(
            height: 20,
            child: compra.mensajeDeError == null
                ? null
                : Text(
                    compra.mensajeDeError!,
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
                  SizedBox(
                    width: 96,
                    child: Column(
                      children: [
                        for (final s in _Seccion.values)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Pestana(
                              texto: switch (s) {
                                _Seccion.exterior => 'Exterior',
                                _Seccion.cocina => 'Cocina',
                                _Seccion.nombre => 'Nombre',
                              },
                              activa: _seccion == s,
                              alTocar: () => setState(() {
                                _seccion = s;
                                _previa = null;
                              }),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Vista previa: el truck por fuera o la cocina.
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Center(
                            child: _seccion == _Seccion.cocina
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: SvgPicture.string(
                                      svgCocinaPorDentro(
                                        estilo: truck.estilo,
                                        adornos: truck.adornos,
                                      ),
                                    ),
                                  )
                                : LayoutBuilder(
                                    builder: (context, caja) => TruckFigura(
                                      cuerpo: colores.cuerpo,
                                      toldoA: colores.toldoA,
                                      toldoB: colores.toldoB,
                                      mascota: mascotaTruck(truck.mascota),
                                      nombre: _seccion == _Seccion.nombre
                                          ? _nombre.text
                                          : truck.nombre,
                                      ancho: (caja.maxHeight * 360 / 230).clamp(
                                        0.0,
                                        caja.maxWidth,
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                        if (cosaPrevia != null)
                          BarraPrevia(
                            cosa: cosaPrevia,
                            alComprar: compra.isLoading
                                ? null
                                : (conChiles) async {
                                    final ok = await ref
                                        .read(
                                          progresoControllerProvider.notifier,
                                        )
                                        .comprarCosmetico(
                                          previa!.$1,
                                          previa.$2,
                                          conChiles: conChiles,
                                        );
                                    if (ok && mounted) {
                                      setState(() => _previa = null);
                                    }
                                  },
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 300,
                    child: _Panel(
                      child: switch (_seccion) {
                        _Seccion.exterior => _Exterior(
                          perfil: perfil,
                          truck: truck,
                          alElegir: (t, id) => _elegir(perfil, t, id),
                          alMascota: (m) {
                            setState(() => _previa = null);
                            ref
                                .read(progresoControllerProvider.notifier)
                                .ponerMascota(m);
                          },
                        ),
                        _Seccion.cocina => _Cocina(
                          perfil: perfil,
                          truck: truck,
                          alElegir: (t, id) => _elegir(perfil, t, id),
                        ),
                        _Seccion.nombre => Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            campo,
                            const SizedBox(height: 6),
                            Text(
                              _errorNombre ?? 'Hasta 20 letras; si es largo, la letra se achica para caber. Sin groserías.',
                              style: CocinaTexto.ui(
                                tamano: 12,
                                peso: FontWeight.w600,
                                color: _errorNombre == null
                                    ? const Color(0xFF6B4A36)
                                    : CocinaColores.rojoJitomate,
                              ),
                            ),
                            const Spacer(),
                            BotonCaramelo(
                              texto: 'Guardar nombre',
                              alto: 46,
                              tamanoTexto: 18,
                              alPresionar: compra.isLoading
                                  ? null
                                  : _guardarNombre,
                            ),
                          ],
                        ),
                      },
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

/// La mascota del letrero según su id guardado.
MascotaTruck mascotaTruck(String id) => switch (id) {
  'hotDog' => MascotaTruck.hotDog,
  'taco' => MascotaTruck.taco,
  _ => MascotaTruck.hamburguesa,
};

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: CocinaColores.cremaTortilla,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
      boxShadow: const [
        BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 3),
      ],
    ),
    child: child,
  );
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 4, top: 2),
    child: Text(
      texto,
      style: CocinaTexto.ui(
        tamano: 13,
        peso: FontWeight.w700,
        color: const Color(0xFF8A5A3C),
      ),
    ),
  );
}

/// Muestra de un cosmético: su color o dibujo, con candado y precio si no
/// se tiene y un aro si está puesto.
class MuestraCosmetico extends StatelessWidget {
  const MuestraCosmetico({
    super.key,
    required this.etiqueta,
    required this.puesto,
    required this.tiene,
    required this.precio,
    required this.alTocar,
    required this.child,
    this.ancho = 44,
    this.alto = 44,
  });

  final String etiqueta;
  final bool puesto;
  final bool tiene;
  final String precio;
  final VoidCallback alTocar;
  final Widget child;
  final double ancho;
  final double alto;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: puesto,
      label: tiene ? etiqueta : '$etiqueta, cuesta $precio',
      child: GestureDetector(
        onTap: alTocar,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              width: ancho,
              height: alto,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  if (puesto)
                    const BoxShadow(
                      color: CocinaColores.verdeAguacate,
                      spreadRadius: 3,
                    ),
                ],
              ),
              // El contorno va encima para que el color no se asome en las
              // esquinas.
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
              ),
              clipBehavior: Clip.antiAlias,
              child: child,
            ),
            if (!tiene)
              Positioned(
                bottom: -9,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: CocinaColores.tintaMole,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    precio,
                    style: CocinaTexto.ui(
                      tamano: 10,
                      peso: FontWeight.w700,
                      color: CocinaColores.amarilloMostaza,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

String _precio(Cosmetico c) =>
    c.chiles > 0 ? '${c.chiles} chiles' : formatoMonedas(c.monedas);

class _Exterior extends StatelessWidget {
  const _Exterior({
    required this.perfil,
    required this.truck,
    required this.alElegir,
    required this.alMascota,
  });

  final PerfilJugador perfil;
  final AparienciaTruck truck;
  final void Function(TipoCosmetico t, String id) alElegir;
  final void Function(String mascota) alMascota;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Titulo('Pintura'),
        Wrap(
          spacing: 8,
          runSpacing: 12,
          children: [
            for (final c in CatalogoTruck.pinturas)
              MuestraCosmetico(
                etiqueta: 'Pintura ${c.nombre}',
                puesto: truck.pintura == c.id,
                tiene: ReglasTruck.tiene(perfil, TipoCosmetico.pintura, c.id),
                precio: _precio(c),
                ancho: 38,
                alto: 38,
                alTocar: () => alElegir(TipoCosmetico.pintura, c.id),
                child: ColoredBox(color: _color(c.colores.first)),
              ),
          ],
        ),
        const SizedBox(height: 10),
        const _Titulo('Toldo'),
        Wrap(
          spacing: 8,
          runSpacing: 12,
          children: [
            for (final c in CatalogoTruck.toldos)
              MuestraCosmetico(
                etiqueta: 'Toldo ${c.nombre}',
                puesto: truck.toldo == c.id,
                tiene: ReglasTruck.tiene(perfil, TipoCosmetico.toldo, c.id),
                precio: _precio(c),
                ancho: 58,
                alto: 32,
                alTocar: () => alElegir(TipoCosmetico.toldo, c.id),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var k = 0; k < 6; k++)
                      Expanded(
                        child: ColoredBox(
                          color: _color(c.colores[k.isEven ? 0 : 1]),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        const _Titulo('Letrero del techo'),
        Row(
          children: [
            for (final (id, nombre) in const [
              ('hamburguesa', 'Hamburguesa'),
              ('hotDog', 'Hot dog'),
              ('taco', 'Taco'),
            ])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: MuestraCosmetico(
                  etiqueta: 'Letrero $nombre',
                  puesto: truck.mascota == id,
                  tiene: ReglasTruck.tieneMascota(perfil, id),
                  precio: 'Con su menú',
                  ancho: 82,
                  alto: 44,
                  alTocar: () => alMascota(id),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        nombre,
                        style: CocinaTexto.ui(
                          tamano: 12,
                          peso: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Cocina extends StatelessWidget {
  const _Cocina({
    required this.perfil,
    required this.truck,
    required this.alElegir,
  });

  final PerfilJugador perfil;
  final AparienciaTruck truck;
  final void Function(TipoCosmetico t, String id) alElegir;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Titulo('Estilo'),
        Wrap(
          spacing: 8,
          runSpacing: 12,
          children: [
            for (final c in CatalogoTruck.estilos)
              MuestraCosmetico(
                etiqueta: 'Estilo ${c.nombre}',
                puesto: truck.estilo == c.id,
                tiene: ReglasTruck.tiene(perfil, TipoCosmetico.estilo, c.id),
                precio: _precio(c),
                ancho: 84,
                alto: 34,
                alTocar: () => alElegir(TipoCosmetico.estilo, c.id),
                child: Center(
                  child: Text(
                    c.nombre,
                    style: CocinaTexto.ui(tamano: 11, peso: FontWeight.w700),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        const _Titulo('Adornos (solo decoran)'),
        Expanded(
          child: Wrap(
            spacing: 8,
            runSpacing: 12,
            children: [
              for (final c in CatalogoTruck.adornos)
                MuestraCosmetico(
                  etiqueta: c.nombre,
                  puesto: truck.adornos[c.lugar] == c.id,
                  tiene: ReglasTruck.tiene(perfil, TipoCosmetico.adorno, c.id),
                  precio: _precio(c),
                  alTocar: () => alElegir(TipoCosmetico.adorno, c.id),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: SvgPicture.string(svgAdorno(c.id)),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

Color _color(String hex) =>
    Color(int.parse(hex.substring(1), radix: 16) | 0xFF000000);

/// La barra de "vista previa": qué se está viendo y sus precios.
class BarraPrevia extends StatelessWidget {
  const BarraPrevia({super.key, required this.cosa, required this.alComprar});

  final Cosmetico cosa;
  final void Function(bool conChiles)? alComprar;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.fromLTRB(12, 5, 5, 5),
      decoration: BoxDecoration(
        color: CocinaColores.amarilloMostaza,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CocinaColores.tintaMole, width: 3),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Vista previa: ${cosa.nombre}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CocinaTexto.ui(tamano: 13, peso: FontWeight.w700),
            ),
          ),
          if (cosa.monedas > 0)
            SizedBox(
              width: 90,
              child: BotonPrecio(
                color: CocinaColores.verdeAguacate,
                etiqueta: 'Comprar con monedas',
                alTocar: alComprar == null ? null : () => alComprar!(false),
                child: TextoContorno(formatoMonedas(cosa.monedas), tamano: 15),
              ),
            ),
          if (cosa.chiles > 0)
            SizedBox(
              width: 80,
              child: BotonPrecio(
                color: CocinaColores.moradoJamaica,
                etiqueta: 'Comprar con chiles de oro',
                alTocar: alComprar == null ? null : () => alComprar!(true),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const ChileDeOro(tam: 16),
                    const SizedBox(width: 3),
                    TextoContorno('${cosa.chiles}', tamano: 15),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

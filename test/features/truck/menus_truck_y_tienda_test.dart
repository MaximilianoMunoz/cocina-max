import 'package:cocina_max/features/jugador/domain/equipo.dart';
import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/jugador/domain/reglas_progreso.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/tienda/domain/reglas_tienda.dart';
import 'package:cocina_max/features/tienda/domain/tienda.dart';
import 'package:cocina_max/features/truck/domain/catalogo_truck.dart';
import 'package:cocina_max/features/truck/domain/filtro_nombres.dart';
import 'package:cocina_max/features/truck/domain/reglas_truck.dart';
import 'package:flutter_test/flutter_test.dart';

const _nuevo = PerfilJugador(uid: 'a');

PerfilJugador _enNivel(int nivel, {int monedas = 0, int chiles = 0}) =>
    _nuevo.copyWith(
      xp: (nivel - 1) * ReglasProgreso.xpPorNivel,
      monedas: monedas,
      chiles: chiles,
    );

void main() {
  group('menús', () {
    final hotDogs = CatalogoMenus.precios['hotDogs']!;
    final primeroEstadio = CatalogoNiveles.porId('estadio-1');
    final segundoEstadio = CatalogoNiveles.porId('estadio-2');

    test('las hamburguesas ya se tienen; lo demás no', () {
      expect(ReglasProgreso.tieneMenu(_nuevo, Menu.hamburguesas), isTrue);
      expect(ReglasProgreso.tieneMenu(_nuevo, Menu.hotDogs), isFalse);
      expect(ReglasProgreso.tieneMenu(_nuevo, Menu.tacos), isFalse);
    });

    test('subir de nivel solo abre la compra', () {
      final antes = _enNivel(hotDogs.nivel - 1, monedas: 99999);
      expect(ReglasProgreso.menuAbierto(antes, Menu.hotDogs), isFalse);
      expect(
        ReglasProgreso.comprarMenu(antes, Menu.hotDogs, conChiles: false),
        isNull,
      );
      final abierto = _enNivel(hotDogs.nivel);
      expect(ReglasProgreso.menuAbierto(abierto, Menu.hotDogs), isTrue);
      expect(ReglasProgreso.tieneMenu(abierto, Menu.hotDogs), isFalse);
    });

    test('se compra con monedas o con chiles de oro', () {
      final conMonedas = ReglasProgreso.comprarMenu(
        _enNivel(hotDogs.nivel, monedas: hotDogs.monedas + 10),
        Menu.hotDogs,
        conChiles: false,
      )!;
      expect(conMonedas.monedas, 10);
      expect(ReglasProgreso.tieneMenu(conMonedas, Menu.hotDogs), isTrue);

      final conChiles = ReglasProgreso.comprarMenu(
        _enNivel(hotDogs.nivel, chiles: hotDogs.chiles),
        Menu.hotDogs,
        conChiles: true,
      )!;
      expect(conChiles.chiles, 0);
      expect(conChiles.menus, contains('hotDogs'));

      // Sin que alcance o ya comprado: nada.
      expect(
        ReglasProgreso.comprarMenu(
          _enNivel(hotDogs.nivel, monedas: hotDogs.monedas - 1),
          Menu.hotDogs,
          conChiles: false,
        ),
        isNull,
      );
      expect(
        ReglasProgreso.comprarMenu(conMonedas, Menu.hotDogs, conChiles: false),
        isNull,
      );
    });

    test('sin el menú solo se prueba gratis el primer nivel, una vez', () {
      expect(ReglasProgreso.desbloqueado(_nuevo, primeroEstadio), isTrue);
      expect(ReglasProgreso.desbloqueado(_nuevo, segundoEstadio), isFalse);
      final probado = _nuevo.copyWith(pruebas: const ['hotDogs']);
      expect(ReglasProgreso.puedeProbar(probado, Menu.hotDogs), isFalse);
      expect(ReglasProgreso.desbloqueado(probado, primeroEstadio), isFalse);

      final comprado = _nuevo.copyWith(
        menus: const ['hamburguesas', 'hotDogs'],
        estrellas: {primeroEstadio.id: 1},
      );
      expect(ReglasProgreso.desbloqueado(comprado, segundoEstadio), isTrue);
    });
  });

  group('mi truck', () {
    test('lo gratis ya se tiene y se pone', () {
      final p = ReglasTruck.poner(_nuevo, TipoCosmetico.pintura, 'rosa')!;
      expect(p.truck.pintura, 'rosa');
    });

    test('lo de paga se compra una vez y queda puesto', () {
      final rico = _nuevo.copyWith(monedas: 1000);
      expect(ReglasTruck.poner(rico, TipoCosmetico.estilo, 'cantina'), isNull);
      final p = ReglasTruck.comprar(
        rico,
        TipoCosmetico.estilo,
        'cantina',
        conChiles: false,
      )!;
      expect(p.monedas, 200);
      expect(p.truck.estilo, 'cantina');
      expect(
        ReglasTruck.comprar(
          p,
          TipoCosmetico.estilo,
          'cantina',
          conChiles: false,
        ),
        isNull,
      );
      // Lo que cuesta chiles no se paga con monedas.
      expect(
        ReglasTruck.comprar(
          rico,
          TipoCosmetico.estilo,
          'neon',
          conChiles: false,
        ),
        isNull,
      );
    });

    test('un adorno se pone y otro toque lo quita', () {
      final rico = _nuevo.copyWith(monedas: 9999, chiles: 999);
      final adorno = CatalogoTruck.adornos.firstWhere((a) => !a.gratis);
      var p = ReglasTruck.comprar(
        rico,
        TipoCosmetico.adorno,
        adorno.id,
        conChiles: adorno.chiles > 0,
      )!;
      expect(p.truck.adornos[adorno.lugar], adorno.id);
      p = ReglasTruck.poner(p, TipoCosmetico.adorno, adorno.id)!;
      expect(p.truck.adornos.containsKey(adorno.lugar), isFalse);
    });

    test('la mascota del letrero pide tener su menú', () {
      expect(ReglasTruck.ponerMascota(_nuevo, 'taco'), isNull);
      final conTacos = _nuevo.copyWith(menus: const ['hamburguesas', 'tacos']);
      expect(ReglasTruck.ponerMascota(conTacos, 'taco')!.truck.mascota, 'taco');
    });

    test('el nombre: máximo 20 letras y sin groserías', () {
      expect(
        ReglasTruck.nombrar(_nuevo, '  Tacos Lupita  ')!.truck.nombre,
        'Tacos Lupita',
      );
      expect(ReglasTruck.nombrar(_nuevo, 'x' * 21), isNull);
      expect(ReglasTruck.nombrar(_nuevo, 'El Pendejo'), isNull);
      expect(FiltroNombres.esLimpio('Ch1ng4d0s'), isFalse);
      expect(FiltroNombres.esLimpio('Las Delicias de Max'), isTrue);
    });
  });

  group('tienda', () {
    final hoy = DateTime(2026, 12, 8, 10);

    test('anuncios de monedas: 5 al día, luego se acaban', () {
      var p = _nuevo;
      for (var i = 0; i < ReglasTienda.anunciosDeMonedas; i++) {
        p = ReglasTienda.premiar(p, PremioAnuncio.monedas, hoy)!;
      }
      expect(
        p.monedas - _nuevo.monedas,
        ReglasTienda.anunciosDeMonedas * ReglasTienda.monedasPorAnuncio,
      );
      expect(ReglasTienda.quedan(p, PremioAnuncio.monedas, hoy), 0);
      expect(ReglasTienda.premiar(p, PremioAnuncio.monedas, hoy), isNull);
      // Al otro día vuelve a haber.
      final manana = hoy.add(const Duration(days: 1));
      expect(
        ReglasTienda.quedan(p, PremioAnuncio.monedas, manana),
        ReglasTienda.anunciosDeMonedas,
      );
    });

    test('un anuncio de chiles al día y duplicar da otra vez lo ganado', () {
      var p = ReglasTienda.premiar(_nuevo, PremioAnuncio.chiles, hoy)!;
      expect(p.chiles, ReglasTienda.chilesPorAnuncio);
      expect(ReglasTienda.premiar(p, PremioAnuncio.chiles, hoy), isNull);
      p = ReglasTienda.premiar(p, PremioAnuncio.duplicar, hoy, duplicar: 140)!;
      expect(p.monedas - _nuevo.monedas, 140);
    });

    test('las compras: chiles se suman; lo de una vez no se repite', () {
      var p = ReglasTienda.aplicarCompra(_nuevo, Producto.chiles60);
      expect(p.chiles, Producto.chiles60.chiles);
      p = ReglasTienda.aplicarCompra(p, Producto.sinAnuncios);
      expect(p.sinAnuncios, isTrue);
      p = ReglasTienda.aplicarCompra(p, Producto.paqueteLucha);
      final cosmeticos = p.cosmeticos.length;
      p = ReglasTienda.aplicarCompra(p, Producto.paqueteLucha);
      expect(p.cosmeticos, hasLength(cosmeticos));
      expect(p.truck.estilo, 'cantina');
    });
  });
}

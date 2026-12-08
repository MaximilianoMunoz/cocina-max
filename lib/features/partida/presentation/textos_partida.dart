import 'package:flutter/material.dart';

import '../domain/cliente_en_fila.dart';
import '../domain/cocina.dart';
import '../domain/ingrediente.dart';
import '../domain/nivel.dart';

/// Nombres e iconos para mostrar (la capa domain no sabe de textos).
extension NombreIngrediente on Ingrediente {
  String get nombre => switch (this) {
    Ingrediente.panArriba => 'Pan de arriba',
    Ingrediente.panAbajo => 'Pan de abajo',
    Ingrediente.carne => 'Carne',
    Ingrediente.salchicha => 'Salchicha',
    Ingrediente.tortilla => 'Tortillas',
    Ingrediente.carnePastor => 'Carne al pastor',
    Ingrediente.panHotDog => 'Pan de hot dog',
    Ingrediente.queso => 'Queso',
    Ingrediente.lechuga => 'Lechuga',
    Ingrediente.jitomate => 'Jitomate',
    Ingrediente.cebolla => 'Cebolla',
    Ingrediente.jalapeno => 'Jalapeño',
    Ingrediente.aguacate => 'Aguacate',
    Ingrediente.pina => 'Piña',
    Ingrediente.cilantro => 'Cilantro',
    Ingrediente.catsup => 'Cátsup',
    Ingrediente.mostaza => 'Mostaza',
    Ingrediente.chipotle => 'Chipotle',
    Ingrediente.mayonesa => 'Mayonesa',
    Ingrediente.salsaVerde => 'Salsa verde',
    Ingrediente.salsaRoja => 'Salsa roja',
    Ingrediente.papas => 'Papas',
    Ingrediente.aros => 'Aros de cebolla',
    Ingrediente.horchata => 'Horchata',
    Ingrediente.jamaica => 'Jamaica',
    Ingrediente.refresco => 'Refresco',
    Ingrediente.churros => 'Churros',
    Ingrediente.helado => 'Helado',
  };
}

extension NombreCliente on TipoCliente {
  String get nombre => switch (this) {
    TipoCliente.oficinista => 'El oficinista',
    TipoCliente.senora => 'La señora del mercado',
    TipoCliente.estudiante => 'El estudiante',
    TipoCliente.abuelito => 'El abuelito',
    TipoCliente.luchador => 'El luchador',
    TipoCliente.nina => 'La niña',
    TipoCliente.turista => 'El turista',
    TipoCliente.vip => 'El cliente VIP',
  };

  String get rasgo => switch (this) {
    TipoCliente.oficinista => 'Siempre trae prisa.',
    TipoCliente.senora => 'Pide con todo y espera con calma.',
    TipoCliente.estudiante => 'Ni muy paciente ni muy apurado.',
    TipoCliente.abuelito => 'Pedidos sencillos y mucha paciencia.',
    TipoCliente.luchador =>
      'Siempre pide doble carne y tiene poquita paciencia.',
    TipoCliente.nina => 'Nunca se va sin su postre.',
    TipoCliente.turista => 'Le encantan las aguas frescas.',
    TipoCliente.vip => 'Propina doble, paciencia mínima.',
  };
}

extension TextoPowerUp on PowerUp {
  String get nombre => switch (this) {
    PowerUp.congelarPaciencia => 'Congelar paciencia',
    PowerUp.coccionInstantanea => 'Cocción instantánea',
    PowerUp.propinaDoble => 'Propina doble',
    PowerUp.fuegoRapido => 'Fuego rápido',
  };

  String get descripcion => switch (this) {
    PowerUp.congelarPaciencia => 'Nadie pierde paciencia por 10 s',
    PowerUp.coccionInstantanea => 'Todo lo que está en la lumbre queda listo',
    PowerUp.propinaDoble => 'Propinas x2 durante 20 s',
    PowerUp.fuegoRapido => 'Todo se cocina al doble por 15 s',
  };

  IconData get icono => switch (this) {
    PowerUp.congelarPaciencia => Icons.ac_unit_rounded,
    PowerUp.coccionInstantanea => Icons.whatshot_rounded,
    PowerUp.propinaDoble => Icons.monetization_on_rounded,
    PowerUp.fuegoRapido => Icons.bolt_rounded,
  };
}

/// "Atiende 12 clientes", "No quemes nada"…
String descripcionReto(Reto reto) => switch (reto.tipo) {
  TipoReto.sinQuemar => 'No quemes nada',
  TipoReto.sinPerder => 'Que no se te vaya nadie enojado',
  TipoReto.combo => 'Haz un combo x${reto.meta}',
  TipoReto.clientes => 'Atiende ${reto.meta} clientes',
};

String formatoReloj(int segundos) =>
    '${segundos ~/ 60}:${(segundos % 60).toString().padLeft(2, '0')}';

String formatoMonedas(int monedas) {
  final s = monedas.abs().toString();
  final b = StringBuffer(monedas < 0 ? '-\$' : '\$');
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return b.toString();
}

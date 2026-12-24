import '../../../shared/presentation/arte/svg_iconos.dart';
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
    TipoCliente.nina => 'Nunca se va sin su agua fresca.',
    TipoCliente.turista => 'Le encantan las aguas frescas.',
    TipoCliente.vip => 'Propina doble, paciencia mínima.',
  };
}

extension TextoPowerUp on PowerUp {
  String get nombre => switch (this) {
    PowerUp.congelarPaciencia => 'Congelar paciencia',
    PowerUp.coccionInstantanea => 'Todo listo',
    PowerUp.propinaDoble => 'Propina doble',
    PowerUp.fuegoRapido => 'Fuego rápido',
  };

  String get descripcion => switch (this) {
    PowerUp.congelarPaciencia => 'nadie se enoja por 10 s',
    PowerUp.coccionInstantanea => 'lo que está en la lumbre queda en su punto',
    PowerUp.propinaDoble => 'las propinas valen el doble por 20 s',
    PowerUp.fuegoRapido => 'todo se cocina al doble de rápido por 15 s',
  };

  Icono get icono => switch (this) {
    PowerUp.congelarPaciencia => Icono.hielo,
    PowerUp.coccionInstantanea => Icono.flama,
    PowerUp.propinaDoble => Icono.frascoPropina,
    PowerUp.fuegoRapido => Icono.rayo,
  };
}

/// Cómo se acaba un nivel: cuando se va el último cliente o al minuto.
extension FinDeNivel on Nivel {
  String get comoAcaba => switch (clientesTotales) {
    final total? => '$total clientes',
    null => '1 minuto',
  };

  Icono get iconoFin => porClientes ? Icono.fila : Icono.reloj;
}

extension IconoReto on Reto {
  Icono get icono => switch (tipo) {
    TipoReto.sinQuemar => Icono.sinQuemar,
    TipoReto.sinPerder => Icono.sonrisa,
    TipoReto.combo => Icono.rayo,
    TipoReto.clientes => Icono.fila,
  };
}

/// "Atiende 12 clientes", "No quemes nada"…
String descripcionReto(Reto reto) => switch (reto.tipo) {
  TipoReto.sinQuemar => 'No quemes nada',
  TipoReto.sinPerder => 'Que no se te vaya nadie enojado',
  TipoReto.combo => 'Haz un combo x${reto.meta}',
  TipoReto.clientes => 'Atiende ${reto.meta} clientes',
};

/// Para meter un texto a media frase: "Reto: haz un combo x3".
String enMinuscula(String s) =>
    s.isEmpty ? s : s[0].toLowerCase() + s.substring(1);

/// Para empezar una frase con un texto que va en minúscula.
String conMayuscula(String s) =>
    s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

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

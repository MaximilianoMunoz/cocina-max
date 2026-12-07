import '../domain/cliente_en_fila.dart';
import '../domain/ingrediente.dart';

/// Nombres para mostrar (la capa domain no sabe de textos de pantalla).
extension NombreIngrediente on Ingrediente {
  String get nombre => switch (this) {
    Ingrediente.panArriba => 'Pan de arriba',
    Ingrediente.panAbajo => 'Pan de abajo',
    Ingrediente.carne => 'Carne',
    Ingrediente.queso => 'Queso',
    Ingrediente.lechuga => 'Lechuga',
    Ingrediente.jitomate => 'Jitomate',
    Ingrediente.cebolla => 'Cebolla',
    Ingrediente.jalapeno => 'Jalapeño',
    Ingrediente.aguacate => 'Aguacate',
    Ingrediente.catsup => 'Cátsup',
    Ingrediente.mostaza => 'Mostaza',
    Ingrediente.chipotle => 'Chipotle',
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
    TipoCliente.oficinista => 'Oficinista',
    TipoCliente.senora => 'Señora del mercado',
    TipoCliente.estudiante => 'Estudiante',
    TipoCliente.abuelito => 'Abuelito',
    TipoCliente.luchador => 'Luchador',
    TipoCliente.nina => 'Niña',
    TipoCliente.turista => 'Turista',
    TipoCliente.vip => 'VIP',
  };
}

extension NombreAnimo on AnimoCliente {
  String get nombre => switch (this) {
    AnimoCliente.contento => 'Contento',
    AnimoCliente.neutral => 'Neutral',
    AnimoCliente.impaciente => 'Impaciente',
    AnimoCliente.enojado => 'Enojado',
    AnimoCliente.furioso => '¡Furioso!',
  };
}

String formatoReloj(int segundos) =>
    '${segundos ~/ 60}:${(segundos % 60).toString().padLeft(2, '0')}';

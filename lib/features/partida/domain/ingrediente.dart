/// Estaciones de la cocina del food truck, de izquierda a derecha.
enum Estacion { bebidas, freidora, plancha, pan, verduras, salsas, postres }

enum Ingrediente {
  panArriba(Estacion.pan),
  panAbajo(Estacion.pan),
  carne(Estacion.plancha),
  queso(Estacion.verduras),
  lechuga(Estacion.verduras),
  jitomate(Estacion.verduras),
  cebolla(Estacion.verduras),
  jalapeno(Estacion.verduras),
  aguacate(Estacion.verduras),
  catsup(Estacion.salsas),
  mostaza(Estacion.salsas),
  chipotle(Estacion.salsas),
  papas(Estacion.freidora),
  aros(Estacion.freidora),
  horchata(Estacion.bebidas),
  jamaica(Estacion.bebidas),
  refresco(Estacion.bebidas),
  churros(Estacion.postres),
  helado(Estacion.postres);

  const Ingrediente(this.estacion);

  final Estacion estacion;

  /// Va entre los panes (carne, verduras, queso o salsa).
  bool get esRelleno =>
      estacion == Estacion.plancha ||
      estacion == Estacion.verduras ||
      estacion == Estacion.salsas;

  /// Va aparte de la hamburguesa (guarnición, bebida o postre).
  bool get esExtra =>
      estacion == Estacion.freidora ||
      estacion == Estacion.bebidas ||
      estacion == Estacion.postres;

  bool get esPostre => estacion == Estacion.postres;
}

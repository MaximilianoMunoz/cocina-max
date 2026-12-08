/// Estaciones de la cocina del food truck, de izquierda a derecha.
enum Estacion {
  bebidas,
  freidora,
  plancha,
  trompo,
  pan,
  verduras,
  salsas,
  postres,
}

/// Lo que se vende en el truck. Cada nivel es de un menú: cambia lo que se
/// cocina en la plancha y lo que va en el plato.
enum Menu {
  hamburguesas,
  hotDogs,
  tacos;

  /// Lo que se cocina en la plancha (en los tacos, el comal calienta las
  /// tortillas) y luego pasa al plato.
  Ingrediente get enPlancha => switch (this) {
    Menu.hamburguesas => Ingrediente.carne,
    Menu.hotDogs => Ingrediente.salchicha,
    Menu.tacos => Ingrediente.tortilla,
  };

  /// Lo que es la base del platillo y no se cuenta como "con qué va" en la
  /// burbuja del pedido.
  Set<Ingrediente> get base => switch (this) {
    Menu.hamburguesas => const {Ingrediente.carne},
    Menu.hotDogs => const {Ingrediente.salchicha},
    Menu.tacos => const {Ingrediente.tortilla, Ingrediente.carnePastor},
  };
}

enum Ingrediente {
  panArriba(Estacion.pan),
  panAbajo(Estacion.pan),
  carne(Estacion.plancha),
  salchicha(Estacion.plancha),
  tortilla(Estacion.plancha),
  carnePastor(Estacion.trompo),
  panHotDog(Estacion.pan),
  queso(Estacion.verduras),
  lechuga(Estacion.verduras),
  jitomate(Estacion.verduras),
  cebolla(Estacion.verduras),
  jalapeno(Estacion.verduras),
  aguacate(Estacion.verduras),
  pina(Estacion.verduras),
  cilantro(Estacion.verduras),
  catsup(Estacion.salsas),
  mostaza(Estacion.salsas),
  chipotle(Estacion.salsas),
  mayonesa(Estacion.salsas),
  salsaVerde(Estacion.salsas),
  salsaRoja(Estacion.salsas),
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
      estacion == Estacion.trompo ||
      estacion == Estacion.verduras ||
      estacion == Estacion.salsas;

  /// Va aparte de la hamburguesa (guarnición, bebida o postre).
  bool get esExtra =>
      estacion == Estacion.freidora ||
      estacion == Estacion.bebidas ||
      estacion == Estacion.postres;

  bool get esPostre => estacion == Estacion.postres;
}

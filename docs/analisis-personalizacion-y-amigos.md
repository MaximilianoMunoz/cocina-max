# Personalización del truck y la cocina, menús nuevos y amigos

*Análisis para decidir, 7 de diciembre de 2026. No cambia código.*

## En corto

- **Veredicto:** sí tiene sentido, y además tapa un hoyo que el juego ya tiene: hoy las monedas se acaban de gastar en unas 20 a 40 partidas ganadas. El género entero (Cooking Fever, Food Truck Chef, Good Pizza Great Pizza) vive de "mejoras que se ven + decoración + cocinas nuevas". Lo que no conviene es copiar la decoración libre isométrica de Restaurant City ni lanzar amigos antes de tener jugadores.
- **Orden recomendado:** primero que se *vea* lo que ya se compra (barato, sin tocar datos), luego decoración por ranuras y el truck por fuera, luego un menú nuevo, y amigos cuando haya gente para llenar la lista.
- **Primer corte:** equipo visible para las 6 mejoras actuales + 3 ranuras de decoración + 2 estilos de cocina + pantalla "Mi truck" con foto para compartir. Unas 2 semanas.

---

## 1. ¿Tiene sentido?

### Veredicto

Sí. La idea junta tres cosas que en el género funcionan por separado: mejoras que cambian cómo se ve la estación, decoración como gasto de monedas y cocinas o menús nuevos como contenido que se desbloquea. Encaja con Cocina Max porque la partida es corta y repetitiva: lo que mantiene a alguien jugando la partida 50 es tener algo que perseguir entre partidas. Lo social sí ayuda a retener, pero solo cuando hay amigos de verdad jugando. Con pocos jugadores, una lista de amigos vacía se siente como pueblo fantasma.

### Lo que dice el mercado

| Juego | Qué hace | Qué nos dice |
|---|---|---|
| **Cooking Fever** (Nordcurrent) | Promete "cientos y cientos de mejoras" para aparatos e interior, decorar para atraer clientes y muchos restaurantes de cocinas distintas. Tiene 348 mil calificaciones (4.5) en la App Store de EE. UU. y paquetes de 1.49 a 24.99 USD ([ficha](https://apps.apple.com/us/app/cooking-fever-restaurant-game/id714796093)). | La fórmula "mejora + decoración + restaurante nuevo" sostiene un juego de gestión de tiempo desde 2013. Pero en las reseñas se quejan de que mejorar el equipo depende de gemas escasas (una pieza de 6 a 10 gemas). Ese es el límite de lo que la gente tolera. |
| **Food Truck Chef** | Empiezas con un truck de pasta y desbloqueas BBQ, pizza, Tex-Mex y panadería. Decoras el truck con muebles y adornos, y las mejoras de cocina te hacen más rápido ([ficha](https://apps.apple.com/us/app/-/id1250825794)). | Es casi exactamente la idea. Valida el concepto y avisa que hay competencia directa: la diferencia tiene que venir de lo mexicano y del modo en pareja. |
| **Good Pizza, Great Pizza** | Más de 800 decoraciones y un evento de temporada cada dos meses con su propio set ([Game8, ago. 2024](https://indie.game8.co/games/good-pizza-great-pizza-the-cozy-pizza-flipping-business-sim)). Según las guías, la propina sale de la paciencia y la rapidez, no de la decoración ([guía](https://omg.rocks/good-pizza-great-pizza-trips-tricks-resources)). | La decoración puede ser puro cosmético y aun así mover los eventos de temporada. Está en el top 5 de descargas de juegos de cocina en iOS México del 3.er trimestre de 2025 ([Sensor Tower](https://sensortower.com/blog/2025-q3-ios-top-5-cooking%20games-units-mx-6012d15b241bc16eb82bc0b7); nota redactada por IA, tómala como indicio). |
| **Restaurant City** (Playfish/EA, Facebook) | Decoración libre y visitas a amigos. Llegó a 5.2 millones de usuarios diarios; tres años después había perdido más del 90 %, con retención de 20 % en 2011, y cerró ([MCV, 2012](https://mcvuk.com/?p=97276)). | La decoración y las visitas por sí solas no sostienen un juego si el juego de todos los días se agota. Además dependía del muro de Facebook para crecer. |

Otros datos:

- **Capa meta:** más del 70 % de los juegos casuales más taquilleros de iOS en EE. UU. tienen alguna capa meta, y renovar o decorar es de las más comunes. En match-3 la tiene cerca del 42 % ([GameRefinery, sept. 2022](https://www.gamerefinery.com/why-renovation-and-construction-elements-are-becoming-more-popular-in-casual-games/)). No publican cifras de retención.
- **Amigos:** Meta dice que los jugadores cuyos amigos juegan el mismo juego retienen "significativamente" mejor ([docs de Facebook Games](https://developers.facebook.com/documentation/games/retain/building-social-games)), sin dar números. Un experimento en vivo en un juego casual encontró retornos positivos al agregar juego social ([arXiv 1612.02172](https://arxiv.org/abs/1612.02172)). Un análisis de PocketGamer advierte que lo social retiene solo si los amigos van a un nivel parecido, y que los amigos de la vida real sirven más para atraer que para retener ([PocketGamer, 2016](https://www.pocketgamer.biz/virality-vs-retention/)).
- **Cosmético sí, pagar para ganar no:** 69 % de los jugadores ve aceptables los cosméticos de pago ([Qutee vía Windows Central](https://www.windowscentral.com/qutee-study-finds-gamers-tolerate-microtransactions-contrary-recent-outrage)) y 68 % no quiere pagar para ganar ([NPD vía GameSpot](https://gamespot.com/articles/dlc-and-microtransactions-new-study-shows-how-game/1100-6444522/)). Son encuestas de 2017 y 2018, no solo de móvil.

Para ser honestos: no hay cifras públicas confiables de "cuánto sube la retención por decorar". La evidencia es que casi todos los éxitos del género tienen esta capa, no un porcentaje.

### Qué suele fallar

- **El arte se come el plan.** Cada objeto se dibuja, se prueba en 3 tamaños de pantalla y se mantiene. Con un catálogo grande desde el inicio no se termina nunca.
- **Decoración que no se ve al jugar.** Si lo que compras solo aparece en un menú, deja de importar a la semana.
- **Mejoras detrás de moneda premium escasa.** Es la queja número uno de las reseñas de Cooking Fever.
- **Lo social sin gente.** Listas vacías, visitas a nadie, regalos que nadie recibe.
- **Menús que rompen la lectura.** En 90 s el jugador necesita reconocer cada estación al instante. Mezclar dos platillos principales en una cocina de 844 px de ancho la satura.

### El hoyo que esto tapa

Con los precios de `ReglasProgreso.costo`, comprar todas las mejoras al máximo cuesta **12,900 monedas** (plancha 2,250, freidora 1,800, bebidas 1,500, lugar extra 600, toldo 3,000 y letrero 3,750). Una partida ganada deja más o menos de 300 a 700 monedas, según las metas actuales. Eso son unas 20 a 40 partidas. Después, lo único en qué gastar son power-ups de 150, y el premio de los retos y las monedas de cada partida dejan de importar. La personalización y los menús son exactamente el gasto que falta.

---

## 2. Diseño propuesto

### 2.1 Regla de oro: lo que compras se ve donde juegas

En la partida se ve el truck **desde adentro**. Lo visible es el toldo (franja de arriba), los dos postes laterales, el papel picado, el azulejo de talavera de atrás, la orilla de madera, las estaciones y los huecos que sobran (hoy con `Maceta`). La pintura y el letrero del truck por fuera **no se ven al jugar**. Necesitan su momento: Inicio, el mapa, el resultado, la visita de un amigo y la foto para compartir.

### 2.2 Equipo que se ve (tiers)

Se quedan las 6 mejoras de hoy con sus mismos números, pero cada una cambia de aspecto en 3 escalones: niveles 0–1, 2–3 y 4–5. Con 3 aspectos por cada 5 niveles hay 40 % menos arte. La silueta y el área de toque no cambian, para no confundir.

| Mejora (ya existe) | Nivel 0–1: "de banqueta" | Nivel 2–3: "de fonda" | Nivel 4–5: "de lujo" | Efecto (sin cambio) |
|---|---|---|---|---|
| Plancha | Lámina roja con rejilla (la de hoy) | Marco de acero, perillas y flamita azul | Cromada, con campana y termómetro de aguja | +10 % por nivel |
| Freidora | Tinas de acero (la de hoy) | Foco piloto y canastillas con mango rojo | Doble, con vitrina térmica arriba | +10 % por nivel |
| Bebidas (vitroleros) | Vitrolero con cucharón | Vitrolero con llave y hielo | Base de talavera y luz por dentro | +10 % por nivel |
| Lugar extra | Candado (hoy) | 4.º lugar abierto (hoy) | n/a | 3 → 4 carnes |
| Toldo | Lona corta a rayas | Con picos y foquitos | Lona estampada con flecos | +6 % de paciencia por nivel |
| Letrero | Pizarrón a mano | Lámina pintada | Neón; adentro, un letrerito "ABIERTO" que brilla | +8 % de propina por nivel |

En la tarjeta de Mejoras, en vez del ícono de Material, va un mini-dibujo de la estación con su "antes y después".

### 2.3 Estilo de la cocina y ranuras de decoración

**Recomendación: ranuras fijas, no acomodo libre.** El acomodo libre de Restaurant City tiene sentido con un cuarto isométrico y clientes que caminan. Aquí la cocina es una distribución fija pensada para tocar rápido (`DistribucionCocina`). Las ranuras se dibujan igual en la partida, en Inicio y en las visitas, no tapan nada que se toque y cuestan mucho menos arte.

**Estilo de cocina:** es la paleta y los patrones de lo que ya pinta `_Barra` (azulejo, filo de la ventanilla, madera), `Toldo`, `PosteTruck` y `PapelPicado`. Hoy todo usa colores fijos; basta con pasarles una paleta. Ejemplos originales: *Talavera* (el de hoy, gratis), *Cantina* (madera oscura, azulejo verde, papel picado dorado), *Mercado* (lámina pintada, rótulo a mano), *Neón noventero* y uno de temporada, *Día de Muertos* (cempasúchil, papel picado morado y naranja).

**Ranuras:**

| Ranura | Dónde | ¿Siempre se ve? | Ejemplos |
|---|---|---|---|
| Colgante de la ventanilla | Arriba de la calle, donde va el papel picado | Sí | Papel picado especial, foquitos, banderines, piñata chica |
| Postes | Los dos postes del notch | Sí | Rótulo pintado, flores, luces |
| Atrás de la basura | Hoy va una `Maceta` | Sí | Nopal, molcajete, alebrije, alcancía de cochinito |
| Banqueta | Orillas de la banqueta, detrás de los clientes y sin toque | Sí | Pizarrón con el menú, farol, macetas, banca |
| Rincones izquierdo y derecho | Lo que sobra a los lados | **Solo en niveles con pocas estaciones** | Maceta grande, radio, garrafón |

Ojo con los rincones. Con todas las estaciones (freidora, plancha, platos, aguas, basura), la cocina suma unas 12.4 unidades y `unidad` queda en ~61 px, debajo del tope de 90. Ocupa todo el ancho y los rincones desaparecen. Por eso no conviene vender objetos que solo se vean ahí; en Inicio y en las visitas sí se ven.

### 2.4 El truck por fuera

| Pieza | Variantes | Dónde se ve |
|---|---|---|
| Pintura | Color liso, rayas, talavera, rótulo a mano | Inicio, mapa, resultado, visitas, foto |
| Toldo exterior | Patrón y color (el tamaño lo da la mejora) | Igual, y su borde en la partida |
| Letrero del techo | Hamburguesa gigante, taco, chile, elote, sombrero (dibujos propios) | Inicio, mapa, visitas, foto |
| Nombre del truck | **Armado con piezas**, no texto libre: "El/La" + sustantivo + adjetivo ("La Hamburguesa Veloz", "El Trompo Feliz") | Letrero, lista de amigos, sala |
| Banqueta | Las mismas piezas de la ranura "Banqueta" | Afuera y en la partida |

El `FoodTruck` de Inicio hoy son `Container`s con colores fijos. Hay que redibujarlo como un SVG con parámetros, `svgFoodTruck(AspectoTruck)`, igual que `svgChef`.

### 2.5 ¿La decoración da bonos?

**Recomendación: puro cosmético.** Los bonos de juego se quedan en las 6 mejoras, que ahora además se ven. Las razones:

1. Lo que se venda con dinero nunca da ventaja, así que no hay pagar para ganar.
2. Las metas salen de una fórmula (`CatalogoNiveles._nivel`). Con bonos por decoración habría que rebalancear cada vez que se agregue un objeto.
3. El modo en pareja ya ignora las mejoras; la decoración seguiría el mismo criterio.
4. Good Pizza, Great Pizza demuestra que la decoración cosmética basta para mover eventos de temporada.

Para que decorar tenga premio sin dar poder: **colecciones** (completar un set da monedas una vez y un título) y **aplausos** de los amigos que te visitan.

### 2.6 Menús nuevos

Propuesta: **cada colonia nueva trae un menú.** Para entrar hace falta lo de siempre (estrellas) y además *aprender el menú* con monedas, que es el gasto grande. Un menú aprendido queda disponible en Partida rápida y en pareja, y trae 1 o 2 estaciones nuevas con su propia línea de mejoras. Así siempre hay algo nuevo que mejorar, que es lo que se pidió.

| Menú | Estación nueva | Mecánica | Reuso del motor | Costo |
|---|---|---|---|---|
| **Jochos** (estilo Sonora) | Vaporera o plancha para la salchicha | Igual a la hamburguesa: pan, proteína, toppings (tocino, cebolla, jalapeño, mayonesa) | ~90 % | S–M. La prueba más barata del sistema de menús |
| **Tacos al pastor** | Trompo + comal | Tocas el trompo, la rebanada cae al comal y se calienta (sin quemarse), luego va a la tortilla. La piña sale de la punta del trompo. Cebolla, cilantro, salsa verde y roja en tazones | ~70 % | M–L. El menú insignia |
| Quesadillas | Comal | La tortilla con queso se dora en el mismo plato | ~60 % | M |
| Tortas | Plancha para el pan y freidora para la milanesa | Combina estaciones que ya existen | ~75 % | M |
| Elotes y esquites | Olla | Tomar, luego mayonesa, queso y chile | Alto | S. Mejor como **extra** (guarnición) que como menú |

Reglas de diseño: un platillo principal por nivel, y dos como mucho en el nivel evento de la colonia. La burbuja de pedido dibuja el platillo. El tutorial enseña solo la estación nueva.

### 2.7 Arte y nombres originales

Del género se toman las mecánicas (tiers, ranuras, visitas, regalos), nunca el aspecto, los objetos ni la interfaz: nada isométrico, nada de muebles o pantallas de otros juegos. Todo en el estilo del canvas (3/4 frontal, contorno tinta-mole, colores del tablero "Fundamentos"). Lo mexicano va como referencia cultural (talavera, papel picado, alebrijes), sin marcas reales: nada de refrescos ni panes de marca, ni máscaras de luchadores reales, ni nombres de taquerías existentes.

---

## 3. Amigos

### 3.1 Qué entra en la primera versión

| Función | ¿v1? | Notas |
|---|---|---|
| Código de amigo | Sí | 8 caracteres con el `alfabetoCodigo` de las salas |
| Liga para compartir | Sí | Con la hoja de compartir del sistema y App Links / Universal Links propios. Firebase Dynamic Links se apagó el 25 de agosto de 2025 ([FAQ](https://firebase.google.com/support/dynamic-links-faq)) |
| Contactos de Google o Apple | **No** | Leer contactos de Google pide un permiso sensible con verificación. Apple no tiene API de amigos. Game Center y Play Games son de una sola plataforma ([Play Games Friends](https://developer.android.com/games/pgs/friends)), así que los amigos de iOS y Android no se cruzan. Además es mucho dato personal para lo que aporta |
| En línea / jugando / en sala / "visto hace…" | Sí | Presencia en RTDB |
| Nivel, estrellas y colonia | Sí | Desde la vitrina pública |
| Visitar el truck (afuera y adentro) | Sí | Solo lectura |
| Aplauso al visitar y propinita al visitante | Sí | 1 por amigo al día, con tope diario |
| Regalo diario | Sí | Monedas chicas o un power-up, 1 por amigo al día |
| Invitar a una sala | Sí | Aviso dentro de la app si el amigo está en línea |
| Chat libre | **No** | Es el contenido de usuario más caro de moderar. Los emotes predefinidos de pareja ya cubren eso |

Para que la pantalla nunca esté vacía: los chefs de `AparienciaChef.ejemplos` (Lupita, Toño, Doña Chela…) pueden ser "trucks de la casa" que se visitan como si fueran amigos.

Recomiendo que **agregar amigos requiera cuenta vinculada** (Google o Apple). Las cuentas de invitado se pierden al desinstalar y dejarían amistades huérfanas. De paso empuja a vincular la cuenta.

### 3.2 Datos

**Firestore** (lo que se guarda):

| Ruta | Contenido | Quién |
|---|---|---|
| `vitrinas/{uid}` | Nombre, apariencia, nivel, estrellas totales, colonia, `aspecto` (truck y cocina), menús, aplausos, código | Lee cualquiera con sesión y escribe el dueño. Va separada de `perfiles` porque esa es privada (monedas, ajustes) y se reescribe completa con `set()` |
| `codigos/{codigo}` | `{uid}` | Solo se crea; el id del documento garantiza que el código sea único |
| `solicitudes/{para}/de/{de}` | Nombre y momento | La crea `de`; la leen y borran los dos |
| `amigos/{uid}/lista/{amigo}` | Desde cuándo | La escribe quien acepta (las dos mitades en un batch); cualquiera de los dos la borra |
| `bloqueos/{uid}/lista/{otro}` | n/a | El dueño |
| `visitas/{dueno}/de/{visitante}` | Día | Una por día; suma un aplauso |
| `regalos/{para}/de/{de}` | Día y tipo | El que lo recibe lo cobra y lo borra |
| `reportes/{id}` | Quién, a quién, motivo | Solo se crea; se revisa en la consola |

**Realtime Database** (lo que cambia rápido), con el mismo patrón que ya usa `RtdbSalaRepository.marcarConectado`:

- `presencia/{uid}`: `{enLinea, ultimaVez, actividad}`. `onDisconnect` lo pone en `false` con la hora del servidor. Al irse la app a segundo plano conviene desconectarse para liberar la conexión ([patrón de presencia de Firebase](https://firebase.google.com/docs/firestore/solutions/presence)).
- `invitaciones/{para}/{de}`: `{codigo, modo, momento}`. Caduca en 2 minutos.

Modelos Freezed nuevos: `VitrinaJugador`, `AspectoTruck`, `AspectoCocina`, `Amistad`, `SolicitudAmistad`, `Presencia`, `InvitacionSala` y `Regalo`.

### 3.3 Reglas (bosquejo)

```
match /vitrinas/{uid} {
  allow read: if request.auth != null;
  allow write: if esDueno(uid) && vitrinaValida(request.resource.data, uid);
}
match /codigos/{codigo} {
  allow get: if request.auth != null;
  allow create: if request.resource.data.uid == request.auth.uid;
}
match /solicitudes/{para}/de/{de} {
  allow create: if request.auth.uid == de && para != de
    && !exists(/databases/$(database)/documents/bloqueos/$(para)/lista/$(de));
  allow read, delete: if request.auth.uid == para || request.auth.uid == de;
}
match /amigos/{uid}/lista/{amigo} {
  // Al aceptar, quien recibió la solicitud escribe las dos mitades.
  allow create: if (request.auth.uid == uid
      && exists(/databases/$(database)/documents/solicitudes/$(uid)/de/$(amigo)))
    || (request.auth.uid == amigo
      && exists(/databases/$(database)/documents/solicitudes/$(amigo)/de/$(uid)));
  allow read: if request.auth.uid == uid;
  allow delete: if request.auth.uid == uid || request.auth.uid == amigo;
}
match /reportes/{id} {
  allow create: if request.resource.data.de == request.auth.uid;
}
```

```json
"presencia": { "$uid": {
  ".read": "auth != null",
  ".write": "auth != null && auth.uid === $uid" } },
"invitaciones": { "$para": {
  ".read": "auth != null && auth.uid === $para",
  "$de": { ".write": "auth != null && (auth.uid === $de || auth.uid === $para)" } } }
```

Las reglas de RTDB no pueden consultar las amistades de Firestore, así que la app solo muestra invitaciones de amigos. Si alguien abusa, se puede reflejar la lista de amigos en RTDB más adelante. El tope de 100 amigos se cuida en la app; una Cloud Function lo puede reforzar después.

### 3.4 Moderación y requisitos de las tiendas

- **Apple 1.2** pide filtrar contenido ofensivo antes de publicarlo, poder reportar con respuesta a tiempo, poder bloquear usuarios y dar un contacto ([guías de revisión](https://developer.apple.com/app-store/review/guidelines/#user-generated-content)). **Google Play** pide reportar y bloquear dentro de la app y que se acepten términos de uso ([política de UGC](https://support.google.com/googleplay/android-developer/answer/9876937)).
- **El contenido de usuario aquí** es el nombre del chef: texto libre de hasta 20 caracteres que **ya se le muestra al rival en las salas**. El nombre del truck se arma con piezas para no sumar otro texto libre.
- **Mínimo para lanzar amigos:**
  - filtro de groserías de México en la app;
  - "Reportar" y "Bloquear" en el perfil del amigo y en la sala;
  - `reportes` revisados a mano, con la opción de resetear un nombre desde la consola;
  - términos y aviso de privacidad aceptados al entrar a Amigos.
- **Público de niños:** si el juego apunta también a menores, sin chat libre y con cuidado en anuncios y edad de la ficha. Está en las preguntas abiertas.

### 3.5 Costo y escala en Firebase

- **El límite que sí pega:** en el plan Spark, RTDB acepta **100 conexiones simultáneas**; en Blaze, 200 mil por base ([límites](https://firebase.google.com/docs/database/usage/limits)). Con presencia, cada app abierta es una conexión, así que **antes de lanzar amigos hay que pasar a Blaze**. Blaze también hace falta para Cloud Functions.
- **Firestore gratis:** 50 mil lecturas y 20 mil escrituras al día ([precios](https://firebase.google.com/pricing)). Un jugador activo con amigos gastaría unas 40 a 80 lecturas al día (lista, vitrinas, solicitudes, regalos) y 5 a 10 escrituras. Eso da para unos 600 a 1,000 jugadores diarios sin pagar. Arriba de eso se cobra por operación, del orden de centavos de dólar por cada 100 mil lecturas en `nam5` (confirmar en la tabla de Google Cloud). Para ahorrar: leer las vitrinas al abrir la pantalla en lugar de escucharlas en vivo, y poner la presencia en RTDB, que cobra por bytes.
- **Cloud Functions** (2 millones de llamadas al mes gratis en Blaze) sirve para validar compras, contar aplausos, limpiar invitaciones viejas y revisar nombres en el servidor. No es indispensable para la primera versión de amigos.

---

## 4. Economía y monetización

### 4.1 Cómo está hoy

Hay una sola moneda. Las mejoras suman 12,900 y los power-ups cuestan 150. Las reglas de Firestore dejan que la app escriba cualquier valor de `monedas` mayor o igual a cero, o sea que **la cartera vive en el teléfono**. Mientras sea así, nada que se venda con dinero real debe depender del saldo de monedas.

### 4.2 ¿Una moneda o dos?

**Una por ahora** (monedas), y las compras con dinero entregan objetos directos que no se gastan (cosméticos, "sin anuncios"). Esos se restauran fácil y no hace falta cuidar un saldo. Una moneda premium solo tiene sentido cuando la cartera pase al servidor con Cloud Functions; antes de eso se hackea en cinco minutos. Más adelante podría haber una segunda moneda **que no se vende**, "Fama", ganada con aplausos, retos y colecciones, para objetos exclusivos.

### 4.3 Curva de precios (propuesta, para calibrar con Analytics)

| Qué | Monedas | Partidas ganadas aprox. |
|---|---|---|
| Decoración chica (maceta, figura) | 300–800 | 1–2 |
| Decoración grande o colgante | 1,000–2,500 | 2–5 |
| Pintura del truck | 500 (color) a 2,000 (patrón) | 1–4 |
| Toldo exterior o letrero del techo | 1,500–4,000 | 3–8 |
| Estilo de cocina completo | 4,000–8,000 | 8–15 |
| Aprender un menú (más estrellas) | 8,000–15,000 | 15–25 |
| Mejoras de las estaciones del menú | La curva de hoy (base × nivel) | n/a |

### 4.4 Qué vender con dinero real

- **Sin anuncios**, compra única.
- **Paquetes cosméticos** temáticos y de temporada (Día de Muertos, Fiestas Patrias, Navidad), compra única. De referencia, Cooking Fever vende paquetes de 1.49 a 24.99 USD.
- **Más adelante:** un pase de temporada con línea gratis y línea de pago, solo de decoración.
- **No vender:** mejoras, monedas (al menos mientras la cartera viva en el teléfono) ni cajas sorpresa. Los objetos se venden directos y se sabe qué te toca.
- **Contexto de México:** el gasto por jugador es bajo (Statista estima un ARPU de unos 4.5 USD al año en juegos móviles en 2024, [Statista](https://www.statista.com/outlook/amo/media/games/mobile-games/mexico)). Lo más probable es que los anuncios con recompensa sean el ingreso principal y las compras el complemento.

### 4.5 Anuncios con recompensa (enganches)

- **x2 monedas en el resultado**, una vez por partida. Es el lugar que la industria considera más desaprovechado ([AppSamurai, 2026](https://appsamurai.com/blog/rewarded-ads-in-mobile-games-strategy-data-and-best-practices/); blog de un vendedor de anuncios, sus cifras van con pinzas).
- **Probar una decoración o estilo 24 horas.** Vende el objeto mejor que la tienda.
- **Power-up gratis en la pre-partida**, con tope de 1 o 2 al día.
- **Regalo diario del proveedor.**
- **Nunca** a media partida. Nada de anuncios a pantalla completa en las primeras sesiones ni para quien ya pagó "sin anuncios".

### 4.6 Que sea justo

El poder de juego sale solo de las mejoras, que se ganan jugando. El modo en pareja sigue sin mejoras. La decoración no da estadísticas. Nada de lo que se vende afecta el versus.

---

## 5. Encaje técnico con el código actual

### 5.1 Lo nuevo

- **`features/personalizacion/`**
  - domain: `Cosmetico`, `Ranura`, `CatalogoCosmeticos` (catálogo en código, como `CatalogoNiveles`), `AspectoCocina`, `AspectoTruck` y `ReglasPersonalizacion` (comprar, equipar, validar ranura, aprender menú);
  - application: `miAspectoProvider` y compras desde `ProgresoController` o un controller hermano;
  - presentation: `MiTruckScreen` (pestañas Adentro y Afuera, vista previa y catálogo) y "Compartir foto" (captura con `RepaintBoundary`).
- **`features/amigos/`**
  - domain: los modelos de §3.2 y `AmigosRepository` / `PresenciaRepository`;
  - data: `Firestore*`, `Rtdb*` y `Fake*`;
  - presentation: `AmigosScreen` y `VisitaScreen`.
- **Menús:** `Platillo` (hamburguesa, jocho, taco…) y `CatalogoMenus`, dentro de `partida/domain`.
- **Arte:** `shared/presentation/arte/svg_food_truck.dart` y una carpeta de decoraciones (painters o SVG).
- **Rutas tipadas nuevas:** `MiTruckRoute`, `AmigosRoute` y `VisitaRoute(uid)`.

### 5.2 Lo que cambia

| Dónde | Cambio |
|---|---|
| `perfil_jugador.dart` | Campos nuevos con `@Default`: `cosmeticos`, `cocina` (`AspectoCocina`), `truck` (`AspectoTruck`), `menus`. Los perfiles viejos se leen sin problema |
| `firestore.rules` → `perfilValido` | Usa `keys().hasOnly([...])`: **si no se agregan las llaves nuevas, todo guardado falla**. Hay que desplegar las reglas antes que la versión de la app |
| `FirestorePerfilRepository.guardar` | Hace `set()` del documento completo: **una versión vieja de la app borraría lo comprado al guardar**. Hoy solo hay testers internos, pero antes del lanzamiento público hace falta una "versión mínima" (Remote Config) |
| `EscenaPartida` | Parámetro nuevo `aspecto` (estilo, tiers y decoración) que baja a `_Barra`, `Plancha`, `Freidora`, `Bebidas`, `Toldo`, `PosteTruck` y `PapelPicado`. Hoy todos usan colores fijos. `Maceta` se vuelve `Decoracion(ranura)` |
| `DistribucionCocina` | Getters con el `Rect` de cada ranura (como `freidora` o `basura`), para que la partida, Mi truck y la visita usen la misma geometría. La columna `plancha` pasa a ser "estación principal" según el platillo |
| Visita y vista previa | Reusan `EscenaPartida` con `ReglasPartida.inicial(...)` sin clientes, dentro de `IgnorePointer`: la cocina del amigo con su aspecto, sin código nuevo de dibujo |
| `mejoras_screen.dart` (`TarjetaTienda`) | Mini-dibujo de la estación en su tier en vez del `Icon` |
| `inicio_screen.dart` (`FoodTruck`) | Recibe `AspectoTruck` y se dibuja con `svgFoodTruck` |
| Pareja: `JugadorSala` y `database.rules.json` | Agregar `aspecto` al jugador (en cooperativo el invitado dibuja la cocina del anfitrión) y permitirlo en `jugadores/$uid`, que hoy rechaza cualquier llave extra con `$otro: false`. Agregar la versión de contenido a la sala: un `Ingrediente` nuevo en el JSON de la partida truena `fromJson` en un teléfono con versión vieja |
| Motor, para menús | Hay varios puntos que asumen hamburguesa: `Ingrediente` (valores nuevos), `Pedido` (agregar `platillo`; `precio` usa `capas.length - 2`, o sea dos panes), `GeneradorClientes._pedido` (`Ingrediente.carne` fijo y el luchador con doble carne), `ReglasCocina.cocinaInicial` (plato con la base del platillo), `Nivel` (`@Default(Platillo.hamburguesa) platillo`), `svgHamburguesa` (un dibujo por platillo) y `CatalogoNiveles.maxIngredientesHamburguesa`. `Cocina`, `AccionCocina`, `Coccion` y los lugares de espera no cambian |
| `lib/shared/metricas/metricas.dart` (en curso) | Eventos nuevos (ver §6) |
| `test/pantallas_test.dart` | Montar Mi truck, Amigos y Visita en iPhone SE, iPhone 14 y iPad; capturas de los tiers |

### 5.3 Costo del arte

Hoy hay dos técnicas. Personajes, ingredientes y hamburguesa son **SVG generado en Dart** (`svg_chef.dart`, `svg_cliente.dart`…). Las estaciones y la maceta son **widgets con `BoxDecoration` y `CustomPainter`** (`Plancha`, `Freidora`, `_Vitrolero`, `_Maceta`, `_Barra`). Con eso, los tiers salen baratos: son parámetros (colores, bordes) más piezas encima (campana, perillas, luz).

| Pieza | Esfuerzo aprox. |
|---|---|
| Un tier de una estación | 0.5–1 día |
| Una decoración (la `Maceta` mide ~90 líneas) | 2–4 h |
| Un estilo de cocina, ya con la paleta pasada a los painters | 2–4 h |
| Truck exterior base con parámetros | 2–3 días, y 1–3 h por variante |
| Trompo, comal y dibujo del taco | 2–3 días |
| **Primer catálogo, ~40 piezas** | **2–3 semanas de arte en código** |

Conviene dibujar primero en el canvas de Claude Design (un tablero "Personalización") y después pasarlo a Dart, revisando con las capturas (`--dart-define=CAPTURAS=true`). Para el rendimiento: decoración quieta dentro de `RepaintBoundary`, y como mucho 1 o 2 piezas animadas (foquitos) en la partida.

---

## 6. Plan por fases

| Fase | Qué | Esfuerzo | Depende de |
|---|---|---|---|
| **0. Equipo que se ve** | Tiers de las 6 mejoras actuales y mini-dibujo en Mejoras | **S** (3–5 días) | Nada: no cambia datos ni reglas |
| **1. Mi truck** | Estilos, ranuras, truck exterior, nombre armado y foto para compartir; todo con monedas | **M** (2–3 sem.) | Campos en `PerfilJugador` y reglas |
| **2. Primer menú** | Jochos (prueba barata) o tacos al pastor (insignia) y la colonia "La Feria" con 6 niveles | **L** (3–5 sem.) | Generalizar el motor (`Platillo`) |
| **3. Amigos v1** | Código y liga, solicitudes, presencia y nivel, visitas, aplauso y regalo, invitar a sala, reportar y bloquear | **L** (3–4 sem.) | Blaze; jugadores reales |
| **4. Monetización** | Anuncios con recompensa, compras cosméticas, "sin anuncios" y consentimiento de anuncios | **M–L** | Cloud Functions para validar compras |
| **5. Temporadas** | Sets de temporada, colecciones y pase | Continuo | Fases 1 y 4 |

**Primer corte recomendado (unas 2 semanas):**

- la Fase 0 completa;
- 3 ranuras siempre visibles (colgante, atrás de la basura y banqueta);
- 2 estilos (Talavera gratis y uno de 5,000 monedas);
- 8 decoraciones;
- la pantalla Mi truck con vista previa;
- "Compartir foto de mi truck".

Con eso se prueba si la gente quiere personalizar, se abre el gasto de monedas y nace un canal para atraer jugadores, todo sin backend nuevo ni amigos.

**Qué medir** (eventos nuevos en `Metricas`: `mi_truck_abierto`, `cosmetico_comprado(id, categoria, precio)`, `cosmetico_equipado`, `foto_compartida`, `menu_aprendido`, `amigo_agregado(metodo)`, `visita(amigo|casa)`, `regalo_enviado`, `invitacion_enviada` y `anuncio_visto(lugar)`):

| Métrica | Señal de que funciona |
|---|---|
| % que abre Mi truck en sus primeras 3 sesiones | La mayoría la encuentra sin ayuda |
| % que compra al menos 1 cosmético en 7 días | Alto y creciendo con el catálogo |
| Saldo mediano de monedas por día de vida | Deja de crecer sin freno: los gastos funcionan |
| Partidas por sesión y sesiones por día; retención D1, D7 y D30 por grupo | Mejora contra el grupo anterior. Un A/B con Remote Config solo sirve con miles de jugadores por grupo; antes, comparar grupos por semana |
| Fotos compartidas que terminan en instalación (parámetro en la liga) | Arriba de cero ya es crecimiento gratis |
| Amigos: % de jugadores diarios con al menos 1 amigo, visitas por jugador e invitaciones que terminan en sala | Solo medir cuando haya volumen |

---

## 7. Riesgos y preguntas abiertas

| Riesgo | Mitigación |
|---|---|
| El arte se come el plan | Catálogo chico y en datos, 3 tiers por cada 5 niveles, estilos como paletas |
| La decoración distrae al jugar | Sin animación fuerte, siempre fuera de lo que se toca (`IgnorePointer`), mismo contorno |
| Los niveles llenos no dejan rincones | Vender sobre todo para las ranuras garantizadas |
| Perder compras con versiones viejas (`set()` y `hasOnly`) | Reglas primero y versión mínima antes del lanzamiento público |
| Pareja entre versiones distintas | Versión de contenido en la sala y rechazar si no coincide |
| Amigos vacío | Trucks de la casa, foto para compartir y lanzar amigos ya con jugadores |
| Nombres ofensivos | Filtro, reportar, bloquear y nombre del truck armado |
| Monedas hackeables | No vender nada que dependa del saldo hasta tener la cartera en el servidor |
| Plan Spark (100 conexiones en RTDB) | Pasar a Blaze antes de la presencia |
| Un menú nuevo rompe el ritmo de 90 s | Un platillo por nivel y tutorial de la estación nueva |
| Parecerse a otro juego | Solo mecánicas; arte, nombres e interfaz propios |

**Preguntas para el dueño:**

1. **¿Decoración puro cosmético** (recomendado) o con un bono chico de paciencia o propina?
2. **¿Primer menú:** jochos (barato, prueba el sistema) o tacos al pastor (insignia, más caro)? ¿Los menús se ganan con monedas y estrellas, también se venden, o las dos?
3. **¿Ingreso principal:** anuncios con recompensa, compras cosméticas o los dos? ¿Moneda premium ahora o después de mover la cartera al servidor?
4. **¿Pasar a Blaze**, necesario para la presencia con más de 100 jugadores y para Cloud Functions? ¿Y amigos exige cuenta vinculada?
5. **¿El nombre del truck se arma con piezas** (recomendado) o es libre con moderación? ¿El juego apunta también a niños? Eso cambia lo social y los anuncios.

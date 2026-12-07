Diseña la UI/UX completa de **Cocina Max**, un juego móvil casual de cocina contra reloj, hecho en Flutter y en **orientación horizontal**. El jugador arma hamburguesas pasando por estaciones de cocina dentro de un **food truck mexicano**, y gana entregando pedidos antes de que los clientes se desesperen. Las partidas duran **90 segundos**, así que todo el diseño debe priorizar la velocidad, que se entienda al instante y que den ganas de jugar "una más". La UI va en español de México, con tono juguetón y callejero ("¡Órale!", "¡Ya quedó!", "¡Se fue enojado!").

## 1. Dirección de arte
- Ilustración cartoon 2.5D brillante y "jugosa": colores saturados, volúmenes con brillo tipo caramelo, contornos gruesos café oscuro (no negros) y sombras suaves. La comida se ve apetitosa y exagerada: queso escurriendo, carne con marcas de parrilla, vapor.
- Vista 3/4 frontal: la cocina dentro del food truck y, afuera, la banqueta con la fila de clientes.
- Ambientación: food truck pintado a mano como rótulo mexicano, papel picado, foquitos colgantes, azulejo de talavera en la barra, pizarrón con precios, macetas con cactus y bugambilias. Al fondo, fachadas de colores desenfocadas para que no compitan con el juego.
- Estilo 100% original: no copies personajes, logos, interfaces ni escenarios de juegos existentes.

## 2. Paleta (tokens)
| Token | Hex | Uso |
|---|---|---|
| rojo-jitomate | #E8412C | CTA principal, alertas |
| amarillo-mostaza | #FFC229 | monedas, estrellas, highlights |
| turquesa-talavera | #17B2A6 | barra/mostrador, botones secundarios, jugador 1 |
| rosa-mexicano | #E4157A | papel picado, combos, ofertas, jugador 2 |
| morado-jamaica | #6A2C8F | marcos del HUD, power-ups |
| verde-aguacate | #6CBF3A | éxito, paciencia llena, "listo" |
| naranja-papaya | #FF8A1F | paciencia media, "se está quemando" |
| crema-tortilla | #FFF3D6 | paneles, burbujas de pedido |
| madera-cajeta | #B5652B | marcos de paneles, barra de madera |
| tinta-mole | #3B1F14 | contornos y texto |

La barra de paciencia va de verde-aguacate a amarillo-mostaza, luego naranja-papaya y por último rojo-jitomate.

## 3. Tipografía (Google Fonts)
- Títulos y números: **Lilita One**, con contorno tinta-mole y sombra inferior.
- UI y textos: **Fredoka** (semibold/bold).

## 4. Design system: componentes base
- **Botones "caramelo"** con relieve 3D y borde inferior más oscuro. Estados: normal, presionado (se hunde) y deshabilitado.
- **Paneles** crema con marco de madera y título en listón.
- **HUD**: reloj, barra de meta con marcas de 1/2/3 estrellas, monedas, strikes (3 caritas enojadas) y 3 slots de power-ups.
- **Burbuja de pedido**: la hamburguesa como pila de ingredientes en orden (pan, carne, queso, verduras, salsa, pan), más guarnición, bebida y postre. Cada parte se palomea al completarse.
- **Cliente**: 5 estados de ánimo (contento, neutral, impaciente, enojado y furioso con cara roja y vapor por las orejas). Además, la salida pisando fuerte con nubecita de humo y el estado "feliz con propina" (corazones y monedas).
- **Ingredientes con estados**: crudo, cocinándose (anillo de progreso), listo (brillo verde y ✓), quemándose (anillo naranja parpadeando) y quemado (negro con humo).
- **Cola del chef**: marcadores numerados (1–4) sobre las estaciones tocadas. En pareja van del color de cada jugador.
- **Feedback flotante**: "+$25", "¡Propina!", "Combo x3", "¡Se quemó!", "Pedido equivocado".
- **Indicador de conexión**: en línea, reconectando y sin conexión.

## 5. Pantalla principal: la partida (máxima prioridad)
Frame base de 844 × 390 (teléfono horizontal), respetando las safe areas laterales, más una variante de 1180 × 820 (iPad).

Layout de arriba hacia abajo:
1. **HUD superior** delgado (~48 px): pausa, reloj de 90 s, barra de meta con 1/2/3 estrellas, monedas, strikes y power-ups.
2. **Banqueta** (≈35%): 3–4 lugares para clientes frente a la ventanilla, cada uno con su burbuja de pedido y su barra de paciencia vertical.
3. **Ventanilla / mostrador de entrega**: 3 platos de armado donde se apilan los ingredientes.
4. **Cocina** (≈50%): pasillo por donde corre el chef y, al fondo, estas estaciones de izquierda a derecha:
   - **Bebidas**: despachador de aguas frescas (horchata, jamaica) y refresco, que se llenan con el tiempo.
   - **Freidora**: 2 canastillas (papas y aros de cebolla) que se queman si se dejan de más.
   - **Plancha**, la estación protagonista, al centro: 3–4 lugares para carne con anillo de cocción.
   - **Pan**: tostador y bolsa de pan.
   - **Verduras y salsas**: tabla con lechuga, jitomate, cebolla, jalapeño y aguacate, más botellas de cátsup, mostaza y chipotle.
   - **Postres**: churros y helado.
   - **Bote de basura**.

**Cómo se juega**: el jugador toca estaciones e ingredientes y su chef corre a ellos en orden, con una cola de hasta 4 acciones. Después toca un plato terminado y al cliente para entregarlo. El chef es rápido y corre por un carril claro que no tapa las estaciones.

Estados que hay que diseñar para esta pantalla:
- a) Cuenta regresiva "3, 2, 1, ¡A cocinar!".
- b) Partida normal con varios pedidos a medias.
- c) Combo activo (x2/x3 con brillo rosa-mexicano).
- d) Cliente furioso yéndose y un strike sumado.
- e) "¡Rush!" en los últimos 15 s: borde rojo pulsante, reloj grande, clientes más impacientes.
- f) Tutorial del primer nivel: una mano señala y el resto de la pantalla se atenúa.
- g) Pausa.

## 6. Modo en pareja (en línea, en tiempo real)
- **Cooperativo**: la misma cocina en los dos teléfonos, con dos chefs de distinto color (jugador 1 turquesa, jugador 2 rosa) y su nombre flotando encima. La meta de monedas es compartida. Los marcadores de cola y las estaciones "ocupadas" se ven del color de quien las usa. Hay más lugares para clientes (4–5).
- **Versus**: cada jugador en su propia cocina, con la misma fila de clientes. En el HUD hay una mini-barra con el avance del rival y su avatar. Hay 4 emotes rápidos (🔥 😂 😱 👏) que aparecen como burbuja sobre el avatar.
- **Pantallas**:
  - Elegir modo (Coop / Versus).
  - Crear sala: código grande de 5 caracteres y botón de compartir.
  - Unirse: teclado para escribir el código.
  - Sala de espera: 2 lugares con avatar y botón "¡Listo!". El anfitrión elige el nivel.
- **Estados**: "Esperando a tu compa…", "Reconectando…" y "Tu compa se salió" (con opciones para seguir solo o salir).
- **Resultado coop**: estrellas compartidas y lo que aportó cada quien.
- **Resultado versus**: el ganador con corona, la comparación de monedas, clientes atendidos y combo máximo, y un botón de "Revancha".

## 7. Resto de pantallas
1. **Splash** con el logo "Cocina Max" animado. Propón 3 conceptos de logo: un wordmark con una hamburguesa en la "M", un sello estilo rótulo de food truck y uno libre.
2. **Entrada rápida**: "Jugar como invitado" como opción principal y Google / Apple como secundarias, sin formularios largos.
3. **Creador de chef**: tono de piel, peinado y color, gorro, mandil (color o estampado), accesorio (bigote, lentes, paliacate) y nombre, con una vista previa grande del chef animado. Muestra 6 combinaciones de ejemplo diversas.
4. **Inicio**: botón enorme de "Jugar" y tres modos: Aventura (mapa), Rápida (arcade con ranking) y En pareja. Arriba van el avatar, el nivel del jugador y sus monedas. La navegación inferior tiene Mejoras, Chef, Ranking y Ajustes.
5. **Mapa de aventura**: el food truck recorre una ruta por colonias (El Centro, El Mercado, La Feria, El Estadio, La Playa). Cada nivel es un nodo con 0–3 estrellas o un candado si está bloqueado. Cada colonia cierra con un nivel especial de evento con más clientes.
6. **Pre-partida**: la meta de monedas de cada estrella, el ingrediente o cliente nuevo del nivel, la elección de hasta 2 power-ups y el botón "¡A cocinar!".
7. **Victoria**: estrellas que caen una por una, monedas, propinas, clientes atendidos y combo máximo, con botones "Siguiente" y "Repetir".
8. **Derrota** con el motivo bien claro ("Se te fueron 3 clientes" o "Te faltaron $40"), botón "Reintentar" y una sugerencia de mejora o power-up.
9. **Mejoras**:
   - Una tarjeta por estación con su nivel (★1–5), su efecto ("Plancha: cocina 15% más rápido"), su costo y el botón de mejorar.
   - Una sección del truck: más paciencia de los clientes y más lugares.
   - Power-ups de un solo uso: Congelar paciencia (10 s), Cocción instantánea, Propina doble y Chef turbo.
10. **Ranking**: semanal, del modo Rápida, con pestañas Amigos / Global y un podio para el top 3.
11. **Ajustes**: música, efectos, vibración, idioma, cuenta y créditos.

## 8. Clientes (elenco original)
Diseña 8 clientes originales, diversos y respetuosos (sin caricaturas ofensivas), cada uno con sus 5 expresiones:
- Oficinista con prisa (poca paciencia).
- Señora del mercado (paciente).
- Estudiante.
- Abuelito de sombrero.
- Luchador (pide doble carne).
- Niña (siempre pide postre).
- Turista con cámara.
- Cliente VIP con lentes oscuros (propina doble, muy poca paciencia).

## 9. Reglas del juego que el diseño debe comunicar
- Cada pedido entregado da monedas, más una propina según la paciencia que le quedaba al cliente. Las entregas rápidas seguidas suben el combo.
- Pierdes si 3 clientes se van enojados o si al terminar los 90 s no alcanzas la meta de la primera estrella.
- La comida quemada se va a la basura y cuesta monedas.
- La dificultad sube por nivel: más ingredientes por hamburguesa, más clientes a la vez y menos paciencia.

## 10. Notas para implementarlo en Flutter
- Cada elemento va en su propia capa (fondo, truck, mostrador, estaciones, ingredientes, chef, clientes, HUD) para animarlo por separado. Nada se aplana en una sola imagen.
- Cada componente tiene dibujados todos sus estados (inactivo, activo, listo, quemado, deshabilitado, ocupado por el compa), porque cada uno será un estado del modelo del juego.
- Las áreas táctiles miden al menos 48 × 48 dp y nada interactivo queda pegado al notch.
- Las animaciones son cortas (150–300 ms) y se leen a alta velocidad. Incluye una hoja de micro-animaciones: rebote al tocar, monedas volando al contador, vapor, humo, y el chef corriendo y cargando un plato.
- **Entregables**: un board de design system (paleta, tipografía, botones, paneles, HUD, iconos de ingredientes con sus estados y expresiones de clientes) y todas las pantallas anteriores.

# Cocina Max

Juego móvil casual de cocina contra reloj: armar hamburguesas, hot dogs y
tacos al pastor pasando por estaciones dentro de un food truck mexicano;
partidas de 1 minuto o de 8 a 12 clientes, solo o en pareja (cooperativo y
versus en línea).
Español de México, solo horizontal.

- **Diseño**: canvas de Claude Design https://claude.ai/artifact/JFdjZCz4p6NcgHBiM1bkEM
  y, para lo nuevo (equipo, cocina y truck, menús de hot dog y pastor,
  tienda y amigos), https://claude.ai/artifact/GSpPYCAvyT2LAi72A1CPsL
  (páginas: La partida, En pareja, Pantallas, Design system; "La partida
  nueva" es el estilo y las reglas de la 0.0.17: aros, piñata, fiesta y
  clientes; sus dibujos salen de `tool/diseno/partida_nueva/`). El
  rediseño de TODA la app (0.0.18: las 17 pantallas, el chef, el truck, los
  botones y la cocina en perspectiva) está en
  https://claude.ai/artifact/NmfyWQFDH6Sb9AzPrerFvm; sus dibujos, en
  `tool/diseno/app_nueva/` y `tool/diseno/cocina_nueva/`. El brief está en
  `docs/prompt-diseno.md`. Los colores y tipografías del código salen del
  tablero "Fundamentos" (`lib/app/tema/`).
- **Repo**: https://github.com/MaximilianoMunoz/cocina-max (rama `main`).
- **Firebase**: proyecto `cocina-max-222cc`, apps registradas con
  `flutterfire configure` (`lib/firebase_options.dart`). Auth anónimo
  activo. Firestore `(default)` en `nam5` (`perfiles/{uid}`) y Realtime
  Database `cocina-max-222cc-default-rtdb` en `us-central1`
  (`salas/{codigo}`, `presencia/{uid}`, `invitaciones/{para}/{de}`).
  Firestore también guarda lo de amigos (`publicos`, `codigos`,
  `amistades`, `likes`, `reportes`). Reglas en `firestore.rules` y
  `database.rules.json`; se despliegan con
  `firebase deploy --only firestore:rules,database --project cocina-max-222cc`.
- **IDs**: `com.cocinamax.app` en iOS y Android. Equipo de Apple `2HM9Q52UTN`.
- **iOS** usa Swift Package Manager (`flutter: config:` en `pubspec.yaml`,
  porque el Mac lo tiene apagado de forma global). Mínimo iOS 15.
- **Android**: Gradle 9.3.1 (el JDK global de Flutter es el JBR 25 de
  Android Studio).

## Arquitectura (skill `flutter-riverpod-architecture`, completa)

Se sigue la skill de `.claude/skills/flutter-riverpod-architecture` (copiada
de Squeezade) **con generación de código** (decisión del 2026-12-06):

- **Freezed 4 + json_serializable** para domain (`@freezed abstract class`,
  uniones con `@freezed sealed class`). `explicit_to_json: true` en
  `build.yaml`: el estado de la partida viaja como JSON en el modo en pareja.
- **riverpod_generator 4** (`@riverpod` / `@Riverpod(keepAlive: true)`,
  Riverpod 3). Nada de providers escritos a mano.
- **go_router_builder**: rutas tipadas en `lib/app/rutas/rutas.dart`
  (`const PartidaRoute().go(context)`).
- Los `.g.dart` y `.freezed.dart` se suben al repo. Después de cambiar un
  modelo, provider o ruta: `dart run build_runner build`.

Estructura:

```
lib/
  app/            tema, rutas (router), providers de Firebase
  shared/         errores (ErrorDeOperacion) y widgets del design system
  features/<feature>/{domain,data,application,presentation}
```

Reglas (las revisa `bash scripts/check_arquitectura.sh`):

- **Domain**: Dart puro (entidades Freezed, reglas, interfaces de
  repositorio). Sin Flutter, Riverpod ni Firebase.
- **Data**: implementaciones `Firebase*Repository` y `Fake*Repository` (para
  tests). Sin Flutter ni Riverpod; dependencias por constructor.
- **Application**: providers y controllers. Sin widgets.
- **Presentation**: pantallas y widgets; solo hablan con providers.

Patrones heredados de Squeezade:

- Controllers `AsyncNotifier`: `ref.keepAlive()` mientras operan,
  `AsyncLoading`, y al fallar un `ErrorDeOperacion(mensaje)`; la pantalla lee
  `estado.mensajeDeError` (`lib/shared/application/errores.dart`).
- Un provider autoDispose debe estar observado antes de pedirle algo (en
  tests: `container.listen(...)` y esperar `.future`).
- Tests con `ProviderContainer.test` + `overrideWithValue(Fake...)`, sin
  Firebase.
- Widgets como clases, nunca métodos `_buildX()`. `ref.watch(...select(...))`
  para observar solo lo necesario (en presentation; en application
  `riverpod_annotation` no exporta `select`: ahí `ref.watch(p).value?.campo`).

## La partida (`features/partida`)

- `ReglasPartida` y `ReglasCocina` (domain) tienen TODAS las reglas como
  funciones puras: `avanzar(estado, dt)`, `ReglasCocina.tocar(estado,
  AccionCocina)`, `servirHamburguesa`/`servirExtra`, `cobro`,
  `desperdiciar`. La pantalla solo manda el tiempo de cada frame (un
  `Ticker`) y los toques a `PartidaController`.
- Toque directo, sin chef que camine (decisión del 2026-12-07, como en el
  género): carne cruda → plancha → (dorada) al plato → plato al cliente.
  Cada plato ya trae su pan; queso, verduras y salsas van solos al plato al
  que les falten (`platoPara`). Papas o aros y aguas se entregan directo
  al cliente que los pidió; cada parte se palomea y el cliente paga cuando
  tiene todo.
- Nada se tiene que quemar (pedido del usuario, 2026-12-07): la carne
  dorada pasa a un plato aunque nadie la haya pedido y se le puede seguir
  armando encima (`platoPara`: primero el plato elegido, luego el que
  sirva a un pedido, luego uno sin dueño).
- Prioridad (pedido del usuario, 2026-12-08, 12-15 y 12-23): manda el
  cliente que lleva más tiempo esperando (el de `id` menor). Cada plato
  tiene DUEÑO (`ReglasCocina._duenos`, se calcula de la cocina, no se
  guarda): en orden de llegada, cada quien se queda con el más avanzado que
  le sirva. De ahí sale todo: `clienteParaPlato` solo lo entrega a su dueño
  (aunque a medias ya sea justo lo que pidió otro que llegó después; ahí
  sale el aviso "Le falta …", `TipoEvento.leFalta`) y `platoPara` pone cada
  ingrediente en el plato del primero que lo necesite; lo que solo pidió
  otro nunca cae en el del primero, ni aunque ese plato esté elegido. Tocar
  a un cliente sí le da a él un plato que sea su pedido: eso lo decide el
  jugador. Los extras van al primero que los pidió (`_primeroEnLlegar`).
- Aguas y fritos (pedido del usuario, 2026-12-08): las aguas se sirven
  solas (cada vitrolero llena su vaso; lleno, vuela a la charola si hay
  lugar y empieza otro; si no, espera lleno en el vitrolero). Papas y aros
  se empiezan con un toque y, listos, vuelan solos al escurridor; si está
  lleno siguen en el aceite y se pueden quemar (`ReglasCocina
  ._acomodarListos`, en cada `avanzar`). De la charola y del escurridor
  (2 lugares cada uno) un toque se los da a quien los pidió.
- 4 platos de armado (`ReglasCocina.platos`), en la tabla dos arriba y dos
  abajo (pedido del usuario, 2026-12-08).
- Cada nivel trae a lo más 3 ingredientes para poner encima, 2 aguas y un
  solo frito: papas o aros, nunca los dos (`CatalogoNiveles.max*`; los
  aros llegan en El Mercado). Ya no hay postres (pedido del usuario,
  2026-12-08: menos cosas y más espacio). La niña siempre pide su agua.
- Lo que pasa de un lugar a otro deja un `EventoPartida` de tipo
  `movimiento` con `Ubicacion` de origen y destino (sin pixeles); la
  escena lo hace volar ~0.3 s y no lo dibuja en su destino hasta que
  llega. Las monedas de cada cobro vuelan al contador del HUD.
- Ritmo: los clientes llegan con `CatalogoNiveles.ritmo` del `entre` de
  cada nivel (1.0 desde el 2026-12-15; fue 0.66 y 0.8: se juntaban muy
  rápido los 4). El segundo llega 3 s después del primero
  (`ReglasPartida.segundosDeArranque`), los dos primeros piden poco
  (`GeneradorClientes.clientesSencillos`: a lo más una cosa encima y nada
  aparte). La llegada se adapta a qué tan rápido atiendes (2026-12-15:
  con la cocina más rápida solo alcanzaban a llegar 2):
  `ReglasPartida.filaMinima` (1 al empezar, +1 por cada atendido, hasta
  lugares − 1); con menos que eso en la fila, el siguiente llega 2 s
  después (`respiroTrasSalida`); con la fila en su mínimo o más, al ritmo
  del nivel; con la fila llena, entra 2 s después de que se libere un
  lugar.
  Un cliente que pidió varias cosas recupera 15 % de su paciencia con
  cada una que no es la última (`alivioPorEntrega`; la barra crece
  animada). Esperan 25 % más (`CatalogoNiveles.paciencia`). La partida
  dura 60 s (`CatalogoNiveles.duracion`; antes 90) y los retos de "atiende N
  clientes" ya están a esa medida. La carne se dora poco a poco
  (`ReglasCocina.punto`, 0–2).
- Metas (2026-12-21): salen de `CatalogoNiveles.ganaNormal`, lo que gana en
  cada nivel un jugador normal según `dart run tool/balance/simular.dart`
  (jugadores automáticos de cuatro ritmos). La 1.ª estrella es para quien va
  empezando, la 2.ª para alguien tranquilo y la 3.ª pide jugar bien; suben
  poco a poco por colonia. Si cambian tiempos, precios, llegada de clientes,
  la fiesta o a quién le toca cada plato, hay que correr el simulador (200
  partidas) y actualizar esa tabla y la de `porClientes` (última vez:
  2026-12-23 y 2026-12-24).
- Niveles por clientes (pedido del usuario, 2026-12-24): dos de cada
  colonia no llevan reloj (`Nivel.clientesTotales`, tabla
  `CatalogoNiveles.porClientes`): vienen de 8 a 12 clientes y se acaba
  cuando se va el último (`EstadoPartida.llegaronTodos`, más
  `ReglasPartida.segundosDeCierre` para ver cómo se va). El que se va
  enojado también cuenta y con 3 se pierde. Nunca son el primero de la
  colonia ni el de la fiesta, y su reto no puede ser el de atender
  clientes. Las estrellas siguen siendo por monedas, pero con porcentajes
  más altos (45–50 / 70–74 / 89–92 %): todos atienden a los mismos, así que
  entre alguien tranquilo y uno rápido hay poca diferencia. La cantidad de
  cada nivel se escogió para que un principiante gane tan seguido como con
  reloj; el simulador da su `gana`. Partida rápida y En pareja SIEMPRE van
  con reloj: `CatalogoNiveles.conReloj(nivel)` (mismo nivel, metas de 1
  minuto, por eso `ganaNormal` trae los 24). `enRush` = últimos 15 s o
  últimos 3 clientes. Se avisa en el mapa (sello con reloj o fila), en la
  comanda (`FichaFin`), en la cuenta regresiva y en el HUD (`CuantoFalta`:
  "5/12", verde con los últimos 3).
- "¡En su punto!" (2026-12-20): lo de la plancha tiene un aro que se llena
  (verde), brilla dorado 1 s al quedar listo
  (`ReglasCocina.ventanaEnSuPunto`) y se pone naranja al irse quemando.
  Sacarlo en dorado da +$5 al momento (`propinaEnSuPunto`) y deja el plato
  marcado (`Plato.enSuPunto`). Es solo premio: después vale lo normal. El
  equipo acelera hasta quedar listo; de ahí corre a tiempo normal, para que
  uno mejor no queme más rápido.
- Piñata y Hora de fiesta (2026-12-20): cada plato entregado prende un pico
  (`EstadoPartida.picos`), dos si llevaba algo en su punto. Con los 7 se
  rompe cuando el jugador quiera (`AccionCocina.pinata()`): 6 s
  (`fiestaRestante`, `enFiesta`) en que todo queda listo al instante y no se
  quema, todas las monedas valen doble, nadie pierde la paciencia y la fila
  se llena cada .5 s. Durante la fiesta no se prenden picos.
- Que no se sienta lento (2026-12-15): la carne está en 3.5 s (antes 5),
  salchicha, papas y aros en 3, tortilla en 2, aguas y trompo en 2.5; lo
  que tarda en quemarse después de estar lista no cambió. Los toques
  (`Tocable`) actúan al bajar el dedo, sin esperar a que se levante. En
  los últimos 15 s ya no parpadea el borde rojo (no le gustó al usuario):
  solo el reloj del HUD se pone rojo y la música se acelera.
- "Fuego rápido" (todo se cocina al doble) reemplazó a "Chef turbo"; se
  guarda como `chefTurbo` (`@JsonValue`) para no romper perfiles viejos.
- Precio: 20 + 4 por capa de relleno + 6 por extra. Propina: hasta 50 % del
  precio según la paciencia que quedaba (VIP x2). Combo: entregas a menos de
  5 s entre sí; +25 % del precio por nivel arriba de x1, hasta x3.
- Pierdes con 3 clientes enojados o si al minuto no llegas a la primera meta.
- Estrellas a media partida: al cruzar cada meta sale un `EventoPartida`
  `estrella` (valor 1–3); la escena lo celebra (`EstrellaGanadaEnPartida`).
- Retos (`Nivel.reto`, `TipoReto`: sinQuemar, sinPerder, combo, clientes):
  todos los niveles menos el tutorial traen uno. `ReglasPartida.avanceReto`
  dice cómo va (el HUD lo pinta verde al cumplirse y rojo si ya no se
  puede; en pareja no sale) y `retoCumplido` exige además ganar. El premio
  se suma en `ReglasProgreso.aplicarPartida` (`Recompensa.premioReto`).
  `EstadoPartida.quemados` cuenta cada carne quemada una vez.
- `GeneradorClientes` es determinista por semilla: en versus los dos
  teléfonos reciben la misma fila de clientes.

## Publicar (fastlane, copiado y adaptado de Squeezade)

- `bundle exec fastlane ios beta`: compila el `.ipa` y lo sube a TestFlight
  (grupo interno). Calcula solo el build number (el máximo subido + 1) y lo
  escribe en `pubspec.yaml`; `version_name:X.Y.Z` cambia la versión.
  Correr con `LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8`: sin locale UTF-8 la
  revisión de certificados del llavero truena ("invalid byte sequence").
- `bundle exec fastlane android beta` / `fastlane beta`: Play Console
  (prueba interna) o las dos tiendas con el mismo build number. Mientras la
  app no exista en Play Console, el build number sale solo de TestFlight.
- Llaves en `fastlane/.env` (gitignored, mismas de Squeezade: misma cuenta
  de Apple y de Google). Plantilla en `fastlane/.env.example`.
- Firma de App Store: la lane baja (o crea la primera vez) el perfil de App
  Store con la API key (`get_provisioning_profile`) y exporta con firma
  manual + el certificado "Apple Distribution" del llavero; genera su
  `ExportOptions.plist` en `build/firma/`. La firma automática de Xcode NO
  sirve aquí: pide la cuenta abierta en Xcode o permiso de "firma en la
  nube", que la API key no tiene. Por eso el archivo también se firma a
  mano con ese perfil (`con_firma_manual`: cambia el proyecto solo durante
  el build y lo regresa): el perfil comodín de desarrollo no puede llevar
  Sign in with Apple.
- `ITSAppUsesNonExemptEncryption = false` en Info.plist (igual que Squeezade).
- Android se firma con la llave de subida de Squeezade
  (`~/upload-keystore.jks`, alias `upload`): `android/key.properties`
  (gitignored) es copia del de Squeezade. Sin ese archivo el release sale
  firmado con debug y Play Console lo rechaza. `.aab`:
  `flutter build appbundle --release` →
  `build/app/outputs/bundle/release/app-release.aab`. La primera versión se
  subió a mano en Play Console (0.0.3); desde la 0.0.4 sube
  `bundle exec fastlane beta` (las dos tiendas, prueba interna en Play).
- `android/app/proguard-rules.pro` (Flutter lo agrega solo al release):
  conserva el constructor de las bases de Room. Los anuncios traen
  WorkManager 2.7 / Room 2.2.5 y sin esa regla R8 lo quitaba y la app se
  cerraba al abrir (0.0.11). Probar el release en un emulador antes de
  subir cuando entre una librería nativa nueva.

## Pantallas y modos (MVP)

- Entrada (invitado) → Inicio (Aventura, Rápida, En pareja; Equipo, Mi
  truck, Menús, Tienda, Amigos, Ajustes) → Mapa → Pre-partida (metas, novedad, hasta 2 power-ups) →
  Partida → Resultado. Progreso en `features/jugador` (`ReglasProgreso`:
  estrellas, equipo, power-ups, XP; `ProgresoController` lo guarda).
- Equipo (`features/jugador/domain/equipo.dart`, pantalla Equipo en lugar
  de Mejoras): plancha, freidora, aguas, toldo y letrero, tres piezas cada
  uno. Subir de nivel solo ABRE la siguiente pieza; la mejora llega al
  comprarla con monedas o con chiles de oro (`ReglasProgreso.comprarPieza`).
  Cada pieza es 25 % más rápida (toldo 15 % de paciencia, letrero 20 % de
  propina) y la plancha de lujo trae el 4.º lugar. La partida dibuja la
  pieza que se tiene (`Modificadores.piezaPlancha/piezaFreidora/
  piezaAguas`). Las mejoras de antes (niveles 0–5) se pasan al abrir el
  perfil (`ReglasProgreso.migrar`). Chiles de oro: +2 por nivel subido
  (`PerfilJugador.chiles`); más adelante se compran con dinero.
- Inicio: tu truck como lo arreglaste (`EnTuCalle`; tocar al chef abre
  el creador), los 3 modos y abajo Equipo, Mi truck, Menús, Tienda, Amigos
  y Ajustes. Si un amigo te invita, sale arriba un aviso
  (`AvisoInvitacion`).
- Menús (`MenusScreen`, `CatalogoMenus.precios`): hot dogs (El Estadio,
  nivel 5, $2,500 o 50 chiles) y tacos al pastor (La Feria, nivel 10,
  $5,000 o 100 chiles). Subir de nivel solo abre la compra. Sin el menú se
  puede probar gratis una vez el primer nivel de su colonia
  (`PerfilJugador.pruebas`); el Mapa avisa cómo se abre (`AvisoMenu`).
  `Menu.enPlancha` dice qué va a la plancha (carne, salchicha o tortilla
  en el comal); el pastor sale del trompo (`Cocina.trompo`, listo cada
  `segundosTrompo`). En hot dogs y tacos `Pedido.capas` no lleva pan.
- Mi truck (`features/truck`): pintura, toldo, mascota del letrero, nombre
  (libre, máx. 20, `FiltroNombres` sin groserías, con vista previa) y por
  dentro estilo de cocina y adornos. Todo es solo de adorno; se compra con
  monedas o chiles (`ReglasTruck`, `CatalogoTruck`) y la partida dibuja el
  estilo y los adornos.
- Tienda (`features/tienda`): anuncios con premio (5 de $100 al día, 1 de
  2 chiles), "Duplica tus monedas" al ganar, un intersticial cada 3
  partidas (no con "Sin anuncios") y compras: `chiles_20`, `chiles_60`,
  `chiles_130`, `chiles_300`, `sin_anuncios` y `paquete_lucha`
  (`Producto`). Una compra se cierra con la tienda solo cuando ya quedó
  en el perfil (`ComprasRepository.entregarCon`).
  PENDIENTE del usuario: los IDs de AdMob son los de PRUEBA de Google
  (`tienda_providers.dart`, AndroidManifest e Info.plist) y los productos
  hay que darlos de alta en App Store Connect y Play Console. Los chiles
  los escribe el cliente: cuando haya plan Blaze, validar compras en un
  servidor.
- Amigos (`features/amigos`): solo con Google o Apple (las reglas lo
  exigen con `sign_in_provider`). `miCodigoProvider` (observado desde la
  raíz) publica `publicos/{uid}` cada vez que cambia el perfil, aparta un
  código `ABC-1234` y marca la presencia en RTDB (con `onDisconnect`).
  Solicitudes en `amistades/{a_b}` (las acepta solo quien la recibe),
  visitar el truck por fuera y por dentro (`VisitaScreen`), me gusta,
  reportar e invitar a jugar (crea una sala coop y deja
  `invitaciones/{para}/{de}`). En plan gratis la RTDB aguanta 100
  conexiones a la vez.
- En pareja (`features/pareja`): sala con código de 5 letras en RTDB.
  Versus: cada teléfono simula su cocina con la misma semilla y publica su
  marcador. Cooperativo: el anfitrión simula y publica la partida (JSON) 10
  veces por segundo; el invitado manda `ToqueCoop.cocina(AccionCocina)` y
  dibuja lo que llega. En pareja no hay mejoras ni power-ups ni estrellas.
- Fuera del MVP: ranking.

## Cuenta: invitado, Google y Apple (copiado y adaptado de Squeezade)

- `FirebaseSesionRepository`: invitado (anónimo), Google (`google_sign_in`
  7) y Apple (`sign_in_with_apple` + nonce; solo iOS,
  `appleDisponibleProvider`). Si hay sesión de invitado, la cuenta se
  VINCULA (`linkWithCredential`, mismo uid: no se pierde el avance); si
  esa cuenta ya existía, se entra a ella. `cambios` usa `userChanges`
  para enterarse del vínculo.
- Proveedores en Firebase: anónimo y Google se activan desde
  `firebase.json` (`auth.providers`) con `firebase deploy --only auth`
  (creó los clientes OAuth; los IDs de iOS y web están en el
  repositorio). Apple solo se puede activar en la consola (Authentication
  → Método de acceso → Apple).
- Android: huellas SHA-1/SHA-256 registradas en Firebase (debug, llave de
  subida y las de Play App Signing). Si cambia una firma, agregar la
  huella y correr `flutterfire configure` otra vez.
- iOS: `Runner.entitlements` con Sign in with Apple
  (`CODE_SIGN_ENTITLEMENTS` en el target), capability `APPLE_ID_AUTH`
  activada en el App ID con la API key, y el `REVERSED_CLIENT_ID` de
  Google en `CFBundleURLTypes` de Info.plist.
- Borrar cuenta (Apple lo exige): Ajustes → "Borrar mi cuenta" confirma
  con la misma cuenta, borra `perfiles/{uid}` (la regla ya lo permite al
  dueño), revoca el token de Apple y borra el usuario.

## Diseño en código

- El arte de los SVG del canvas se genera en Dart
  (`lib/shared/presentation/arte/`) y se pinta con `SvgPicture.string`.
- Estilo (toda la app desde la 0.0.18): cada cosa lleva el contorno delgado
  en el tono oscuro de SU color (no todo café), volumen con degradados y
  brillos blancos; sin filtros ni desenfoques (flutter_svg no los pinta) ni
  `<pattern>` (sale pixelado). Los degradados tienen nombre en
  `degradados.dart`, `degradados_menu.dart` y
  `cocina/degradados_cocina.dart`: se usan con `url(#id)` y `documento()`
  agrega solo los que aparecen. `incrustar()` mete un dibujo dentro de otro.
  Nada de `Icons.*` de Material: los íconos son `IconoJuego(Icono.x)`
  (`svg_iconos.dart`).
- Los dibujos que cambian con la cocción van en 12 pasos
  (`pasosDeCoccion`) para que se guarden; la escena los lee todos al
  abrirse (`precarga.dart`) y se guardan hasta 700
  (`svg.cache.maximumSize` en `main.dart`), si no parpadean la primera vez.
  Lo grande que no se mueve (calle, mesa, equipo vacío, papel picado) se
  pinta una sola vez como imagen (`Quieto`) y al cambiar a la fiesta solo
  se pinta la escena que se ve (`CambioAFiesta`): con las dos encimadas la
  fiesta tardaba 20 ms por cuadro y se trababa; así tarda 3. Para ver la escena en movimiento y medir los cuadros:
  `flutter run -t tool/balance/partida_sola.dart` (se juega sola; otro
  nivel con `--dart-define=NIVEL=centro-3`).
- Piezas de los menús (`shared/presentation/widgets/`): `Tonos` (luz, base,
  sombra y línea de cada color; verde = lo siguiente que hay que hacer),
  `Relieve`/`Presionable` (superficie con volumen que se hunde),
  `BotonCaramelo`, `Papel` y `PanelMadera` (papel crema), `Selector`,
  `PildoraDato`, `Interruptor`, `Enlace` y `decoracionCampo`. Para
  preguntar o avisar: `preguntar()`/`mostrarPanel()` (`dialogo.dart`) y
  `avisar()`, no `AlertDialog` ni `SnackBar` sueltos. Para comprar:
  `BotonesCompra`, `SelloEstado` y `SelloCandado`
  (`jugador/presentation/compra.dart`).
- `FondoMenu(lugar:)` pinta un lugar de la colonia (`Lugar`: calle, noche,
  plaza, plazaNoche, taller, fonda, tianguis, vestidor, barra) y YA pone
  los márgenes de los lados (`margenDe`: 40, o más por la cámara): las
  pantallas no ponen los suyos. `adornos` va sobre el fondo, sin márgenes.
  Los errores salen en `EncabezadoMenu(aviso: estado.mensajeDeError)`.
- Tutorial (`tutorial.dart`): `pasoTutorial` SIEMPRE da un texto en el
  primer nivel; si la tarjeta se quitara, la cocina se movería de lugar a
  media partida. `tutorial_test.dart` juega siguiendo solo la mano y exige
  ganar.
- Fredoka y Lilita One van dentro de la app (`assets/fuentes/`, archivos
  de google_fonts con su OFL); `allowRuntimeFetching = false`.
- Escena de la partida (`partida/presentation/escena/`): la calle arriba y
  la cocina pegada abajo con su alto de diseño (`GeometriaPartida`, escala
  `e`). Desde la 0.0.18 la mesa se ve en perspectiva, desde el lado del
  cocinero (`mesa.dart`; el usuario la veía "muy anticuada"): atrás los
  aparatos y la tabla de armar, enfrente (`mostrador.dart`) lo que se
  agarra. Todo lo que va sobre la mesa se dibuja con la misma
  `Perspectiva` (`arte/cocina/perspectiva.dart`), si no se ve chueco.
  `DistribucionCocina` arma por nivel solo las columnas que usa, tan
  grandes como quepan y centradas; lo que sobra es decoración. Nada de
  estaciones con candado (solo el 4.º lugar de la plancha).
- Los aparatos están en `arte/cocina/` (`svg_plancha`, `svg_freidora`,
  `svg_aguas`, `svg_trastes`, `svg_barra`), un dibujo por cada pieza de
  Equipo. `svg_piezas.dart` da esos mismos dibujos para las tarjetas de
  Equipo y para la cocina por dentro (`VentanaCocina`): lo que compras es
  lo que ves al jugar. La freidora se ve de arriba, como la parrilla, y
  freidora, plancha y aguas se ven del mismo tamaño (pedidos del usuario,
  2026-12-08). Lo que se mueve (fuego, aceite, vapor, chorro del agua) va
  aparte, como widgets (`escena/animaciones.dart`) encima del dibujo
  quieto, y cada lugar se toca en todo su cuarto de la estación.
  Lo de cada menú: `svg_hotdog.dart`, `svg_pastor.dart`; la comida armada
  de cualquiera sale de `ComidaApilada`. El truck: `svg_truck.dart`
  (`TruckFigura`, 460 × 290; el nombre va como texto encima).
- Chef (`svg_chef.dart`): `PoseChef` saluda, festeja, espera y triste;
  124 × 180 con los pies a 170. Con `jugador:` va en su tarima de color.
- `ultimaRecompensaProvider` da una `Ganancia` (datos, no texto) y el
  resultado la dibuja (monedas que suben, barra de XP, reto).
- Campos de texto: con el teclado abierto (en horizontal tapa más de la
  mitad) la pantalla se compacta arriba: vista previa + campo + Listo
  (creador de chef; el campo lleva `GlobalKey` para no perder el foco).
- Ingredientes (`svg_ingrediente.dart`) en vista 3/4 con degradados; la
  hamburguesa armada sale de `svgHamburguesa(capas)` (cada capa con su
  forma, de abajo arriba). La burbuja de pedido (`BurbujaPedido`, 74 de
  alto, a la derecha del cliente): la hamburguesa con sus capas, a un lado
  con qué va en íconos grandes ("×2" si va doble), los extras como etiquetas
  redondas en la orilla y la paciencia abajo.
- Clientes (`svg_cliente.dart`, `zona_calle.dart`): se asoman por la barra
  del truck (`ClienteAsomado`: busto + manos encima de la barra) y en los
  menús van de pie (`ClienteFigura`). Llegan caminando desde un lado
  (`ClienteEnBanqueta`, 750 ms), brincan con cada entrega, bailan en la
  fiesta y se van mordiendo su comida o pisando fuerte (`ClienteSaliendo`).
  Al moverse se estiran desde la barra (`_Estirado`), nunca se despegan.
  Las burbujas van en su propia capa ENCIMA de todos los clientes
  (`BurbujaEnBanqueta`, aparece al llegar): así ningún cliente tapa el
  pedido ni las bebidas del de al lado (pedido del usuario, 2026-12-08).
- HUD (`hud_partida.dart`): reloj (o cuántos clientes van), monedas con la barra hacia las 3
  estrellas, 3 corazones y el reto; en la fiesta la meta deja su lugar al
  letrero con lo que queda. El combo va en letras debajo de la piñata
  (`LetreroCombo`). Lo bueno sale en letras sueltas con contorno y lo que no
  se pudo en una etiqueta crema (`AvisoFlotante`). El reto se encoge si no
  cabe (dos ayudas y el reto ya decidido).
- Platos de armado (pedido del usuario, 2026-12-15: no se distinguía qué
  llevaba): en la orilla izquierda de cada plato, una columna de fichas
  (`FichaIngrediente`) con lo que ya tiene, lo primero abajo, con la misma
  regla que la burbuja (`conQueVa`: la base solo si va doble, "×2"). Lo
  que va encima de la carne se dibuja grueso (`svg_hamburguesa.dart`: el
  aguacate con su cáscara oscura, las salsas escurren) y la hamburguesa
  muy alta se angosta para caber en su plato.
- Aguas: los recipientes y los vasos van grandes (pedido del usuario,
  2026-12-15: se veían chicas).
- Victoria: `CelebracionVictoria` (confeti, listón, estrellas que caen,
  monedas que suben y el chef festejando con `PoseChef.festeja`).
- Ícono de la app: concepto A del logo (la hamburguesa hace de "M") sobre
  talavera turquesa. Los PNG (`assets/icono/`) salen de
  `flutter test tool/icono/generar_icono.dart` y se reparten con
  `dart pub global run flutter_launcher_icons` (config en
  `flutter_launcher_icons.yaml`; va global porque dentro del proyecto baja
  dependencias). OJO: la herramienta cambia por error
  `ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS` a
  `AppIcon` en `project.pbxproj`: hay que regresarlo a `YES`.
  `assets/icono/icono_play_512.png` es el de la ficha de Play Console.
- Arranque: `flutter_native_splash` (`flutter_native_splash.yaml`,
  hamburguesa-M sobre turquesa `#17B2A6`; OJO: la herramienta reescribe
  AndroidManifest e Info.plist, hay que revisar que sigan
  `sensorLandscape` y `UIStatusBarHidden`) y luego `ArranqueAnimado`
  (en `MaterialApp.builder`) arma el logo completo y se desvanece.
- `TamanoMinimo` (en `MaterialApp.builder`): toda pantalla mide 844 × 390
  de espacio lógico o más, con uno de los dos lados justo: en un iPhone SE
  la app se encoge pareja (844 × 474) y en un iPad crece (844 × 587). Se
  diseña para 844 × 390; lo que sobra de alto lo llena el fondo: las
  figuras se pegan abajo y los paneles van centrados.

## Sonido

- `Sonidos` (`lib/shared/sonido/`): interfaz con efectos (`Sonido`),
  música (`Musica.menu`/`partida`/`fiesta`), chisporroteo de la plancha y pausa;
  `SonidosAudioplayers` usa audioplayers (un pool por efecto, respeta el
  modo silencio y se pausa en segundo plano). En pruebas: `SonidosMudos`.
- Android: ningún reproductor pide el foco de audio
  (`AndroidAudioFocus.none`, uso `game`). Con el foco por defecto cada
  efecto se lo quitaba a la música y audioplayers la pausaba para siempre
  (la música no sonaba en Android hasta la 0.0.12).
- `SonidoDePartida` (envuelve la partida y las dos de pareja) traduce los
  eventos a sonidos y vibración (cada entrega seguida sube una nota:
  `Sonido.deCombo`); `FondoMenu` pone la música del menú.
  Ajustes tiene Música y Efectos (`sonidoSegunAjustes` los aplica).
- Los sonidos son sintéticos: `python3 tool/sonidos/generar_sonidos.py`
  escribe `assets/sonidos/` (wav, y la música en m4a con `afconvert`). El
  ruido sale de un azar con semilla: lo nuevo va al final para que lo de
  antes quede igual.

## Métricas (Analytics y Crashlytics)

- `Metricas` (`lib/shared/metricas/`): `MetricasFirebase` manda eventos
  recomendados de juegos (`level_start`, `level_end` con modo, estrellas,
  monedas, clientes, combo, strikes, quemados y reto; `tutorial_complete`
  la primera vez que se gana el tutorial; `level_up`,
  `spend_virtual_currency`, `login`). Sin Firebase (pruebas) el provider da
  `MetricasMudas`. `metricasSegunSesion` pone el uid.
- `main.dart`: en debug no se recolecta nada (lo que se juega desde VS
  Code no ensucia); en release los errores de Flutter y de Dart van a
  Crashlytics. Android trae el plugin de Gradle
  `com.google.firebase.crashlytics`; en iOS no se suben dSYM todavía (los
  errores de Dart llegan bien porque no se ofusca).

## Pruebas

- `flutter test`: reglas, controllers (con fakes) y
  `test/pantallas_test.dart`, que monta cada pantalla en iPhone SE,
  iPhone 14 y iPad con las fuentes reales (`test/flutter_test_config.dart`)
  y falla si algo se desborda.
- Capturas para revisar a ojo (quedan en `test/capturas/`, no se suben):
  `flutter test test/pantallas_test.dart --dart-define=CAPTURAS=true --update-goldens`
- Reglas de Firebase en los emuladores:
  `firebase emulators:exec --only database,firestore --project demo-cocina "node scripts/probar_reglas.js"`

## Estado (2026-12-24)

MVP completo y en las dos tiendas (TestFlight y prueba interna de Play).
En la 0.0.18: rediseño de toda la app (las 17 pantallas, chef, truck,
botones, íconos, ícono de la app) y la cocina en perspectiva. No cambió
nada de reglas, tiempos ni precios. En la 0.0.19: cada plato es del cliente
que lleva más tiempo esperando. En la 0.0.20: dos niveles de cada colonia
son por número de clientes, sin reloj. Todavía es ambiente de pruebas: el
usuario autorizó reiniciar perfiles si un cambio lo necesita (2026-12-21);
hasta la 0.0.18 no ha hecho falta.

Pendiente del usuario para la tienda: cuenta de AdMob (IDs reales) y dar
de alta los productos en App Store Connect y Play Console. Diseño en los
canvas de arriba; análisis en `docs/analisis-personalizacion-y-amigos.md`.

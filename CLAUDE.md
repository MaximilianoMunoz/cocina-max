# Cocina Max

Juego móvil casual de cocina contra reloj: armar hamburguesas pasando por
estaciones dentro de un food truck mexicano; partidas de 90 s, solo o en
pareja (cooperativo y versus en línea). Español de México, solo horizontal.

- **Diseño**: canvas de Claude Design https://claude.ai/artifact/JFdjZCz4p6NcgHBiM1bkEM
  (páginas: La partida, En pareja, Pantallas, Design system). El brief está en
  `docs/prompt-diseno.md`. Los colores y tipografías del código salen del
  tablero "Fundamentos" (`lib/app/tema/`).
- **Repo**: https://github.com/MaximilianoMunoz/cocina-max (rama `main`).
- **Firebase**: proyecto `cocina-max-222cc`, apps registradas con
  `flutterfire configure` (`lib/firebase_options.dart`). Auth anónimo
  activo. Firestore `(default)` en `nam5` (`perfiles/{uid}`) y Realtime
  Database `cocina-max-222cc-default-rtdb` en `us-central1`
  (`salas/{codigo}`). Reglas en `firestore.rules` y `database.rules.json`;
  se despliegan con `firebase deploy --only firestore,database`.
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
  que les falten (`platoPara`). Papas, aguas y postres se entregan directo
  al cliente que los pidió; cada parte se palomea y el cliente paga cuando
  tiene todo.
- Nada se tiene que quemar (pedido del usuario, 2026-12-07): la carne
  dorada pasa a un plato aunque nadie la haya pedido y se le puede seguir
  armando encima (`platoPara`: primero el plato elegido, luego el que
  sirva a un pedido, luego uno libre). Papas y aros listos sin cliente van
  al escurridor (abajo de la freidora) y los vasos a la charola de aguas
  (abajo de los vitroleros), 2 lugares cada uno; de ahí un toque se los da
  a quien los pida.
- Cada nivel trae a lo más 4 ingredientes para la hamburguesa, 2 aguas y 1
  postre (`CatalogoNiveles.max*`); en El Mercado rotan.
- Lo que pasa de un lugar a otro deja un `EventoPartida` de tipo
  `movimiento` con `Ubicacion` de origen y destino (sin pixeles); la
  escena lo hace volar ~0.3 s y no lo dibuja en su destino hasta que
  llega. Las monedas de cada cobro vuelan al contador del HUD.
- Ritmo: los clientes llegan con `CatalogoNiveles.ritmo` (0.6) del `entre`
  de cada nivel y los 3 primeros casi juntos; las metas se calculan con el
  `entre` original. La carne se dora poco a poco (`ReglasCocina.punto`, 0–2) con
  un relojito chico en la esquina (`RelojCoccion`).
- "Fuego rápido" (todo se cocina al doble) reemplazó a "Chef turbo"; se
  guarda como `chefTurbo` (`@JsonValue`) para no romper perfiles viejos.
- Precio: 20 + 4 por capa de relleno + 6 por extra. Propina: hasta 50 % del
  precio según la paciencia que quedaba (VIP x2). Combo: entregas a menos de
  5 s entre sí; +25 % del precio por nivel arriba de x1, hasta x3.
- Pierdes con 3 clientes enojados o si a los 90 s no llegas a la primera meta.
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

## Pantallas y modos (MVP)

- Entrada (invitado) → Inicio (Aventura, Rápida, En pareja; Mejoras, Chef,
  Ajustes) → Mapa → Pre-partida (metas, novedad, hasta 2 power-ups) →
  Partida → Resultado. Progreso en `features/jugador` (`ReglasProgreso`:
  estrellas, mejoras, power-ups, XP; `ProgresoController` lo guarda).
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
- Fredoka y Lilita One van dentro de la app (`assets/fuentes/`, archivos
  de google_fonts con su OFL); `allowRuntimeFetching = false`.
- Escena de la partida (`partida/presentation/escena/`): la calle arriba y
  la cocina pegada abajo con su alto de diseño (`GeometriaPartida`, escala
  `e`). `DistribucionCocina` arma por nivel solo las columnas que usa:
  freidora/escurridor, plancha 2 × 2/carne cruda, platos/tazones,
  aguas/charola y postres, basura (y la del tutorial en el primer nivel),
  tan grandes como quepan y centradas; lo que sobra es decoración. Nada de
  estaciones con candado (solo el 4.º lugar de la plancha).
- Ingredientes (`svg_ingrediente.dart`) en vista 3/4 con degradados; la
  hamburguesa armada sale de `svgHamburguesa(capas)` (cada capa con su
  forma, de abajo arriba). La burbuja de pedido (`BurbujaPedido`) muestra
  la hamburguesa grande y al lado un ícono por ingrediente (×2 si se
  repite) y los extras; con 4 rellenos se encoge con `FittedBox`.
- Clientes (`zona_calle.dart`): llegan caminando desde un lado
  (`ClienteEnBanqueta`, 750 ms, la burbuja aparece al llegar), brincan con
  cada entrega y se van contentos (corazones) o pisando fuerte con humo
  (`ClienteSaliendo`).
- Victoria: `CelebracionVictoria` (confeti, listón, estrellas que caen,
  monedas que suben y el chef festejando con `PoseChef.festejando`).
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
- `TamanoMinimo` (en `MaterialApp.builder`): toda pantalla tiene al menos
  844 × 390 de espacio lógico; en pantallas más chicas (iPhone SE) la app
  entera se encoge pareja.

## Sonido

- `Sonidos` (`lib/shared/sonido/`): interfaz con efectos (`Sonido`),
  música (`Musica.menu`/`partida`), chisporroteo de la plancha y pausa;
  `SonidosAudioplayers` usa audioplayers (un pool por efecto, respeta el
  modo silencio y se pausa en segundo plano). En pruebas: `SonidosMudos`.
- `SonidoDePartida` (envuelve la partida y las dos de pareja) traduce los
  eventos a sonidos y vibración; `FondoMenu` pone la música del menú.
  Ajustes tiene Música y Efectos (`sonidoSegunAjustes` los aplica).
- Los sonidos son sintéticos: `python3 tool/sonidos/generar_sonidos.py`
  escribe `assets/sonidos/` (wav, y la música en m4a con `afconvert`).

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

## Estado (2026-12-07)

MVP completo y en las dos tiendas (TestFlight y prueba interna de Play);
la última subida es la 0.0.7 (7). Después de la 0.0.7: arte nuevo de
ingredientes y burbujas, clientes que llegan caminando, sonido y música,
estrellas a media partida, retos, Analytics y Crashlytics.

Siguiente idea grande (personalizar truck y cocina con equipo que se ve,
decoración por ranuras, menús nuevos y amigos): análisis en
`docs/analisis-personalizacion-y-amigos.md`, pendiente de que el dueño
decida.

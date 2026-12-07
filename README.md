# Cocina Max

Juego móvil casual de cocina contra reloj (Flutter, iOS y Android, solo en
horizontal). Armas hamburguesas pasando por las estaciones de un food truck
mexicano y ganas entregando pedidos antes de que los clientes se desesperen.
Partidas de 90 segundos, solo o en pareja.

- Diseño: canvas "Cocina Max" en Claude Design (ver `CLAUDE.md`).
- Firebase: proyecto `cocina-max-222cc`.
- Bundle ID / applicationId: `com.cocinamax.app`.

## Correr

```bash
flutter pub get
dart run build_runner build
flutter run
```

O desde VS Code con la configuración "Cocina Max" (`.vscode/launch.json`).

## Revisar

```bash
flutter analyze
flutter test
bash scripts/check_arquitectura.sh
```

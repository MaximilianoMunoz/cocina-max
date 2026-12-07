fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

### beta

```sh
[bundle exec] fastlane beta
```

Sube el mismo build a TestFlight y a Play Console. Opcional build_number:N version_name:X.Y.Z track:<track>

----


## iOS

### ios beta

```sh
[bundle exec] fastlane ios beta
```

Compila y sube un build a TestFlight (grupo interno). Opcional build_number:N version_name:X.Y.Z

### ios release

```sh
[bundle exec] fastlane ios release
```

Promueve el build más reciente a distribución externa en TestFlight

----


## Android

### android beta

```sh
[bundle exec] fastlane android beta
```

Compila y sube un .aab a Play Console (prueba interna). Opcional build_number:N version_name:X.Y.Z track:<track>

### android release

```sh
[bundle exec] fastlane android release
```

Promueve el track de prueba a producción en Play Console. Opcional track:<track>

----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).

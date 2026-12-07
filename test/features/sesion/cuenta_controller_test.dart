import 'package:cocina_max/features/jugador/application/perfil_providers.dart';
import 'package:cocina_max/features/jugador/data/fake_perfil_repository.dart';
import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/data/fake_sesion_repository.dart';
import 'package:cocina_max/features/sesion/domain/usuario_sesion.dart';
import 'package:cocina_max/shared/application/errores.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _invitado = UsuarioSesion(uid: 'invitado-1', esInvitado: true);

Future<ProviderContainer> _entorno(
  FakeSesionRepository sesion, {
  FakePerfilRepository? perfiles,
}) async {
  final container = ProviderContainer.test(
    overrides: [
      sesionRepositoryProvider.overrideWithValue(sesion),
      perfilRepositoryProvider.overrideWithValue(
        perfiles ?? FakePerfilRepository(),
      ),
    ],
  );
  container.listen(cuentaControllerProvider, (_, _) {});
  await container.read(cuentaControllerProvider.future);
  return container;
}

void main() {
  test(
    'un invitado que entra con Google conserva su avance (mismo uid)',
    () async {
      final sesion = FakeSesionRepository(inicial: _invitado);
      final container = await _entorno(sesion);

      await container.read(cuentaControllerProvider.notifier).entrarConGoogle();

      expect(container.read(cuentaControllerProvider).hasError, isFalse);
      expect(sesion.actual?.uid, 'invitado-1');
      expect(sesion.actual?.esInvitado, isFalse);
      expect(sesion.actual?.proveedores, [ProveedorSesion.google]);
    },
  );

  test('si la cuenta de Apple ya existía, se entra a esa', () async {
    final sesion = FakeSesionRepository(inicial: _invitado)
      ..cuentasExistentes[ProveedorSesion.apple] = const UsuarioSesion(
        uid: 'apple-viejo',
        esInvitado: false,
        proveedores: [ProveedorSesion.apple],
      );
    final container = await _entorno(sesion);

    await container.read(cuentaControllerProvider.notifier).entrarConApple();

    expect(sesion.actual?.uid, 'apple-viejo');
  });

  test('cerrar la hoja de Google no es un error', () async {
    final sesion = FakeSesionRepository(inicial: _invitado, cancela: true);
    final container = await _entorno(sesion);

    await container.read(cuentaControllerProvider.notifier).entrarConGoogle();

    final estado = container.read(cuentaControllerProvider);
    expect(estado.hasError, isFalse);
    expect(estado.isLoading, isFalse);
    expect(sesion.actual?.esInvitado, isTrue);
  });

  test('si falla, el mensaje queda listo para la pantalla', () async {
    final container = await _entorno(
      FakeSesionRepository(inicial: _invitado, fallaCon: 'Sin conexión.'),
    );

    await container.read(cuentaControllerProvider.notifier).entrarConGoogle();

    expect(
      container.read(cuentaControllerProvider).mensajeDeError,
      'Sin conexión.',
    );
  });

  test('borrar la cuenta borra también el avance', () async {
    const cuenta = UsuarioSesion(
      uid: 'google-1',
      esInvitado: false,
      proveedores: [ProveedorSesion.google],
    );
    final perfiles = FakePerfilRepository();
    await perfiles.guardar(const PerfilJugador(uid: 'google-1', monedas: 500));
    final sesion = FakeSesionRepository(inicial: cuenta);
    final container = await _entorno(sesion, perfiles: perfiles);

    await container.read(cuentaControllerProvider.notifier).borrarCuenta();

    expect(perfiles.perfil('google-1'), isNull);
    expect(sesion.actual, isNull);
  });

  test('cerrar sesión deja sin sesión', () async {
    const cuenta = UsuarioSesion(
      uid: 'google-1',
      esInvitado: false,
      proveedores: [ProveedorSesion.google],
    );
    final sesion = FakeSesionRepository(inicial: cuenta);
    final container = await _entorno(sesion);

    await container.read(cuentaControllerProvider.notifier).salir();

    expect(sesion.actual, isNull);
  });
}

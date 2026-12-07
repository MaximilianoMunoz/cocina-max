import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/data/fake_sesion_repository.dart';
import 'package:cocina_max/shared/application/errores.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<ProviderContainer> _entorno(FakeSesionRepository fake) async {
  final container = ProviderContainer.test(
    overrides: [sesionRepositoryProvider.overrideWithValue(fake)],
  );
  // Un controller autoDispose debe estar observado y construido antes de
  // pedirle algo (mismo cuidado que en Squeezade).
  container.listen(entrarComoInvitadoProvider, (_, _) {});
  await container.read(entrarComoInvitadoProvider.future);
  return container;
}

void main() {
  test('entrar como invitado deja una sesión de invitado', () async {
    final container = await _entorno(FakeSesionRepository());

    await container.read(entrarComoInvitadoProvider.notifier).entrar();

    expect(container.read(entrarComoInvitadoProvider).hasError, isFalse);
    container.listen(sesionActualProvider, (_, _) {});
    final usuario = await container.read(sesionActualProvider.future);
    expect(usuario?.esInvitado, isTrue);
  });

  test('si el acceso falla, el mensaje queda listo para mostrarse', () async {
    final container = await _entorno(
      FakeSesionRepository(fallaCon: 'El acceso como invitado está apagado.'),
    );

    await container.read(entrarComoInvitadoProvider.notifier).entrar();

    expect(
      container.read(entrarComoInvitadoProvider).mensajeDeError,
      'El acceso como invitado está apagado.',
    );
  });
}

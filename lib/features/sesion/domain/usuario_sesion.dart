import 'package:freezed_annotation/freezed_annotation.dart';

part 'usuario_sesion.freezed.dart';
part 'usuario_sesion.g.dart';

/// Con qué cuenta se entró, además de invitado.
enum ProveedorSesion { google, apple }

/// La sesión vista por la app, sin depender del `User` de Firebase.
@freezed
abstract class UsuarioSesion with _$UsuarioSesion {
  const factory UsuarioSesion({
    required String uid,
    required bool esInvitado,
    String? nombre,
    String? correo,

    /// Cuentas vinculadas (vacío = solo invitado).
    @Default(<ProveedorSesion>[]) List<ProveedorSesion> proveedores,
  }) = _UsuarioSesion;

  factory UsuarioSesion.fromJson(Map<String, dynamic> json) =>
      _$UsuarioSesionFromJson(json);
}

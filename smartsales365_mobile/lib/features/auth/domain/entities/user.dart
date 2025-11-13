import 'package:equatable/equatable.dart';

enum UserRole {
  admin,
  cliente,
  tecnico,  // ✅ NUEVO ROL
}

class User extends Equatable {
  final int id;
  final String username;
  final String email;
  final String? firstName;
  final String? lastName;
  final String? telefono;
  final String? direccion;
  final String? rolNombre;
  final UserRole role;

  const User({
    required this.id,
    required this.username,
    required this.email,
    this.firstName,
    this.lastName,
    this.telefono,
    this.direccion,
    this.rolNombre,
    required this.role,
  });

  // ✅ HELPER METHODS
  bool get isAdmin => role == UserRole.admin;
  bool get isCliente => role == UserRole.cliente;
  bool get isTecnico => role == UserRole.tecnico;  // ✅ NUEVO

  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();
  String get displayName => fullName.isEmpty ? username : fullName;

  @override
  List<Object?> get props => [
        id,
        username,
        email,
        firstName,
        lastName,
        telefono,
        direccion,
        rolNombre,
        role,
      ];
}
import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.username,
    required super.email,
    super.firstName,
    super.lastName,
    super.telefono,
    super.direccion,
    super.rolNombre,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // ✅ Mapear el rol del backend al enum
    UserRole role = UserRole.cliente; // Default
    
    final rolNombre = json['rol_nombre'] as String?;
    if (rolNombre != null) {
      switch (rolNombre.toLowerCase()) {
        case 'administrador':
        case 'admin':
          role = UserRole.admin;
          break;
        case 'tecnico':
        case 'técnico':
        case 'soporte':
          role = UserRole.tecnico;  // ✅ NUEVO
          break;
        case 'cliente':
        default:
          role = UserRole.cliente;
          break;
      }
    }

    return UserModel(
      id: json['id'] as int,
      username: json['username'] as String,
      email: json['email'] as String,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      telefono: json['telefono'] as String?,
      direccion: json['direccion'] as String?,
      rolNombre: rolNombre,
      role: role,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'telefono': telefono,
      'direccion': direccion,
      'rol_nombre': rolNombre,
    };
  }
}
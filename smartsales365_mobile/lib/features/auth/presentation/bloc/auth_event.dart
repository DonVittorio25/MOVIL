import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

// ==========================================
// 🔐 LOGIN
// ==========================================
class LoginRequested extends AuthEvent {
  final String username;
  final String password;

  const LoginRequested({
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [username, password];
}

// ==========================================
// 🚪 LOGOUT
// ==========================================
class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}

// ==========================================
// 📝 REGISTER
// ==========================================
class RegisterRequested extends AuthEvent {
  final String username;
  final String email;
  final String password;
  final String? firstName;
  final String? lastName;
  final String? telefono;
  final String? direccion;

  const RegisterRequested({
    required this.username,
    required this.email,
    required this.password,
    this.firstName,
    this.lastName,
    this.telefono,
    this.direccion,
  });

  @override
  List<Object?> get props => [
        username,
        email,
        password,
        firstName,
        lastName,
        telefono,
        direccion,
      ];
}

// ==========================================
// 🔍 CHECK AUTH STATUS
// ==========================================
class CheckAuthStatus extends AuthEvent {
  const CheckAuthStatus();
}
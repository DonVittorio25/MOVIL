import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

// ==========================================
// 🔵 ESTADO INICIAL
// ==========================================
class AuthInitial extends AuthState {
  const AuthInitial();
}

// ==========================================
// ⏳ CARGANDO
// ==========================================
class AuthLoading extends AuthState {
  const AuthLoading();
}

// ==========================================
// ✅ AUTENTICADO
// ==========================================
class Authenticated extends AuthState {
  final User user;

  const Authenticated(this.user);

  @override
  List<Object?> get props => [user];
}

// ==========================================
// ❌ NO AUTENTICADO
// ==========================================
class Unauthenticated extends AuthState {
  const Unauthenticated();
}

// ==========================================
// 🔴 ERROR
// ==========================================
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

// ==========================================
// ✅ REGISTRO EXITOSO
// ==========================================
class RegisterSuccess extends AuthState {
  final String message;

  const RegisterSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
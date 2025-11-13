import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/check_auth_status_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final RegisterUseCase registerUseCase;
  final CheckAuthStatusUseCase checkAuthStatusUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.registerUseCase,
    required this.checkAuthStatusUseCase,
  }) : super(const AuthInitial()) {
    // ==========================================
    // 🔐 LOGIN
    // ==========================================
    on<LoginRequested>((event, emit) async {
      emit(const AuthLoading());

      final result = await loginUseCase(
        username: event.username,
        password: event.password,
      );

      result.fold(
        (failure) => emit(AuthError(failure.message)),
        (user) => emit(Authenticated(user)),
      );
    });

    // ==========================================
    // 🚪 LOGOUT
    // ==========================================
    on<LogoutRequested>((event, emit) async {
      emit(const AuthLoading());

      final result = await logoutUseCase();

      result.fold(
        (failure) => emit(AuthError(failure.message)),
        (_) => emit(const Unauthenticated()),
      );
    });

    // ==========================================
    // 📝 REGISTER
    // ==========================================
    on<RegisterRequested>((event, emit) async {
      emit(const AuthLoading());

      final result = await registerUseCase(
        username: event.username,
        email: event.email,
        password: event.password,
        firstName: event.firstName,
        lastName: event.lastName,
        telefono: event.telefono,
        direccion: event.direccion,
      );

      result.fold(
        (failure) => emit(AuthError(failure.message)),
        (user) => emit(const RegisterSuccess(
            'Usuario registrado exitosamente. Por favor inicia sesión.')),
      );
    });

    // ==========================================
    // 🔍 CHECK AUTH STATUS
    // ==========================================
    on<CheckAuthStatus>((event, emit) async {
      emit(const AuthLoading());

      final isLoggedIn = await checkAuthStatusUseCase();

      if (isLoggedIn) {
        // Si hay sesión, pero no tenemos el usuario, pedimos que haga login de nuevo
        emit(const Unauthenticated());
      } else {
        emit(const Unauthenticated());
      }
    });
  }
}
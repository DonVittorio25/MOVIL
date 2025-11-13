import 'package:dio/dio.dart';
import '../models/login_response_model.dart';
import '../models/user_model.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(String username, String password);
  Future<UserModel> register({
    required String username,
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? telefono,
    String? direccion,
  });
  Future<void> logout(String refreshToken);
  Future<void> requestPasswordReset(String email);
  Future<void> confirmPasswordReset(String token, String newPassword);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<LoginResponseModel> login(String username, String password) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        return LoginResponseModel.fromJson(response.data);
      } else {
        throw ServerException('Error al iniciar sesión');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException('Credenciales inválidas');
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException('Tiempo de espera agotado');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException('Sin conexión a internet');
      } else {
        throw ServerException(e.response?.data['error'] ?? 'Error desconocido');
      }
    } catch (e) {
      throw ServerException('Error inesperado: $e');
    }
  }

  @override
  Future<UserModel> register({
    required String username,
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? telefono,
    String? direccion,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: {
          'username': username,
          'email': email,
          'password': password,
          if (firstName != null) 'first_name': firstName,
          if (lastName != null) 'last_name': lastName,
          if (telefono != null) 'telefono': telefono,
          if (direccion != null) 'direccion': direccion,
        },
      );

      if (response.statusCode == 201) {
        return UserModel.fromJson({
          'id': 0,
          'username': username,
          'email': email,
          'first_name': firstName,
          'last_name': lastName,
          'telefono': telefono,
          'direccion': direccion,
          'rol_nombre': 'Cliente',
        });
      } else {
        throw ServerException('Error al registrar usuario');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        final errors = e.response?.data;
        throw ValidationException(errors.toString());
      }
      throw ServerException('Error al registrar: ${e.message}');
    }
  }

  @override
  Future<void> logout(String refreshToken) async {
    try {
      await _dio.post(
        ApiConstants.logout,
        data: {'refresh': refreshToken},
      );
    } on DioException catch (e) {
      throw ServerException('Error al cerrar sesión: ${e.message}');
    }
  }

  @override
  Future<void> requestPasswordReset(String email) async {
    try {
      await _dio.post(
        ApiConstants.passwordResetRequest,
        data: {'email': email},
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw ValidationException('No existe un usuario con ese correo');
      }
      throw ServerException('Error al solicitar recuperación');
    }
  }

  @override
  Future<void> confirmPasswordReset(String token, String newPassword) async {
    try {
      await _dio.post(
        ApiConstants.passwordResetConfirm,
        data: {
          'token': token,
          'new_password': newPassword,
        },
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw ValidationException('Token inválido o expirado');
      }
      throw ServerException('Error al restablecer contraseña');
    }
  }
}
import 'package:dartz/dartz.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/storage/secure_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SecureStorage secureStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
  });

  @override
  Future<Either<Failure, User>> login(String username, String password) async {
    try {
      final loginResponse = await remoteDataSource.login(username, password);
      
      // 💾 Guardar tokens
      await secureStorage.saveAccessToken(loginResponse.access);
      await secureStorage.saveRefreshToken(loginResponse.refresh);
      
      return Right(loginResponse.user);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Error inesperado: $e'));
    }
  }

  @override
  Future<Either<Failure, User>> register({
    required String username,
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? telefono,
    String? direccion,
  }) async {
    try {
      final user = await remoteDataSource.register(
        username: username,
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        telefono: telefono,
        direccion: direccion,
      );
      
      return Right(user);
    } on ValidationException catch (e) {
      return Left(ValidationFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Error inesperado: $e'));
    }
  }
  @override
Future<Either<Failure, void>> logout() async {
  try {
    final refreshToken = await secureStorage.getRefreshToken();
    
    if (refreshToken != null) {
      await remoteDataSource.logout(refreshToken);
    }
    
    await secureStorage.clearTokens();
    
    return const Right<Failure, void>(null);  // ✅ Especificar tipos explícitamente
  } on ServerException catch (e) {
    return Left(ServerFailure(e.message));
  } catch (e) {
    return const Left(ServerFailure('Error al cerrar sesión'));  // ✅ Agregar const aquí también
  }
}
  

  @override
  Future<Either<Failure, void>> requestPasswordReset(String email) async {
    try {
      await remoteDataSource.requestPasswordReset(email);
      return const Right(null);
    } on ValidationException catch (e) {
      return Left(ValidationFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> confirmPasswordReset(
    String token,
    String newPassword,
  ) async {
    try {
      await remoteDataSource.confirmPasswordReset(token, newPassword);
      return const Right(null);
    } on ValidationException catch (e) {
      return Left(ValidationFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return await secureStorage.hasValidSession();
  }
}
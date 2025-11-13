import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String username, String password);
  
  Future<Either<Failure, User>> register({
    required String username,
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? telefono,
    String? direccion,
  });
  
  Future<Either<Failure, void>> logout();
  
  Future<Either<Failure, void>> requestPasswordReset(String email);
  
  Future<Either<Failure, void>> confirmPasswordReset(
    String token,
    String newPassword,
  );
  
  Future<bool> isLoggedIn();
}
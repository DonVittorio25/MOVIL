import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, User>> call({
    required String username,
    required String email,
    required String password,
    String? firstName,
    String? lastName,
    String? telefono,
    String? direccion,
  }) async {
    return await repository.register(
      username: username,
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      telefono: telefono,
      direccion: direccion,
    );
  }
}
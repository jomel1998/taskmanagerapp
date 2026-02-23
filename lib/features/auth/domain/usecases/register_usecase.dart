import 'package:taskmanagerapp/core/usecase/usecase.dart';
import '../entities/user_entity.dart';
import 'package:taskmanagerapp/features/auth/domain/repositories/auth_repository.dart';


class RegisterParams {
  final String email;
  final String password;

  RegisterParams(this.email, this.password);
}

class RegisterUseCase implements UseCase<UserEntity?, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<UserEntity?> call(RegisterParams params) {
    return repository.register(params.email, params.password);
  }
}
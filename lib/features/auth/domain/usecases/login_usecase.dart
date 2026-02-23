import 'package:taskmanagerapp/core/usecase/usecase.dart';
import 'package:taskmanagerapp/features/auth/domain/entities/user_entity.dart';
import 'package:taskmanagerapp/features/auth/domain/repositories/auth_repository.dart';


class LoginParams {
  final String email;
  final String password;

  LoginParams(this.email, this.password);
}

class LoginUseCase implements UseCase<UserEntity?, LoginParams> {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<UserEntity?> call(LoginParams params) {
    return repository.signIn(params.email, params.password);
  }
}
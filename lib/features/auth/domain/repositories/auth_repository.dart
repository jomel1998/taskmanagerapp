
import 'package:taskmanagerapp/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> signIn(String email, String password);
  Future<UserEntity?> register(String email, String password);
  Future<void> signOut();
}
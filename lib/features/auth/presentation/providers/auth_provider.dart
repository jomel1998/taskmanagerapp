

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:taskmanagerapp/features/auth/domain/usecases/login_usecase.dart';
import 'package:taskmanagerapp/features/auth/domain/usecases/register_usecase.dart';
import 'package:taskmanagerapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:taskmanagerapp/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:taskmanagerapp/features/auth/presentation/providers/auth_state_notifier.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(),
);

final loginUseCaseProvider = Provider(
  (ref) => LoginUseCase(ref.read(authRepositoryProvider)),
);

final registerUseCaseProvider = Provider(
  (ref) => RegisterUseCase(ref.read(authRepositoryProvider)),
);

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(
    ref.read(loginUseCaseProvider),
    ref.read(registerUseCaseProvider),
  ),
);
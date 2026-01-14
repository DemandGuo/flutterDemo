// core/di/providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/login/data/datasources/auth_api.dart';
import '../../features/login/data/repositories/auth_repository_impl.dart';
import '../../features/login/domain/repositories/auth_repository.dart';
import '../../features/login/domain/usecases/login_usecase.dart';
import '../../features/login/presentation/login_state.dart';
import '../../features/login/presentation/login_view_model.dart';

/// 1️⃣ 最底层：API
final authApiProvider = Provider<AuthApi>((ref) {
  return AuthApi();
});

/// 2️⃣ Repository（依赖抽象）
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.read(authApiProvider));
});

/// 3️⃣ UseCase（业务规则）
final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.read(authRepositoryProvider));
});

/// 4️⃣ ViewModel（状态 + 行为）
final loginViewModelProvider = NotifierProvider<LoginViewModel, LoginState>(
  LoginViewModel.new,
);

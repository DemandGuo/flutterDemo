// domain/usecases/login_usecase.dart
import 'package:demo_android_only_app/features/login/domain/entities/user.dart';

import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<User> call(String phone, String code) {
    if (phone.isEmpty) {
      throw Exception('手机号不能为空');
    }
    return repository.login(phone, code);
  }
}

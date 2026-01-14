import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/usecases/login_usecase.dart';
import '../../../core/di/providers.dart';
import 'login_state.dart';

class LoginViewModel extends Notifier<LoginState> {
  late final LoginUseCase _loginUseCase;

  @override
  LoginState build() {
    _loginUseCase = ref.read(loginUseCaseProvider);
    return LoginIdle();
  }

  Future<void> login(String phone, String code) async {
    state = LoginLoading();
    try {
      final user = await _loginUseCase(phone, code);
      state = LoginSuccess('Welcome, ${user.name}!');
    } catch (e) {
      state = LoginIdle();
    }
  }
}
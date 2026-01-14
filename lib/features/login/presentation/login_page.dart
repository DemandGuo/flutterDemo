// presentation/login_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import 'login_state.dart';
import '../../../core/auth/auth_provider.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginViewModelProvider);

    return Scaffold(
      body: Center(
        child: state is LoginLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: () {
                  ref.read(loginViewModelProvider.notifier).login('123', '456');
                  ref.read(authProvider.notifier).logIn();
                },
                child: const Text('登录'),
              ),
      ),
    );
  }
}

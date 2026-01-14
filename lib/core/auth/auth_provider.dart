import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final bool isLoggedIn;
  AuthState({required this.isLoggedIn});
}

class AuthNotifier  extends Notifier<AuthState> {
  @override
  AuthState build() {
    return AuthState(isLoggedIn: false);
  }

  void logIn() {
    state = AuthState(isLoggedIn: true);
  }

  void logOut() {
    state = AuthState(isLoggedIn: false);
  }
}

final authProvider =
    NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
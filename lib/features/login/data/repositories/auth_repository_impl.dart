import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_api.dart';
import '../models/user_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi api;

  AuthRepositoryImpl(this.api);

  @override
  Future<User> login(String username, String password) async {
    final response = await api.login(username, password);
    final userDto = UserDto.fromJson(response);
    return userDto.toEntity();
  }
}
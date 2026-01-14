import '../../domain/entities/user.dart';

class UserDto {
  final String id;
  final String name;

  UserDto({
    required this.id,
    required this.name,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'],
      name: json['name'],
    );
  }

  User toEntity() => User(
        id: id,
        name: name,
      );
}

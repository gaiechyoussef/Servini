import 'package:srp/config/consts.dart';

class SignInResponseEntity {
  final String jwt;
  final UserEntity user;
  final String message;

  SignInResponseEntity({
    required this.jwt,
    required this.user,
    required this.message,
  });

  factory SignInResponseEntity.fromJson(Map<String, dynamic> json) {
    return SignInResponseEntity(
      jwt: json['jwt'] as String,
      user: UserEntity.fromJson(json['user'] as Map<String, dynamic>),
      message: json['message'] as String? ?? emptyString,
    );
  }
}

class UserEntity {
  final String id;
  final String refreshToken;
  final String role;
  final String organizationId;
  final String storeId;

  UserEntity({
    required this.id,
    required this.refreshToken,
    required this.role,
    required this.organizationId,
    required this.storeId,
  });

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as String,
      refreshToken: json['refreshToken'] as String,
      role: json['role'] as String,
      organizationId: json['organizationId'] as String,
      storeId: json['storeId'] as String,
    );
  }
}

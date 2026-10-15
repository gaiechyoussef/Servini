import 'package:srp/config/enums/user_role_enum.dart';

class UserEntity {
  final String? id;
  final String? organizationId;
  final UserRoleEnum? role;
  UserEntity({
    required this.id,
    required this.organizationId,
    required this.role,
  });
}

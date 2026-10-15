import 'package:dartz/dartz.dart';
import 'package:srp/app/features/auth/domain/entites/sign_in_response_entity.dart';
import 'package:srp/config/utils/faillure.dart';

abstract class AuthRepository {
  Future<Either<Failure, SignInResponseEntity>> signIn(
    String mutation,
    Map<String, dynamic> variables,
  );
}

import 'package:dartz/dartz.dart';
import 'package:srp/app/features/auth/domain/entites/sign_in_response_entity.dart';
import 'package:srp/app/features/auth/domain/repository/auth_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class SignInParams {
  final String mutation;
  final Map<String, dynamic> variables;

  SignInParams({
    required this.mutation,
    required this.variables,
  });
}

class SignInUseCase implements UseCase<SignInResponseEntity, SignInParams> {
  final AuthRepository repository;

  SignInUseCase({required this.repository});

  @override
  Future<Either<Failure, SignInResponseEntity>> call(
      SignInParams params) async {
    return await repository.signIn(params.mutation, params.variables);
  }
}

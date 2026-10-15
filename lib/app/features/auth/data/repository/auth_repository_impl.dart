import 'package:dartz/dartz.dart';
import 'package:srp/app/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:srp/app/features/auth/domain/entites/sign_in_response_entity.dart';
import 'package:srp/app/features/auth/domain/repository/auth_repository.dart';
import 'package:srp/config/utils/faillure.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, SignInResponseEntity>> signIn(
    String mutation,
    Map<String, dynamic> variables,
  ) async =>
      await remoteDataSource.signIn(mutation, variables);
}

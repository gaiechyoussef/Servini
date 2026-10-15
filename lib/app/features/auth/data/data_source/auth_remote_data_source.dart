import 'package:dartz/dartz.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/app/features/auth/domain/entites/sign_in_response_entity.dart';
import 'package:srp/config/utils/faillure.dart';

abstract class AuthRemoteDataSource {
  Future<Either<Failure, SignInResponseEntity>> signIn(
      String mutation, Map<String, dynamic> variables);
}

class AuthRemoteDataSourceImplementation implements AuthRemoteDataSource {
  final GraphQLClient _graphQLClient;

  AuthRemoteDataSourceImplementation({required GraphQLClient graphQLClient})
      : _graphQLClient = graphQLClient;

  @override
  Future<Either<Failure, SignInResponseEntity>> signIn(
    String mutation,
    Map<String, dynamic> variables,
  ) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: variables,
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred during login';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      if (result.data != null && result.data!['signIn'] != null) {
        try {
          final signInEntity =
              SignInResponseEntity.fromJson(result.data!['signIn']);
          return Right(signInEntity);
        } catch (e) {
          return Left(ParsingFailure(
              message: 'Failed to parse response: ${e.toString()}'));
        }
      } else {
        return Left(ServerFailure(message: 'Invalid response from server'));
      }
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }
}

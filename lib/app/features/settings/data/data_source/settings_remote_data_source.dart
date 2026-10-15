import 'package:dartz/dartz.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/app/features/settings/domain/entities/store_details_entity.dart';
import 'package:srp/config/utils/faillure.dart';

abstract class SettingsRemoteDataSource {
  Future<Either<Failure, void>> updateStoreBasicInformations(
    String mutation,
    Map<String, dynamic> variables,
  );

  Future<Either<Failure, StoreDetailsEntity>> fetchStoreDetails(
    String query,
    Map<String, dynamic> variables,
  );
}

class SettingsRemoteDataSourceImplementation
    implements SettingsRemoteDataSource {
  final GraphQLClient _graphQLClient;

  SettingsRemoteDataSourceImplementation({
    required GraphQLClient graphQLClient,
  }) : _graphQLClient = graphQLClient;

  @override
  Future<Either<Failure, void>> updateStoreBasicInformations(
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
        String errorMessage =
            'An error occurred while updating store information';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      if (result.data != null) {
        return const Right(null);
      } else {
        return Left(ServerFailure(message: 'Invalid response from server'));
      }
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, StoreDetailsEntity>> fetchStoreDetails(
    String query,
    Map<String, dynamic> variables,
  ) async {
    try {
      final result = await _graphQLClient.query(
        QueryOptions(
          document: gql(query),
          variables: variables,
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while fetching store details';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      if (result.data != null && result.data!['getManyStoreList'] != null) {
        try {
          final storeData = result.data!['getManyStoreList']['data']?[0];

          if (storeData == null) {
            return Left(ServerFailure(message: 'No store data found'));
          }

          final storeDetailsEntity = StoreDetailsEntity.fromJson(storeData);
          return Right(storeDetailsEntity);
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

import 'package:dartz/dartz.dart';
import 'package:srp/app/features/settings/domain/entities/store_details_entity.dart';
import 'package:srp/app/features/settings/domain/repository/settings_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class FetchStoreDetailsParams {
  final String query;
  final Map<String, dynamic> variables;

  FetchStoreDetailsParams({
    required this.query,
    required this.variables,
  });
}

class FetchStoreDetailsUseCase
    implements UseCase<StoreDetailsEntity, FetchStoreDetailsParams> {
  final SettingsRepositiory repository;

  FetchStoreDetailsUseCase({required this.repository});

  @override
  Future<Either<Failure, StoreDetailsEntity>> call(
          FetchStoreDetailsParams params) async =>
      await repository.fetchStoreDetails(
        params.query,
        params.variables,
      );
}

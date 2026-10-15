import 'package:dartz/dartz.dart';
import 'package:srp/app/features/settings/data/data_source/settings_remote_data_source.dart';
import 'package:srp/app/features/settings/domain/entities/store_details_entity.dart';
import 'package:srp/app/features/settings/domain/repository/settings_repository.dart';
import 'package:srp/config/utils/faillure.dart';

class StoreSettingsRepositoryImpl implements SettingsRepositiory {
  final SettingsRemoteDataSource remoteDataSource;

  StoreSettingsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, void>> updateStoreBasicInformations(
          String mutation, Map<String, dynamic> variables) async =>
      await remoteDataSource.updateStoreBasicInformations(mutation, variables);

  @override
  Future<Either<Failure, StoreDetailsEntity>> fetchStoreDetails(
          String query, Map<String, dynamic> variables) async =>
      await remoteDataSource.fetchStoreDetails(query, variables);
}

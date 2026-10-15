import 'package:dartz/dartz.dart';
import 'package:srp/app/features/settings/domain/entities/store_details_entity.dart';
import 'package:srp/config/utils/faillure.dart';

abstract class SettingsRepositiory {
  Future<Either<Failure, void>> updateStoreBasicInformations(
    String mutation,
    Map<String, dynamic> variables,
  );

  Future<Either<Failure, StoreDetailsEntity>> fetchStoreDetails(
    String query,
    Map<String, dynamic> variables,
  );
}

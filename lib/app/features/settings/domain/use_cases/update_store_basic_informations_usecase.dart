import 'package:dartz/dartz.dart';
import 'package:srp/app/features/settings/domain/repository/settings_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class UpdateStoreBasicInformationsParams {
  final String mutation;
  final Map<String, dynamic> variables;

  UpdateStoreBasicInformationsParams({
    required this.mutation,
    required this.variables,
  });
}

class UpdateStoreBasicInformationsUsecase
    implements UseCase<void, UpdateStoreBasicInformationsParams> {
  final SettingsRepositiory repository;

  UpdateStoreBasicInformationsUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(
          UpdateStoreBasicInformationsParams params) async =>
      await repository.updateStoreBasicInformations(
        params.mutation,
        params.variables,
      );
}

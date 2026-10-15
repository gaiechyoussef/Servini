import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class UpdateExtraOrChoiceParams {
  final String mutation;
  final String id;
  final Map<String, dynamic> input;

  UpdateExtraOrChoiceParams({
    required this.mutation,
    required this.id,
    required this.input,
  });
}

class UpdateExtraOrChoiceUsecase
    implements UseCase<void, UpdateExtraOrChoiceParams> {
  final CatalogRepository repository;

  UpdateExtraOrChoiceUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(UpdateExtraOrChoiceParams params) async =>
      await repository.updateExtraOrChoice(
        params.mutation,
        params.id,
        params.input,
      );
}


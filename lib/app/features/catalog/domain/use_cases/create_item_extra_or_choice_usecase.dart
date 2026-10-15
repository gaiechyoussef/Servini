import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class CreateItemExtraOrChoiceParams {
  final String mutation;
  final Map<String, dynamic> input;
  final String type;

  CreateItemExtraOrChoiceParams({
    required this.mutation,
    required this.input,
    required this.type,
  });
}

class CreateItemExtraOrChoiceUsecase
    implements UseCase<String, CreateItemExtraOrChoiceParams> {
  final CatalogRepository repository;

  CreateItemExtraOrChoiceUsecase({required this.repository});

  @override
  Future<Either<Failure, String>> call(
          CreateItemExtraOrChoiceParams params) async =>
      await repository.createItemExtraOrChoice(
        params.mutation,
        params.input,
        params.type,
      );
}


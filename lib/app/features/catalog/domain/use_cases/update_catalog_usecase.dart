import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class UpdateCatalogParams {
  final String mutation;
  final String menuId;
  final Map<String, dynamic> input;

  UpdateCatalogParams({
    required this.mutation,
    required this.menuId,
    required this.input,
  });
}

class UpdateCatalogUseCase implements UseCase<void, UpdateCatalogParams> {
  final CatalogRepository repository;

  UpdateCatalogUseCase({required this.repository});

  @override
  Future<Either<Failure, void>> call(UpdateCatalogParams params) async =>
      await repository.updateCatalog(
        params.mutation,
        params.menuId,
        params.input,
      );
}

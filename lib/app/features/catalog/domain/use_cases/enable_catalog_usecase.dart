import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class EnableCatalogParams {
  final String mutation;
  final String menuId;

  EnableCatalogParams({
    required this.mutation,
    required this.menuId,
  });
}

class EnableCatalogUsecase implements UseCase<void, EnableCatalogParams> {
  final CatalogRepository repository;

  EnableCatalogUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(EnableCatalogParams params) async =>
      await repository.enableCatalog(
        params.mutation,
        params.menuId,
      );
}

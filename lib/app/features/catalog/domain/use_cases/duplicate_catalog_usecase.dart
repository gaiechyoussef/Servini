import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class DuplicateCatalogParams {
  final String mutation;
  final String menuId;

  DuplicateCatalogParams({
    required this.mutation,
    required this.menuId,
  });
}

class DuplicateCatalogUsecase
    implements UseCase<CatalogEntity, DuplicateCatalogParams> {
  final CatalogRepository repository;

  DuplicateCatalogUsecase({required this.repository});

  @override
  Future<Either<Failure, CatalogEntity>> call(
          DuplicateCatalogParams params) async =>
      await repository.duplicateCatalog(
        params.mutation,
        params.menuId,
      );
}

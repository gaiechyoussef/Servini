import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class GetCatalogCategoriesParams {
  final String mutation;
  final String menuId;

  GetCatalogCategoriesParams({
    required this.mutation,
    required this.menuId,
  });
}

class GetCatalogCategoriesUseCase
    implements UseCase<List<CategoryEntity>, GetCatalogCategoriesParams> {
  final CatalogRepository repository;

  GetCatalogCategoriesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<CategoryEntity>>> call(
          GetCatalogCategoriesParams params) async =>
      await repository.getCatalogCategories(
        params.mutation,
        params.menuId,
      );
}

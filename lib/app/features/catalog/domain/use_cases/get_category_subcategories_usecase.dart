import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class GetCategorySubcategoriesParams {
  final String query;
  final String categoryId;

  GetCategorySubcategoriesParams({
    required this.query,
    required this.categoryId,
  });
}

class GetCategorySubcategoriesUseCase
    implements UseCase<List<CategoryEntity>, GetCategorySubcategoriesParams> {
  final CatalogRepository repository;

  GetCategorySubcategoriesUseCase({required this.repository});

  @override
  Future<Either<Failure, List<CategoryEntity>>> call(
          GetCategorySubcategoriesParams params) async =>
      await repository.getCategorySubcategories(
        params.query,
        params.categoryId,
      );
}

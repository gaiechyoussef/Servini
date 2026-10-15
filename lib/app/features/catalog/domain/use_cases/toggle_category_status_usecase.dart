import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class ToggleCategoryStatusParams {
  final String mutation;
  final String categoryId;
  final String menuId;

  ToggleCategoryStatusParams({
    required this.mutation,
    required this.categoryId,
    required this.menuId,
  });
}

class ToggleCategoryStatusUsecase
    implements UseCase<void, ToggleCategoryStatusParams> {
  final CatalogRepository repository;

  ToggleCategoryStatusUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(ToggleCategoryStatusParams params) async =>
      await repository.toggleCategoryStatus(
        params.mutation,
        params.categoryId,
        params.menuId,
      );
}


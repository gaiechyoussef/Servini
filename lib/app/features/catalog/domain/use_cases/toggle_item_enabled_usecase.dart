import 'package:dartz/dartz.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/config/utils/faillure.dart';
import 'package:srp/config/utils/use_case.dart';

class ToggleItemEnabledParams {
  final String mutation;
  final String categoryId;
  final String itemId;
  final String? parentId;

  ToggleItemEnabledParams({
    required this.mutation,
    required this.categoryId,
    required this.itemId,
    this.parentId,
  });
}

class ToggleItemEnabledUsecase
    implements UseCase<void, ToggleItemEnabledParams> {
  final CatalogRepository repository;

  ToggleItemEnabledUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(ToggleItemEnabledParams params) async =>
      await repository.toggleItemEnabled(
        params.mutation,
        params.categoryId,
        params.itemId,
        params.parentId,
      );
}


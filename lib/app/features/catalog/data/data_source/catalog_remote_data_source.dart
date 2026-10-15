import 'package:dartz/dartz.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/config/utils/faillure.dart';

abstract class CatalogRemoteDataSource {
  Future<Either<Failure, List<CategoryEntity>>> getCatalogCategories(
    String query,
    String menuId,
  );

  Future<Either<Failure, List<CategoryEntity>>> getCategorySubcategories(
    String query,
    String categoryId,
  );

  Future<Either<Failure, List<CatalogEntity>>> getAllCatalogs(String mutation);
  Future<Either<Failure, void>> updateCatalog(
    String mutation,
    String menuId,
    Map<String, dynamic> input,
  );
  Future<Either<Failure, void>> enableCatalog(
    String mutation,
    String menuId,
  );
  Future<Either<Failure, CatalogEntity>> duplicateCatalog(
    String mutation,
    String menuId,
  );
  Future<Either<Failure, List<CategoryItemEntity>>> getManyMenuItemsList(
    String query,
  );
  Future<Either<Failure, List<CategoryItemEntity>>> getItemsByMenu(
    String query,
    String menuId,
  );
  Future<Either<Failure, void>> toggleCategoryStatus(
    String mutation,
    String categoryId,
    String menuId,
  );
  Future<Either<Failure, String>> createItemExtraOrChoice(
    String mutation,
    Map<String, dynamic> input,
    String type,
  );
  Future<Either<Failure, void>> toggleItemEnabled(
    String mutation,
    String categoryId,
    String itemId,
    String? parentId,
  );
  Future<Either<Failure, List<ExtraEntity>>> getExtraOrChoiceByMenu(
    String query,
    String menuId,
    String type,
  );
  Future<Either<Failure, void>> updateExtraOrChoice(
    String mutation,
    String id,
    Map<String, dynamic> input,
  );
}

class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  final GraphQLClient _graphQLClient;

  CatalogRemoteDataSourceImpl({required GraphQLClient graphQLClient})
      : _graphQLClient = graphQLClient;
  @override
  Future<Either<Failure, List<CategoryEntity>>> getCatalogCategories(
    String query,
    String menuId,
  ) async {
    try {
      final result = await _graphQLClient.query(
        QueryOptions(
          document: gql(query),
          fetchPolicy: FetchPolicy.networkOnly,
          variables: {'menuId': menuId}, // Add variables here
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while fetching categories';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      if (result.data != null && result.data!['getManyCategoryList'] != null) {
        try {
          final categoryListData = result.data!['getManyCategoryList']['data'];

          if (categoryListData == null) {
            return Left(
              ServerFailure(message: 'No data found in response'),
            );
          }

          final categories = (categoryListData as List<dynamic>)
              .map((e) => CategoryEntity.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(categories);
        } catch (e) {
          return Left(
            ParsingFailure(
              message: 'Failed to parse response: ${e.toString()}',
            ),
          );
        }
      } else {
        return Left(
          ServerFailure(message: 'Invalid response from server'),
        );
      }
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, List<CategoryEntity>>> getCategorySubcategories(
    String query,
    String categoryId,
  ) async {
    try {
      final result = await _graphQLClient.query(
        QueryOptions(
          document: gql(query),
          fetchPolicy: FetchPolicy.networkOnly,
          variables: {'categoryId': categoryId},
        ),
      );

      if (result.hasException) {
        String errorMessage =
            'An error occurred while fetching subcategories for $categoryId';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      final subcategoriesData = result.data?['getSubcategoriesByCategory'];

      if (subcategoriesData == null) {
        return Left(
          ServerFailure(message: 'Invalid response from server'),
        );
      }

      try {
        final subcategories = (subcategoriesData as List<dynamic>)
            .map(
              (e) => CategoryEntity.fromJson(e as Map<String, dynamic>),
            )
            .toList();

        return Right(subcategories);
      } catch (e) {
        return Left(
          ParsingFailure(
            message: 'Failed to parse response: ${e.toString()}',
          ),
        );
      }
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, List<CatalogEntity>>> getAllCatalogs(
      String query) async {
    try {
      final result = await _graphQLClient.query(
        QueryOptions(
          document: gql(query),
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while fetching catalogs';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      if (result.data != null && result.data!['getManyMenuList'] != null) {
        try {
          // Access the nested 'data' array inside 'getManyMenuList'
          final menuListData = result.data!['getManyMenuList']['data'];

          if (menuListData == null) {
            return Left(
              ServerFailure(message: 'No data found in response'),
            );
          }

          final catalogs = (menuListData as List<dynamic>)
              .map((e) => CatalogEntity.fromJson(e as Map<String, dynamic>))
              .toList();

          return Right(catalogs);
        } catch (e) {
          return Left(
            ParsingFailure(
              message: 'Failed to parse response: ${e.toString()}',
            ),
          );
        }
      } else {
        return Left(
          ServerFailure(message: 'Invalid response from server'),
        );
      }
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> updateCatalog(
      String mutation, String menuId, Map<String, dynamic> input) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: {
            'updateMenuId': menuId,
            'input': input,
          },
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while updating catalog';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      // Mutation successful
      return const Right(null);
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> enableCatalog(
      String mutation, String menuId) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: {
            'menuId': menuId,
          },
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while updating catalog';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      return const Right(null);
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, CatalogEntity>> duplicateCatalog(
      String mutation, String menuId) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: {
            'menuId': menuId,
          },
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while duplicating catalog';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      final duplicateData = result.data?['duplicateMenu'];

      if (duplicateData == null) {
        return Left(
          ServerFailure(message: 'Invalid response from server'),
        );
      }

      try {
        final catalog = CatalogEntity.fromJson(
          duplicateData as Map<String, dynamic>,
        );

        return Right(catalog);
      } catch (e) {
        return Left(
          ParsingFailure(
            message: 'Failed to parse response: ${e.toString()}',
          ),
        );
      }
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, List<CategoryItemEntity>>> getManyMenuItemsList(
      String query) async {
    try {
      final result = await _graphQLClient.query(
        QueryOptions(
          document: gql(query),
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while fetching items';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      final itemsData = result.data?['getManyMenuItemsList'];

      if (itemsData == null) {
        return Left(
          ServerFailure(message: 'Invalid response from server'),
        );
      }

      try {
        final dataList = itemsData['data'] as List<dynamic>?;
        if (dataList == null) {
          return const Right([]);
        }

        final items = dataList
            .map((e) => CategoryItemEntity.fromJson(e as Map<String, dynamic>))
            .toList();

        return Right(items);
      } catch (e) {
        return Left(
          ParsingFailure(
            message: 'Failed to parse response: ${e.toString()}',
          ),
        );
      }
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, List<CategoryItemEntity>>> getItemsByMenu(
      String query, String menuId) async {
    try {
      final result = await _graphQLClient.query(
        QueryOptions(
          document: gql(query),
          variables: {'menuId': menuId},
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while fetching items';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      final itemsData = result.data?['getItemsByMenu'];

      if (itemsData == null) {
        return Left(
          ServerFailure(message: 'Invalid response from server'),
        );
      }

      try {
        final dataList = itemsData['data'] as List<dynamic>?;
        if (dataList == null) {
          return const Right([]);
        }

        final items = dataList
            .map((e) => CategoryItemEntity.fromJson(e as Map<String, dynamic>))
            .toList();

        return Right(items);
      } catch (e) {
        return Left(ServerFailure(message: 'Error parsing items: $e'));
      }
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> toggleCategoryStatus(
    String mutation,
    String categoryId,
    String menuId,
  ) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: {
            'categoryId': categoryId,
            'menuId': menuId,
          },
        ),
      );

      if (result.hasException) {
        String errorMessage =
            'An error occurred while toggling category status';
        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }
        return Left(ServerFailure(message: errorMessage));
      }

      return const Right(null);
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  @override
  Future<Either<Failure, void>> toggleItemEnabled(
    String mutation,
    String categoryId,
    String itemId,
    String? parentId,
  ) async {
    try {
      final variables = <String, dynamic>{
        'categoryId': categoryId,
        'toggleItemEnabledId': itemId,
      };
      if (parentId != null && parentId.isNotEmpty) {
        variables['parentId'] = parentId;
      }

      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: variables,
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while toggling item status';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, String>> createItemExtraOrChoice(
    String mutation,
    Map<String, dynamic> input,
    String type,
  ) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: {
            'input': input,
            'type': type,
          },
        ),
      );

      if (result.hasException) {
        String errorMessage =
            'An error occurred while creating item extra or choice';
        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }
        return Left(ServerFailure(message: errorMessage));
      }

      if (result.data != null &&
          result.data!['createItemExtraOrChoice'] != null) {
        final id = result.data!['createItemExtraOrChoice']['id'] as String?;
        if (id != null) {
          return Right(id);
        } else {
          return Left(ServerFailure(message: 'No id returned from server'));
        }
      } else {
        return Left(ServerFailure(message: 'Invalid response from server'));
      }
    } catch (e) {
      return Left(
        ServerFailure(message: 'Unexpected error: ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failure, List<ExtraEntity>>> getExtraOrChoiceByMenu(
      String query, String menuId, String type) async {
    try {
      final result = await _graphQLClient.query(
        QueryOptions(
          document: gql(query),
          variables: {
            'menuId': menuId,
            'type': type,
          },
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while fetching extras/choices';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      final extrasData = result.data?['getExtraOrChoiceByMenu'];

      if (extrasData == null) {
        return Left(
          ServerFailure(message: 'Invalid response from server'),
        );
      }

      try {
        final dataList = extrasData['data'] as List<dynamic>?;
        if (dataList == null) {
          return const Right([]);
        }

        final extras = dataList
            .map((e) => ExtraEntity.fromJson(e as Map<String, dynamic>))
            .toList();

        return Right(extras);
      } catch (e) {
        return Left(ServerFailure(message: 'Error parsing extras: $e'));
      }
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> updateExtraOrChoice(
      String mutation, String id, Map<String, dynamic> input) async {
    try {
      final result = await _graphQLClient.mutate(
        MutationOptions(
          document: gql(mutation),
          variables: {
            'updateExtraOrChoiceId': id,
            'input': input,
          },
        ),
      );

      if (result.hasException) {
        String errorMessage = 'An error occurred while updating extra/choice';

        if (result.exception?.graphqlErrors.isNotEmpty == true) {
          errorMessage = result.exception!.graphqlErrors.first.message;
        } else if (result.exception?.linkException != null) {
          errorMessage = 'Network error: ${result.exception!.linkException}';
        }

        return Left(ServerFailure(message: errorMessage));
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: $e'));
    }
  }
}

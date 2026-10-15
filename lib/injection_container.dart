import 'package:get_it/get_it.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/app/features/catalog/data/data_source/catalog_remote_data_source.dart';
import 'package:srp/app/features/catalog/data/repository/catalog_repository_impl.dart';
import 'package:srp/app/features/catalog/domain/repository/catalog_repository.dart';
import 'package:srp/app/features/catalog/domain/use_cases/create_item_extra_or_choice_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/duplicate_catalog_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/enable_catalog_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_all_catalogs_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_catalog_categories_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_category_subcategories_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_items_by_category_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_extra_or_choice_by_menu_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_items_by_menu_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/update_extra_or_choice_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/toggle_category_status_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/toggle_item_enabled_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/update_catalog_usecase.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/core/network/app_interceptor.dart';
import 'package:srp/app/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:srp/app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:srp/app/features/auth/domain/repository/auth_repository.dart';
import 'package:srp/app/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:srp/app/features/auth/presentation/bloc/login/login_bloc.dart';
import 'package:srp/app/features/auth/presentation/bloc/signup/signup_bloc.dart';
import 'package:srp/app/features/settings/data/data_source/settings_remote_data_source.dart';
import 'package:srp/app/features/settings/data/repository/settings_repository_impl.dart';
import 'package:srp/app/features/settings/domain/repository/settings_repository.dart';
import 'package:srp/app/features/settings/domain/use_cases/fetch_store_details_usecase.dart';
import 'package:srp/app/features/settings/domain/use_cases/update_store_basic_informations_usecase.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/pos_management/pos_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/social_media/store_social_media_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/store_management/store_management_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_bloc.dart';
import 'package:srp/app/features/splash/bloc/splash_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/features/reports/data/repository/reports_repository_impl.dart';
import 'package:srp/app/features/reports/domain/repository/reports_repository.dart';
import 'package:srp/app/features/reports/domain/use_cases/get_sales_reports_usecase.dart';
import 'package:srp/app/features/reports/presentation/bloc/reports_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  /// ---------------------------------------------------------------------------
  /// 🧩 CORE - NETWORK
  /// ---------------------------------------------------------------------------

  /// GraphQL Endpoint
  sl.registerLazySingleton<String>(
    () => 'https://api.srvni.com/graphql',
    instanceName: 'graphqlEndpoint',
  );

  /// GraphQL Client (with Interceptors)
  sl.registerLazySingleton<GraphQLClient>(
    () => GraphQLClientFactory.createClient(
      onRequest: (request) {
        /// Optional: Add custom request logging
      },
      onResponse: (response) {
        /// Optional: Add custom response handling
      },
      onError: (error) {
        /// Optional: Add custom error logging
      },
    ),
  );

  /// ---------------------------------------------------------------------------
  /// 🔐 FEATURE: AUTH
  /// ---------------------------------------------------------------------------

  /// Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImplementation(graphQLClient: sl()),
  );

  /// Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );

  /// Use Cases
  sl.registerLazySingleton<SignInUseCase>(
    () => SignInUseCase(repository: sl()),
  );

  /// BLoCs
  sl.registerFactory(() => LoginBloc(signInUseCase: sl()));
  sl.registerFactory(() => SignupBloc(
        graphqlEndpoint: sl(instanceName: 'graphqlEndpoint'),
      ));

  /// ---------------------------------------------------------------------------
  /// 🏠 FEATURE: MAIN APP
  /// ---------------------------------------------------------------------------

  sl.registerFactory(() => MainAppBloc());

  /// ---------------------------------------------------------------------------
  /// ⚙️ FEATURE: STORE SETTINGS
  /// ---------------------------------------------------------------------------

  /// Data Sources
  sl.registerLazySingleton<SettingsRemoteDataSource>(
    () => SettingsRemoteDataSourceImplementation(graphQLClient: sl()),
  );

  /// Repositories
  sl.registerLazySingleton<SettingsRepositiory>(
    () => StoreSettingsRepositoryImpl(sl()),
  );

  /// Use Cases
  sl.registerLazySingleton<FetchStoreDetailsUseCase>(
    () => FetchStoreDetailsUseCase(repository: sl()),
  );

  sl.registerLazySingleton<UpdateStoreBasicInformationsUsecase>(
    () => UpdateStoreBasicInformationsUsecase(repository: sl()),
  );

  /// ---------------------------------------------------------------------------
  /// ⚙️ FEATURE: CATALOG
  /// ---------------------------------------------------------------------------

  /// Data Sources
  sl.registerLazySingleton<CatalogRemoteDataSource>(
    () => CatalogRemoteDataSourceImpl(graphQLClient: sl()),
  );

  /// Repositories
  sl.registerLazySingleton<CatalogRepository>(
    () => CatalogRepositoryImpl(remoteDataSource: sl()),
  );

  /// Use Cases
  sl.registerLazySingleton<GetAllCatalogsUseCase>(
    () => GetAllCatalogsUseCase(repository: sl()),
  );
  sl.registerLazySingleton<GetCatalogCategoriesUseCase>(
    () => GetCatalogCategoriesUseCase(repository: sl()),
  );
  sl.registerLazySingleton<GetCategorySubcategoriesUseCase>(
    () => GetCategorySubcategoriesUseCase(repository: sl()),
  );
  sl.registerLazySingleton<GetManyMenuItemsListUsecase>(
    () => GetManyMenuItemsListUsecase(repository: sl()),
  );
  sl.registerLazySingleton<GetItemsByMenuUsecase>(
    () => GetItemsByMenuUsecase(repository: sl()),
  );
  sl.registerLazySingleton<UpdateCatalogUseCase>(
    () => UpdateCatalogUseCase(repository: sl()),
  );
  sl.registerLazySingleton<EnableCatalogUsecase>(
    () => EnableCatalogUsecase(repository: sl()),
  );
  sl.registerLazySingleton<DuplicateCatalogUsecase>(
    () => DuplicateCatalogUsecase(repository: sl()),
  );
  sl.registerLazySingleton<ToggleCategoryStatusUsecase>(
    () => ToggleCategoryStatusUsecase(repository: sl()),
  );
  sl.registerLazySingleton<CreateItemExtraOrChoiceUsecase>(
    () => CreateItemExtraOrChoiceUsecase(repository: sl()),
  );
  sl.registerLazySingleton<ToggleItemEnabledUsecase>(
    () => ToggleItemEnabledUsecase(repository: sl()),
  );
  sl.registerLazySingleton<GetExtraOrChoiceByMenuUsecase>(
    () => GetExtraOrChoiceByMenuUsecase(repository: sl()),
  );
  sl.registerLazySingleton<UpdateExtraOrChoiceUsecase>(
    () => UpdateExtraOrChoiceUsecase(repository: sl()),
  );

  /// BLoCs
  sl.registerFactory(
    () => GeneralConfigBloc(
      graphqlEndpoint: sl(instanceName: 'graphqlEndpoint'),
    ),
  );

  sl.registerFactory(
    () => ZoneManagementBloc(
      graphqlEndpoint: sl(instanceName: 'graphqlEndpoint'),
    ),
  );

  sl.registerFactory(
    () => PosManagementBloc(
      graphqlEndpoint: sl(instanceName: 'graphqlEndpoint'),
    ),
  );

  sl.registerFactory(
    () => StoreManagementBloc(
      updateStoreBasicInformationsUsecase: sl(),
      fetchStoreDetailsUseCase: sl(),
    ),
  );

  sl.registerFactory(
    () => SocialMediaLinksBloc(
      graphqlEndpoint: sl(instanceName: 'graphqlEndpoint'),
    ),
  );
  sl.registerFactory(
    () => CatalogBloc(
      getAllCatalogsUseCase: sl(),
      getCatalogCategoriesUseCase: sl(),
      getCategorySubcategoriesUseCase: sl(),
      getManyMenuItemsListUsecase: sl(),
      getItemsByMenuUsecase: sl(),
      updateCatalogUseCase: sl(),
      enableCatalogUsecase: sl(),
      duplicateCatalogUsecase: sl(),
      toggleCategoryStatusUsecase: sl(),
      createItemExtraOrChoiceUsecase: sl(),
      toggleItemEnabledUsecase: sl(),
      getExtraOrChoiceByMenuUsecase: sl(),
      updateExtraOrChoiceUsecase: sl(),
    ),
  );

  /// ---------------------------------------------------------------------------
  /// 🚀 FEATURE: SPLASH
  /// ---------------------------------------------------------------------------

  sl.registerFactory(
    () => SplashBloc(
      graphqlEndpoint: sl(instanceName: 'graphqlEndpoint'),
    ),
  );

  /// ---------------------------------------------------------------------------
  /// 📊 FEATURE: REPORTS
  /// ---------------------------------------------------------------------------

  /// Repositories
  sl.registerLazySingleton<ReportsRepository>(
    () => ReportsRepositoryImpl(),
  );

  /// Use Cases
  sl.registerLazySingleton<GetSalesReportsUseCase>(
    () => GetSalesReportsUseCase(sl()),
  );

  /// BLoCs
  sl.registerFactory(
    () => ReportsBloc(
      getSalesReportsUseCase: sl(),
    ),
  );
}

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/category_item_entity.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/config/enums/catalog_entry_enum.dart';
import 'package:srp/app/features/catalog/domain/use_cases/create_item_extra_or_choice_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/duplicate_catalog_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/enable_catalog_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_all_catalogs_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_catalog_categories_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_category_subcategories_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_items_by_category_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_items_by_menu_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/get_extra_or_choice_by_menu_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/toggle_category_status_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/toggle_item_enabled_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/update_catalog_usecase.dart';
import 'package:srp/app/features/catalog/domain/use_cases/update_extra_or_choice_usecase.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/enums/snack_bar_type.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/config/utils/snack_bar_utils.dart';
import 'package:srp/core/network/mutations/mutations.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  final GetAllCatalogsUseCase getAllCatalogsUseCase;
  final GetCatalogCategoriesUseCase getCatalogCategoriesUseCase;
  final GetCategorySubcategoriesUseCase getCategorySubcategoriesUseCase;
  final GetManyMenuItemsListUsecase getManyMenuItemsListUsecase;
  final GetItemsByMenuUsecase getItemsByMenuUsecase;
  final UpdateCatalogUseCase updateCatalogUseCase;
  final EnableCatalogUsecase enableCatalogUsecase;
  final DuplicateCatalogUsecase duplicateCatalogUsecase;
  final ToggleCategoryStatusUsecase toggleCategoryStatusUsecase;
  final CreateItemExtraOrChoiceUsecase createItemExtraOrChoiceUsecase;
  final ToggleItemEnabledUsecase toggleItemEnabledUsecase;
  final GetExtraOrChoiceByMenuUsecase getExtraOrChoiceByMenuUsecase;
  final UpdateExtraOrChoiceUsecase updateExtraOrChoiceUsecase;

  final TextEditingController catalogNameTextEditingController =
      TextEditingController();
  final FocusNode catalogNameFocusNode = FocusNode();
  final TextEditingController itemNameTextEditingController =
      TextEditingController(text: 'Pizza');
  final FocusNode itemNameFocusNode = FocusNode();
  final TextEditingController itemDescriptionTextEditingController =
      TextEditingController(
    text:
        'Une pizza généreusement garnie de thon, doignons frais et de mozzarella fondante, sur une base de sauce tomate maison parfumée aux herbes méditerranéennes.',
  );
  final TextEditingController extraNameTextEditingController =
      TextEditingController();
  final TextEditingController extraDesctiptionTextEditingController =
      TextEditingController();
  final TextEditingController extraPriceTextEditingController =
      TextEditingController();
  final FocusNode extraNameFocusNode = FocusNode();
  final FocusNode extraDescriptionFocusNode = FocusNode();
  final FocusNode extraPriceFocusNode = FocusNode();
  final FocusNode itemDescriptionFocusNode = FocusNode();
  final TextEditingController itemPriceTextEditingController =
      TextEditingController(text: '5.00');
  final FocusNode itemPriceFocusNode = FocusNode();
  List<ExtraEntity> extras = [];
  List<ExtraEntity> choices = [];
  List<CategoryItem> categoryItems = [];
  List<CategoryItemEntity> categoryItemsEntities = [];
  List<CatalogEntity> catalogs = [];
  List<CategoryEntity> categories = [];
  List<CategoryEntity> subcategories = [];
  String? activeCategoryId;
  String? selectedTax;
  bool extraAvailable = true;
  String? menuCategoryId; // Store categoryId for the current menu

  CatalogBloc({
    required this.getAllCatalogsUseCase,
    required this.getCatalogCategoriesUseCase,
    required this.getCategorySubcategoriesUseCase,
    required this.getManyMenuItemsListUsecase,
    required this.getItemsByMenuUsecase,
    required this.updateCatalogUseCase,
    required this.enableCatalogUsecase,
    required this.duplicateCatalogUsecase,
    required this.toggleCategoryStatusUsecase,
    required this.createItemExtraOrChoiceUsecase,
    required this.toggleItemEnabledUsecase,
    required this.getExtraOrChoiceByMenuUsecase,
    required this.updateExtraOrChoiceUsecase,
  }) : super(CatalogInitial()) {
    logger.i('CatalogBloc initialized');

    on<UpdateCatalogStatusEvent>(_onUpdateCatalogStatus);
    on<EnableCatalogEvent>(_onEnableCatalog);
    on<DuplicateCatalogEvent>(_onDuplicateCatalog);
    on<UpdateCatalogNameEvent>(_onUpdateCatalogName);
    on<LoadCatalogsEvent>(_onLoadCatalogs);
    on<LoadCatalogCategoriesEvent>(_onLoadCatalogCategories);
    on<LoadCategorySubcategoriesEvent>(_onLoadCategorySubcategories);
    on<LoadCategoryItemsEvent>(_onLoadCategoryItems);
    on<LoadItemsByMenuEvent>(_onLoadItemsByMenu);
    on<LoadExtrasByMenuEvent>(_onLoadExtrasByMenu);
    on<UpdateCategoryStatusEvent>(_onUpdateCategoryStatus);
    on<ChangeSelectedTaxEvent>(_onChangeSelectedTax);
    on<CreateItemExtraOrChoiceEvent>(_onCreateItemExtraOrChoice);
    on<UpdateExtraOrChoiceEvent>(_onUpdateExtraOrChoice);
    on<ToggleItemEnabledEvent>(_onToggleItemEnabled);
  }

  void changeSelectedTaxvalue(String val) {
    selectedTax = val;
  }

  void _onChangeSelectedTax(
    ChangeSelectedTaxEvent event,
    Emitter<CatalogState> emit,
  ) {
    changeSelectedTaxvalue(event.taxValue);
    emit(TaxSelectedState(selectedTax: event.taxValue));
  }

  void _onCreateItemExtraOrChoice(
    CreateItemExtraOrChoiceEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Creating item extra or choice');
    emit(CatalogUpdating());

    try {
      final params = CreateItemExtraOrChoiceParams(
        mutation: createItemExtraOrChoiceMutation,
        input: event.input,
        type: event.type,
      );

      final result = await createItemExtraOrChoiceUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Creating item extra or choice failed',
              error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (id) async {
          logger.i('Item extra or choice created successfully with id: $id');
          showSnackBar(
            message: 'Item extra or choice created successfully',
            type: SnackBarType.success,
          );
          if (!emit.isDone) {
            emit(ItemExtraOrChoiceCreatedState(id: id));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during create item extra or choice',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onUpdateExtraOrChoice(
    UpdateExtraOrChoiceEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Updating extra or choice: ${event.id}');
    emit(CatalogUpdating());

    try {
      final params = UpdateExtraOrChoiceParams(
        mutation: updateExtraOrChoiceMutation,
        id: event.id,
        input: event.input,
      );

      final result = await updateExtraOrChoiceUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Updating extra or choice failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (_) async {
          logger.i('Extra or choice updated successfully: ${event.id}');
          showSnackBar(
            message: 'Extra or choice updated successfully',
            type: SnackBarType.success,
          );
          if (!emit.isDone) {
            emit(ExtraOrChoiceUpdatedState(id: event.id));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during update extra or choice',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onUpdateCategoryStatus(
    UpdateCategoryStatusEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.d('Updating category status for: ${event.categoryName}');
    emit(CatalogUpdating());

    try {
      final params = ToggleCategoryStatusParams(
        mutation: toggleEnabledCategoryMutation,
        categoryId: event.categoryId,
        menuId: event.menuId,
      );

      final result = await toggleCategoryStatusUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Toggling category status failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (_) async {
          logger
              .i('Category status toggled successfully: ${event.categoryName}');

          // Update local state
          final index = categories.indexWhere(
            (category) => category.id == event.categoryId,
          );

          if (index != -1) {
            categories[index] = categories[index].copyWith(
              enabled: event.isActive,
            );
            logger.i('Updated category: ${event.categoryName}');
            if (!emit.isDone) {
              emit(CatalogCategoriesLoaded(categories: List.from(categories)));
            }
          }

          showSnackBar(
            message:
                'Category ${event.isActive ? 'enabled' : 'disabled'} successfully',
            type: SnackBarType.success,
          );
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during category status toggle',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onLoadCatalogs(
    LoadCatalogsEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Loading catalogs started');
    emit(CatalogLoading());

    try {
      final params = GetAllCatalogParams(
        query: getAllCatalogsQuery,
      );
      final result = await getAllCatalogsUseCase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Loading catalogs failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (catalogsList) async {
          logger
              .i('Catalogs loaded successfully: ${catalogsList.length} items');

          catalogs = catalogsList;

          showSnackBar(
            message: 'Catalogs loaded successfully',
            type: SnackBarType.success,
          );

          if (!emit.isDone) {
            emit(CatalogUpdated(catalogs: List.from(catalogs)));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during catalog loading',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onLoadCatalogCategories(
    LoadCatalogCategoriesEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Loading catalog categories started for menuId: ${event.menuId}');
    emit(CatalogCategoriesLoading());

    try {
      final params = GetCatalogCategoriesParams(
        mutation:
            getManyCategoryListQuery(event.menuId), // Updated function name
        menuId: event.menuId,
      );
      final result = await getCatalogCategoriesUseCase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Loading catalog categories failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (categoriesList) async {
          logger.i(
              'Catalog categories loaded successfully: ${categoriesList.length} items');

          categories = categoriesList;
          
          // Store the first available categoryId for use when toggling items
          if (categoriesList.isNotEmpty && categoriesList.first.id != null) {
            menuCategoryId = categoriesList.first.id;
            logger.i('Stored menuCategoryId: $menuCategoryId');
          }

          showSnackBar(
            message: 'Categories loaded successfully',
            type: SnackBarType.success,
          );

          if (!emit.isDone) {
            emit(CatalogCategoriesLoaded(categories: List.from(categories)));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during catalog categories loading',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onLoadCategorySubcategories(
    LoadCategorySubcategoriesEvent event,
    Emitter<CatalogState> emit,
  ) async {
    final categoryId = event.categoryId;
    if (categoryId.isEmpty) {
      logger.w('Attempted to load subcategories with empty categoryId');
      showSnackBar(
        message: 'Category identifier is missing',
        type: SnackBarType.error,
      );
      return;
    }

    logger.i('Loading subcategories for categoryId: $categoryId');
    activeCategoryId = categoryId;
    subcategories = [];
    emit(CatalogSubcategoriesLoading(categoryId: categoryId));

    try {
      final params = GetCategorySubcategoriesParams(
        query: getSubcategoriesByCategoryQuery(categoryId),
        categoryId: categoryId,
      );
      final result = await getCategorySubcategoriesUseCase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Loading catalog subcategories failed',
              error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(
              CatalogSubcategoriesFailure(
                categoryId: categoryId,
                message: failure.message,
              ),
            );
          }
        },
        (subcategoriesList) async {
          logger.i(
              'Catalog subcategories loaded successfully: ${subcategoriesList.length} items');

          subcategories = subcategoriesList;

          if (!emit.isDone) {
            emit(
              CatalogSubcategoriesLoaded(
                categoryId: categoryId,
                subcategories: List.from(subcategories),
              ),
            );
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during catalog subcategories loading',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(
          CatalogSubcategoriesFailure(
            categoryId: categoryId,
            message: errorMessage,
          ),
        );
      }
    }
  }

  void _onLoadItemsByMenu(
    LoadItemsByMenuEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Loading items by menu: ${event.menuId}');
    emit(CatalogItemsLoading());

    try {
      final params = GetItemsByMenuParams(
        query: getItemsByMenuQuery,
        menuId: event.menuId,
      );
      final result = await getItemsByMenuUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Loading items by menu failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(
              CatalogItemsFailure(
                message: failure.message,
              ),
            );
          }
        },
        (items) async {
          logger.i('Items loaded successfully: ${items.length} items');
          categoryItemsEntities = items;
          if (!emit.isDone) {
            emit(
              CatalogItemsLoaded(
                items: items,
              ),
            );
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during load items by menu',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(
          CatalogItemsFailure(
            message: errorMessage,
          ),
        );
      }
    }
  }

  void _onLoadExtrasByMenu(
    LoadExtrasByMenuEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Loading extras/choices by menu: ${event.menuId}, type: ${event.type}');
    
    // Emit appropriate loading state based on type
    if (event.type == CatalogEntryEnum.EXTRA.name) {
      emit(ExtrasLoading());
    } else if (event.type == CatalogEntryEnum.CHOICE.name) {
      emit(ChoicesLoading());
    }

    try {
      final params = GetExtraOrChoiceByMenuParams(
        query: getExtraOrChoiceByMenuQuery,
        menuId: event.menuId,
        type: event.type,
      );
      final result = await getExtraOrChoiceByMenuUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Loading extras/choices by menu failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            if (event.type == CatalogEntryEnum.EXTRA.name) {
              emit(
                ExtrasFailure(
                  message: failure.message,
                ),
              );
            } else if (event.type == CatalogEntryEnum.CHOICE.name) {
              emit(
                ChoicesFailure(
                  message: failure.message,
                ),
              );
            }
          }
        },
        (itemsList) async {
          if (event.type == CatalogEntryEnum.EXTRA.name) {
            logger.i('Extras loaded successfully: ${itemsList.length} items');
            extras = itemsList;
            if (!emit.isDone) {
              emit(
                ExtrasLoaded(
                  extras: itemsList,
                ),
              );
            }
          } else if (event.type == CatalogEntryEnum.CHOICE.name) {
            logger.i('Choices loaded successfully: ${itemsList.length} items');
            choices = itemsList;
            if (!emit.isDone) {
              emit(
                ChoicesLoaded(
                  choices: itemsList,
                ),
              );
            }
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during load extras/choices by menu',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        if (event.type == CatalogEntryEnum.EXTRA.name) {
          emit(
            ExtrasFailure(
              message: errorMessage,
            ),
          );
        } else if (event.type == CatalogEntryEnum.CHOICE.name) {
          emit(
            ChoicesFailure(
              message: errorMessage,
            ),
          );
        }
      }
    }
  }

  void _onToggleItemEnabled(
    ToggleItemEnabledEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Toggling item enabled: ${event.itemName}');
    emit(CatalogUpdating());

    try {
      // Use the stored menuCategoryId if categoryId is not provided or empty
      final categoryIdToUse = event.categoryId.isNotEmpty
          ? event.categoryId
          : (menuCategoryId ?? '');
      
      if (categoryIdToUse.isEmpty) {
        logger.e('No categoryId available for toggling item');
        showSnackBar(
          message: 'Category ID is required. Please ensure categories are loaded.',
          type: SnackBarType.error,
        );
        if (!emit.isDone) {
          emit(CatalogFailure(error: 'Category ID is required'));
        }
        return;
      }

      final params = ToggleItemEnabledParams(
        mutation: toggleItemEnabledMutation,
        categoryId: categoryIdToUse,
        itemId: event.itemId,
        parentId: event.parentId,
      );

      final result = await toggleItemEnabledUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Toggling item enabled failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (_) async {
          logger.i('Item enabled toggled successfully: ${event.itemName}');

          // Update local state - toggle the item's enabled status
          final itemIndex = categoryItemsEntities.indexWhere(
            (item) => item.id == event.itemId,
          );
          if (itemIndex != -1) {
            final updatedItem = CategoryItemEntity(
              id: categoryItemsEntities[itemIndex].id,
              name: categoryItemsEntities[itemIndex].name,
              description: categoryItemsEntities[itemIndex].description,
              enabled: !event.isEnabled, // Toggle the enabled status
              priceTaxed: categoryItemsEntities[itemIndex].priceTaxed,
              priceTax: categoryItemsEntities[itemIndex].priceTax,
              minIngredients: categoryItemsEntities[itemIndex].minIngredients,
              maxIngredients: categoryItemsEntities[itemIndex].maxIngredients,
              sku: categoryItemsEntities[itemIndex].sku,
              image: categoryItemsEntities[itemIndex].image,
              typeChoices: categoryItemsEntities[itemIndex].typeChoices,
              extras: categoryItemsEntities[itemIndex].extras,
              type: categoryItemsEntities[itemIndex].type,
              children: categoryItemsEntities[itemIndex].children,
            );
            categoryItemsEntities[itemIndex] = updatedItem;
          }

          // Also update extras list if the toggled item is an extra
          final extraIndex = extras.indexWhere(
            (extra) => extra.id == event.itemId,
          );
          if (extraIndex != -1) {
            final updatedExtra = ExtraEntity(
              id: extras[extraIndex].id,
              name: extras[extraIndex].name,
              description: extras[extraIndex].description,
              priceTaxed: extras[extraIndex].priceTaxed,
              priceTax: extras[extraIndex].priceTax,
              enabled: !event.isEnabled, // Toggle the enabled status
              isActive: !event.isEnabled, // Also update isActive for backward compatibility
            );
            extras[extraIndex] = updatedExtra;
          }

          // Also update choices list if the toggled item is a choice
          final choiceIndex = choices.indexWhere(
            (choice) => choice.id == event.itemId,
          );
          if (choiceIndex != -1) {
            final updatedChoice = ExtraEntity(
              id: choices[choiceIndex].id,
              name: choices[choiceIndex].name,
              description: choices[choiceIndex].description,
              priceTaxed: choices[choiceIndex].priceTaxed,
              priceTax: choices[choiceIndex].priceTax,
              enabled: !event.isEnabled, // Toggle the enabled status
              isActive: !event.isEnabled, // Also update isActive for backward compatibility
            );
            choices[choiceIndex] = updatedChoice;
          }

          showSnackBar(
            message: event.isEnabled
                ? 'Item disabled successfully'
                : 'Item enabled successfully',
            type: SnackBarType.success,
          );
          if (!emit.isDone) {
            emit(ItemEnabledToggledState(
              itemId: event.itemId,
              enabled: !event.isEnabled,
            ));
            // Also emit items loaded to refresh the list
            emit(CatalogItemsLoaded(items: List.from(categoryItemsEntities)));
            // Also emit ExtrasLoaded if extras were updated
            if (extraIndex != -1) {
              emit(
                ExtrasLoaded(
                  extras: List.from(extras),
                ),
              );
            }
            // Also emit ChoicesLoaded if choices were updated
            if (choiceIndex != -1) {
              emit(
                ChoicesLoaded(
                  choices: List.from(choices),
                ),
              );
            }
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during toggle item enabled',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onLoadCategoryItems(
    LoadCategoryItemsEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.i('Loading menu items');
    emit(CatalogItemsLoading());

    try {
      final params = GetManyMenuItemsListParams(
        query: getManyMenuItemsListQuery,
      );
      final result = await getManyMenuItemsListUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Loading category items failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(
              CatalogItemsFailure(
                message: failure.message,
              ),
            );
          }
        },
        (itemsList) async {
          logger.i('Menu items loaded successfully: ${itemsList.length} items');

          categoryItemsEntities = itemsList;

          if (!emit.isDone) {
            emit(
              CatalogItemsLoaded(
                items: List.from(categoryItemsEntities),
              ),
            );
          }

          showSnackBar(
            message: 'Items loaded successfully',
            type: SnackBarType.success,
          );
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during menu items loading',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(
          CatalogItemsFailure(
            message: errorMessage,
          ),
        );
      }
    }
  }

  void _onEnableCatalog(
    EnableCatalogEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.d('Enabling catalog: ${event.catalogName}');

    final index = catalogs.indexWhere(
      (catalog) => catalog.id == event.catalogId,
    );

    if (index == -1) {
      logger.w('Catalog not found with id: ${event.catalogId}');
      showSnackBar(
        message: 'Catalog not found',
        type: SnackBarType.error,
      );
      return;
    }

    emit(CatalogUpdating());

    try {
      final params = EnableCatalogParams(
        mutation: enableMenuMutation,
        menuId: event.catalogId,
      );

      final result = await enableCatalogUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Enabling catalog failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (_) async {
          logger.i('Catalog enabled successfully: ${event.catalogName}');

          // Deactivate all catalogs first
          for (int i = 0; i < catalogs.length; i++) {
            catalogs[i] = catalogs[i].copyWith(isActive: false);
          }
          // Activate the selected catalog
          catalogs[index] = catalogs[index].copyWith(isActive: true);

          showSnackBar(
            message: 'Catalog enabled successfully',
            type: SnackBarType.success,
          );

          if (!emit.isDone) {
            emit(CatalogUpdated(catalogs: List.from(catalogs)));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during catalog enable',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onDuplicateCatalog(
    DuplicateCatalogEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.d('Duplicating catalog: ${event.catalogName}');

    emit(CatalogUpdating());

    try {
      final params = DuplicateCatalogParams(
        mutation: duplicateMenuMutation,
        menuId: event.catalogId,
      );

      final result = await duplicateCatalogUsecase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Duplicating catalog failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (duplicatedCatalog) async {
          logger.i('Catalog duplicated successfully: ${event.catalogName}');

          // Add the duplicated catalog to the list
          catalogs.add(duplicatedCatalog);

          showSnackBar(
            message: 'Catalog duplicated successfully',
            type: SnackBarType.success,
          );

          if (!emit.isDone) {
            emit(CatalogUpdated(catalogs: List.from(catalogs)));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during catalog duplication',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onUpdateCatalogStatus(
    UpdateCatalogStatusEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.d('Updating catalog status for: ${event.catalogName}');

    final index = catalogs.indexWhere(
      (catalog) => catalog.id == event.catalogId,
    );

    if (index == -1) {
      logger.w('Catalog not found with id: ${event.catalogId}');
      showSnackBar(
        message: 'Catalog not found',
        type: SnackBarType.error,
      );
      return;
    }

    final catalog = catalogs[index];
    emit(CatalogUpdating());

    try {
      // Build the input map for the mutation
      final input = <String, dynamic>{
        'name': catalog.catalogName ?? emptyString,
      };

      final params = UpdateCatalogParams(
        mutation: updateMenuMutation(event.catalogId),
        menuId: event.catalogId,
        input: input,
      );

      final result = await updateCatalogUseCase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Updating catalog failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (_) async {
          logger.i('Catalog updated successfully: ${event.catalogName}');

          // Update local state - only handle disabling here since enabling uses EnableCatalogEvent
          if (!event.isActive) {
            // Deactivate the catalog
            catalogs[index] = catalogs[index].copyWith(isActive: false);
          }

          showSnackBar(
            message: 'Catalog disabled successfully',
            type: SnackBarType.success,
          );

          if (!emit.isDone) {
            emit(CatalogUpdated(catalogs: List.from(catalogs)));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during catalog update',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  void _onUpdateCatalogName(
    UpdateCatalogNameEvent event,
    Emitter<CatalogState> emit,
  ) async {
    logger.d('Updating catalog name for id: ${event.catalogId}');

    final index = catalogs.indexWhere(
      (catalog) => catalog.id == event.catalogId,
    );

    if (index == -1) {
      logger.w('Catalog not found with id: ${event.catalogId}');
      showSnackBar(
        message: 'Catalog not found',
        type: SnackBarType.error,
      );
      return;
    }

    final catalog = catalogs[index];

    // Don't update if name hasn't changed
    if (catalog.catalogName == event.newName) {
      logger.d('Catalog name unchanged, skipping update');
      return;
    }

    emit(CatalogUpdating());

    try {
      // Build the input map for the mutation
      final input = <String, dynamic>{
        'name': event.newName,
      };

      final params = UpdateCatalogParams(
        mutation: updateMenuMutation(event.catalogId),
        menuId: event.catalogId,
        input: input,
      );

      final result = await updateCatalogUseCase(params);

      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          logger.e('Updating catalog name failed', error: failure.message);
          showSnackBar(
            message: failure.message,
            type: SnackBarType.error,
          );
          if (!emit.isDone) {
            emit(CatalogFailure(error: failure.message));
          }
        },
        (_) async {
          logger.i('Catalog name updated successfully');

          // Update local state
          catalogs[index] = catalogs[index].copyWith(
            catalogName: event.newName,
          );

          showSnackBar(
            message: 'Catalog name updated successfully',
            type: SnackBarType.success,
          );

          if (!emit.isDone) {
            emit(CatalogUpdated(catalogs: List.from(catalogs)));
          }
        },
      );
    } catch (e, stackTrace) {
      final errorMessage = 'Unexpected error: ${e.toString()}';
      logger.e('Unexpected error during catalog name update',
          error: e, stackTrace: stackTrace);

      showSnackBar(
        message: errorMessage,
        type: SnackBarType.error,
      );

      if (!emit.isDone) {
        emit(CatalogFailure(error: errorMessage));
      }
    }
  }

  @override
  Future<void> close() {
    logger.d('Disposing CatalogBloc resources');
    catalogNameTextEditingController.dispose();
    catalogNameFocusNode.dispose();
    itemNameTextEditingController.dispose();
    itemNameFocusNode.dispose();
    itemDescriptionTextEditingController.dispose();
    itemDescriptionFocusNode.dispose();
    itemPriceTextEditingController.dispose();
    itemPriceFocusNode.dispose();
    extraDescriptionFocusNode.dispose();
    extraDesctiptionTextEditingController.dispose();
    extraNameFocusNode.dispose();
    extraNameTextEditingController.dispose();
    extraPriceFocusNode.dispose();
    extraPriceTextEditingController.dispose();
    return super.close();
  }
}

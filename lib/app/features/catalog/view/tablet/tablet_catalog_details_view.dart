import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/config/enums/catalog_entry_enum.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_add_catalog_view.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_add_extra_view.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_catalog_available_choices_view.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_catalog_available_extras_view.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_catalog_available_items_view.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_category_details_view.dart';
import 'package:srp/app/features/catalog/view/widgets/tablet/tablet_category_item_widget.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/text_sizes/app_text_size.dart';
import 'package:srp/core/widgets/tab_item_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletCatalogDetailsView extends StatefulWidget {
  const TabletCatalogDetailsView({
    required this.initialCatalog,
    required this.onBack,
    super.key,
  });

  final CatalogEntity? initialCatalog;
  final VoidCallback onBack;

  @override
  State<TabletCatalogDetailsView> createState() =>
      _TabletCatalogDetailsViewState();
}

class _TabletCatalogDetailsViewState extends State<TabletCatalogDetailsView> {
  late CatalogEntity selectedCatalog;

  @override
  void initState() {
    super.initState();
    selectedCatalog = widget.initialCatalog ??
        CatalogEntity(
            catalogName: '', isActive: false, id: '', itemsCount: null);
  }

  @override
  Widget build(BuildContext context) {
    return _CatalogDetailsViewContent(
      selectedCatalog: selectedCatalog,
      onBack: widget.onBack,
    );
  }
}

class _CatalogDetailsViewContent extends StatefulWidget {
  const _CatalogDetailsViewContent({
    required this.selectedCatalog,
    required this.onBack,
  });

  final CatalogEntity selectedCatalog;
  final VoidCallback onBack;

  @override
  State<_CatalogDetailsViewContent> createState() =>
      _CatalogDetailsViewContentState();
}

class _CatalogDetailsViewContentState extends State<_CatalogDetailsViewContent>
    with TickerProviderStateMixin {
  late TabController tabController;
  CategoryEntity? selectedCategoryForDetails;
  bool _isEditingCatalogName = false;
  late TextEditingController _catalogNameController;
  late FocusNode _catalogNameFocusNode;
  late CatalogEntity _currentCatalog;
  bool _showAddExtraForm = false;
  ExtraEntity? _editingExtra;

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
    tabController.addListener(_onTabChanged);
    _currentCatalog = widget.selectedCatalog;
    _catalogNameController = TextEditingController(
      text: widget.selectedCatalog.catalogName ?? '',
    );
    _catalogNameFocusNode = FocusNode();

    // Load categories when catalog is opened to store categoryId
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final catalogBloc = context.read<CatalogBloc>();
      final menuId = _currentCatalog.id;
      if (menuId != null && menuId.isNotEmpty) {
        catalogBloc.add(LoadCatalogCategoriesEvent(menuId: menuId));
      }
    });
  }

  void _onTabChanged() {
    if (!tabController.indexIsChanging) {
      final catalogBloc = context.read<CatalogBloc>();
      final menuId = _currentCatalog.id;
      if (menuId != null && menuId.isNotEmpty) {
        // Items tab is at index 1 (after category tab at index 0)
        if (tabController.index == 1) {
          catalogBloc.add(LoadItemsByMenuEvent(menuId: menuId));
        }
        // Extras tab is at index 2
        else if (tabController.index == 2) {
          catalogBloc.add(LoadExtrasByMenuEvent(
            menuId: menuId,
            type: CatalogEntryEnum.EXTRA.name,
          ));
        }
        // Choices tab is at index 3
        else if (tabController.index == 3) {
          catalogBloc.add(LoadExtrasByMenuEvent(
            menuId: menuId,
            type: CatalogEntryEnum.CHOICE.name,
          ));
        }
      }
    }
  }

  @override
  void dispose() {
    tabController.dispose();
    _catalogNameController.dispose();
    _catalogNameFocusNode.dispose();
    super.dispose();
  }

  void _startEditingCatalogName() {
    setState(() {
      _isEditingCatalogName = true;
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      _catalogNameFocusNode.requestFocus();
    });
  }

  void _saveCatalogName() {
    final newName = _catalogNameController.text.trim();
    if (newName.isNotEmpty && newName != _currentCatalog.catalogName) {
      context.read<CatalogBloc>().add(
            UpdateCatalogNameEvent(
              catalogId: _currentCatalog.id ?? '',
              newName: newName,
            ),
          );
    }
    setState(() {
      _isEditingCatalogName = false;
    });
    _catalogNameFocusNode.unfocus();
  }

  void _cancelEditingCatalogName() {
    _catalogNameController.text = _currentCatalog.catalogName ?? '';
    setState(() {
      _isEditingCatalogName = false;
    });
    _catalogNameFocusNode.unfocus();
  }

  void _openCategoryDetails(CategoryEntity category) {
    setState(() {
      selectedCategoryForDetails = category;
    });
    final categoryId = category.id;
    if (categoryId != null && categoryId.isNotEmpty) {
      context.read<CatalogBloc>().add(
            LoadCategorySubcategoriesEvent(categoryId: categoryId),
          );
    }
    // Stay on tab 0 (Category tab) to show details
    if (tabController.index != 0) {
      tabController.animateTo(0);
    }
  }

  void _closeCategoryDetails() {
    setState(() {
      selectedCategoryForDetails = null;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openAddCategoryDrawer() {
    _scaffoldKey.currentState?.openEndDrawer();
  }

  Widget _buildCategoryGridView(
    BuildContext context,
    CatalogState state,
    List<CategoryEntity> categories,
  ) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 26.h),
                    child: GestureDetector(
                      onTap: widget.onBack,
                      child: Container(
                        width: 40.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.blackE3E3E3,
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: AppColors.blackColor,
                        ),
                      ),
                    ),
                  ),
                  16.w.horizontalSpace,
                  _isEditingCatalogName
                      ? Row(
                          children: [
                            SizedBox(
                              width: 300.w,
                              child: TextField(
                                controller: _catalogNameController,
                                focusNode: _catalogNameFocusNode,
                                style: Theme.of(context).textTheme.titleLarge,
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4.r),
                                    borderSide: BorderSide(
                                      color: AppColors.primaryColor,
                                      width: 1,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4.r),
                                    borderSide: BorderSide(
                                      color: AppColors.primaryColor,
                                      width: 1,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4.r),
                                    borderSide: BorderSide(
                                      color: AppColors.primaryColor,
                                      width: 2,
                                    ),
                                  ),
                                ),
                                onSubmitted: (_) => _saveCatalogName(),
                              ),
                            ),
                            8.w.horizontalSpace,
                            IconButton(
                              icon: const Icon(Icons.check,
                                  color: AppColors.primaryColor),
                              onPressed: _saveCatalogName,
                              tooltip: 'Save',
                            ),
                            IconButton(
                              icon: const Icon(Icons.close,
                                  color: AppColors.blackColor),
                              onPressed: _cancelEditingCatalogName,
                              tooltip: 'Cancel',
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Text(
                              _currentCatalog.catalogName ?? placeHolder,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            8.w.horizontalSpace,
                            GestureDetector(
                              onTap: _startEditingCatalogName,
                              child: const ThemedSvg(
                                AppImages.editIconPath,
                                width: 20,
                                height: 20,
                              ),
                            ),
                          ],
                        ),
                ],
              ),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    height: 40.h,
                    width: 350.w,
                    decoration: BoxDecoration(
                      color: AppColors.greyF9FAFB,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: Localized.of(context).search_here,
                        hintStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontSize: AppTextSize.bodyTextSize,
                                  color: AppColors.blue64748B,
                                ),
                        prefixIcon: Icon(
                          Icons.search,
                          size: 20.w,
                          color: AppColors.secondaryColor,
                        ),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 16.h,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 34.w),
                  SizedBox(
                    width: 216.w,
                    child: ElevatedButton.icon(
                      onPressed: _openAddCategoryDrawer,
                      icon: const ThemedSvg(AppImages.addIconPath),
                      label: Text(
                        Localized.of(context).add_new_category,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
          // Loading state for categories
          if (state is CatalogCategoriesLoading)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 50.h),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            )
          // Empty state
          else if (categories.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 50.h),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.category_outlined,
                      size: 64.r,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: .5),
                    ),
                    16.h.verticalSpace,
                    Text(
                      'No categories available',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    8.h.verticalSpace,
                    Text(
                      'Add your first category to get started',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    16.h.verticalSpace,
                    ElevatedButton.icon(
                      onPressed: _openAddCategoryDrawer,
                      icon: const ThemedSvg(AppImages.addIconPath),
                      label: Text(Localized.of(context).add_new_category),
                    ),
                  ],
                ),
              ),
            )
          // Categories grid
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:
                    (MediaQuery.of(context).size.width / 366).floor(),
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 16.h,
                childAspectRatio: 366 / 200,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return TabletCategoryDetailsWidget(
                  category: category,
                  onCategoryStatusUpdate: (isActive) async {
                    // Show confirmation dialog
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(
                          isActive ? 'Enable Category' : 'Disable Category',
                        ),
                        content: Text(
                          isActive
                              ? 'Are you sure you want to enable "${category.name ?? placeHolder}"?'
                              : 'Are you sure you want to disable "${category.name ?? placeHolder}"?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: Text(Localized.of(context).cancel),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: Text(Localized.of(context).confirm),
                          ),
                        ],
                      ),
                    );

                    if (confirmed == true) {
                      context.read<CatalogBloc>().add(
                            UpdateCategoryStatusEvent(
                              categoryName: category.name ?? placeHolder,
                              categoryId: category.id ?? emptyString,
                              menuId: _currentCatalog.id ?? emptyString,
                              isActive: isActive,
                            ),
                          );
                    }
                  },
                  onOpenPressed: _openCategoryDetails,
                );
              },
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      key: _scaffoldKey,
      endDrawer: const TabletAddCatalogView(),
      body: BlocListener<CatalogBloc, CatalogState>(
        listener: (context, state) {
          if (state is CatalogUpdated) {
            // Find the updated catalog in the list
            final updatedCatalog = state.catalogs.firstWhere(
              (catalog) => catalog.id == _currentCatalog.id,
              orElse: () => _currentCatalog,
            );
            // Update the current catalog and controller if not editing
            if (updatedCatalog.catalogName != _currentCatalog.catalogName) {
              setState(() {
                _currentCatalog = updatedCatalog;
              });
              if (!_isEditingCatalogName) {
                _catalogNameController.text = updatedCatalog.catalogName ?? '';
              }
            }
          }
        },
        child: BlocBuilder<CatalogBloc, CatalogState>(
          builder: (context, state) {
            final catalogBloc = context.read<CatalogBloc>();
            final List<CategoryEntity> categories = catalogBloc.categories;
            final selectedCategory = selectedCategoryForDetails;

            final bool isSubcategoriesLoading = selectedCategory != null &&
                state is CatalogSubcategoriesLoading &&
                state.categoryId == selectedCategory.id;

            final String? subcategoriesError = selectedCategory != null &&
                    state is CatalogSubcategoriesFailure &&
                    state.categoryId == selectedCategory.id
                ? state.message
                : null;

            final List<CategoryEntity> currentSubcategories =
                (selectedCategory != null &&
                        catalogBloc.activeCategoryId == selectedCategory.id)
                    ? catalogBloc.subcategories
                    : const [];

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: AppBorderRadius.normalBorderRadius,
                      border:
                          Border.all(color: AppColors.blackE3E3E3, width: 2),
                    ),
                    width: MediaQuery.of(context).size.width,
                    height: 60.h,
                    child: TabBar(
                      controller: tabController,
                      isScrollable: true,
                      tabs: [
                        Tab(
                          child: TabItemWidget(
                            text: Localized.of(context).category,
                            index: 0,
                            tabController: tabController,
                          ),
                        ),
                        Tab(
                          child: TabItemWidget(
                            text: Localized.of(context).items,
                            index: 1,
                            tabController: tabController,
                          ),
                        ),
                        Tab(
                          child: TabItemWidget(
                            text: Localized.of(context).extra,
                            index: 2,
                            tabController: tabController,
                          ),
                        ),
                        Tab(
                          child: TabItemWidget(
                            text: 'Choices',
                            index: 3,
                            tabController: tabController,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: tabController,
                      children: [
                        // Category Tab
                        selectedCategory != null
                            ? TabletCategoryDetailsView(
                                selectedCategory: selectedCategory,
                                onBack: _closeCategoryDetails,
                                subcategories: currentSubcategories,
                                isLoadingSubcategories: isSubcategoriesLoading,
                                errorMessage: subcategoriesError,
                              )
                            : _buildCategoryGridView(
                                context, state, categories),
                        // Items Tab
                        TabletCatalogAvailableItemsView(
                          menuId: _currentCatalog.id,
                        ),
                        // Extras Tab
                        _showAddExtraForm || _editingExtra != null
                            ? TabletAddExtraView(
                                onBack: () {
                                  setState(() {
                                    _showAddExtraForm = false;
                                    _editingExtra = null;
                                  });
                                },
                                categoryId: categories.isNotEmpty
                                    ? (categories.first.id ?? emptyString)
                                    : emptyString,
                                menuId: _currentCatalog.id,
                                extra: _editingExtra,
                              )
                            : TabletCatalogAvailableExtrasView(
                                onAddExtraPressed: () {
                                  setState(() {
                                    _showAddExtraForm = true;
                                    _editingExtra = null;
                                  });
                                },
                                menuId: _currentCatalog.id,
                                onEditExtraPressed: (extra) {
                                  setState(() {
                                    _editingExtra = extra;
                                    _showAddExtraForm = false;
                                  });
                                },
                              ),
                        // Choices Tab
                        TabletCatalogAvailableChoicesView(
                          menuId: _currentCatalog.id,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

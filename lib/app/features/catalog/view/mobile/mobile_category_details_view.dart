import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/catalog/domain/category_entity.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/status_chip.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class MobileCategoryDetailsView extends StatefulWidget {
  const MobileCategoryDetailsView({
    required this.selectedCategory,
    super.key,
  });
  final CategoryEntity selectedCategory;
  @override
  State<MobileCategoryDetailsView> createState() =>
      _MobileCategoryDetailsViewState();
}

class _MobileCategoryDetailsViewState extends State<MobileCategoryDetailsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final categoryId = widget.selectedCategory.id;
      if (categoryId != null && categoryId.isNotEmpty) {
        context.read<CatalogBloc>().add(
              LoadCategorySubcategoriesEvent(categoryId: categoryId),
            );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) {
        final catalogBloc = context.read<CatalogBloc>();
        final categoryId = widget.selectedCategory.id;

        final bool isLoading = categoryId != null &&
            state is CatalogSubcategoriesLoading &&
            state.categoryId == categoryId;
        final String? errorMessage = categoryId != null &&
                state is CatalogSubcategoriesFailure &&
                state.categoryId == categoryId
            ? state.message
            : null;
        final List<CategoryEntity> subcategories =
            categoryId != null && catalogBloc.activeCategoryId == categoryId
                ? catalogBloc.subcategories
                : const [];

        return SafeArea(
          child: Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => context.pop(),
                              child: SvgPicture.asset(
                                AppImages.arrowBackIconPath,
                                width: 16.w,
                                height: 14.h,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.whiteColor,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            8.w.horizontalSpace,
                            Text(
                              widget.selectedCategory.name ?? placeHolder,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Stack(
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.notifications_outlined,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {},
                                ),
                                Positioned(
                                  right: 12,
                                  top: 12,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(Icons.menu, color: Colors.white),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                    InputTextField(
                      controller: TextEditingController(),
                      focusNode: FocusNode(),
                      keyboardType: TextInputType.text,
                      hintText: Localized.of(context).search,
                      label: emptyString,
                      prefixIcon: SvgPicture.asset(
                        AppImages.searchIconPath,
                        colorFilter: const ColorFilter.mode(
                          AppColors.grey8C8C8C,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    16.h.verticalSpace,
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.blackE3E3E3,
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Image.network(
                                      'https://cdn.britannica.com/08/177308-050-94D9D6BE/Food-Pizza-Basil-Tomato.jpg',
                                      width: 150.w,
                                      height: 110.h,
                                    ),
                                    16.w.horizontalSpace,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          widget.selectedCategory.name ??
                                              placeHolder,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall,
                                        ),
                                        Text(
                                          '${widget.selectedCategory.itemsCount ?? 0} ${Localized.of(context).items}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                StatusChip(
                                  isActive:
                                      widget.selectedCategory.enabled ?? false,
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    14.h.verticalSpace,
                    _MobileSubcategoriesSection(
                      isLoading: isLoading,
                      subcategories: subcategories,
                      errorMessage: errorMessage,
                    ),
                  ],
                ),
              ),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => context.push(
                AppRouter.mobileUpdateItemDetailsViewScreenPath,
                extra: widget.selectedCategory,
              ),
              child: const Icon(Icons.add),
            ),
          ),
        );
      },
    );
  }
}

class _MobileSubcategoriesSection extends StatelessWidget {
  const _MobileSubcategoriesSection({
    required this.isLoading,
    required this.subcategories,
    this.errorMessage,
  });

  final bool isLoading;
  final List<CategoryEntity> subcategories;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage != null) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        child: Text(
          errorMessage!,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (subcategories.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: Column(
          children: [
            Icon(
              Icons.layers_outlined,
              size: 48.r,
              color:
                  Theme.of(context).colorScheme.onSurface.withValues(alpha: .5),
            ),
            12.h.verticalSpace,
            Text(
              'No subcategories for this category yet.',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return DataTableWidget(
      tableActions: [
        emptyString,
        Localized.of(context).sub_categroy,
        Localized.of(context).items,
        Localized.of(context).action
      ],
      columnWidths: {
        0: FixedColumnWidth(70.w),
        1: FixedColumnWidth(148.w),
        2: FixedColumnWidth(91.w),
      },
      items: subcategories
          .map(
            (subcategory) => TableRow(
              children: [
                TableCell(
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Center(
                      child: AppSwitchWidget(
                        isActive: subcategory.enabled ?? false,
                        switchValueUpdated: (_) {},
                      ),
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Text(
                      subcategory.name ?? placeHolder,
                      style:
                          Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: Text(
                      '${subcategory.itemsCount ?? 0}',
                      style:
                          Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const TableCell(
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Center(
                      child: ThemedSvg(
                        AppImages.moreIconPath,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}

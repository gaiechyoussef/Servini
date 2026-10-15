import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/stock/domain/technical_sheet_entity.dart';
import 'package:srp/app/features/stock/view/tablet/tablet_add_technical_sheet_view.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:cached_network_image/cached_network_image.dart';

class TabletStockView extends StatefulWidget {
  const TabletStockView({super.key});

  @override
  State<TabletStockView> createState() => _TabletStockViewState();
}

class _TabletStockViewState extends State<TabletStockView> {
  bool _showAddForm = false;

  // Mock data matching the screenshot
  final List<TechnicalSheetEntity> _technicalSheets = [
    // Desserts gourmands category
    TechnicalSheetEntity(
      id: '1',
      name: 'Desserts gourmands',
      imageUrl: null,
      categoryPath: 'Desserts | Desserts gourmands',
      subRecipesCount: 0,
      ingredientsCount: null,
      isCategory: true,
    ),
    TechnicalSheetEntity(
      id: '2',
      name: 'Crêpe au caramel',
      imageUrl: null,
      categoryPath: 'Desserts gourmands | Crêpes sucrées',
      subRecipesCount: 0,
      ingredientsCount: 10,
      isCategory: false,
    ),
    TechnicalSheetEntity(
      id: '3',
      name: 'Pancake au miel',
      imageUrl: null,
      categoryPath: 'Desserts gourmands | Pancakes sucrées',
      subRecipesCount: 0,
      ingredientsCount: 7,
      isCategory: false,
    ),
    TechnicalSheetEntity(
      id: '4',
      name: 'Cheesecake aux fruits',
      imageUrl: null,
      categoryPath: 'Desserts gourmands | Cheesecake',
      subRecipesCount: 0,
      ingredientsCount: 10,
      isCategory: false,
    ),
    // Fast Food category
    TechnicalSheetEntity(
      id: '5',
      name: 'Fast Food',
      imageUrl: null,
      categoryPath: 'Fast Food',
      subRecipesCount: 0,
      ingredientsCount: null,
      isCategory: true,
    ),
    TechnicalSheetEntity(
      id: '6',
      name: 'Burger au escalope',
      imageUrl: null,
      categoryPath: 'Fast food | Burgers',
      subRecipesCount: 1,
      ingredientsCount: 6,
      isCategory: false,
    ),
    TechnicalSheetEntity(
      id: '7',
      name: 'Pizza au fromage',
      imageUrl: null,
      categoryPath: 'Fast food | Pizzas',
      subRecipesCount: 1,
      ingredientsCount: 6,
      isCategory: false,
    ),
    TechnicalSheetEntity(
      id: '8',
      name: 'Pizza Pepperoni',
      imageUrl: null,
      categoryPath: 'Fast food | Pizzas',
      subRecipesCount: 1,
      ingredientsCount: 6,
      isCategory: false,
    ),
    TechnicalSheetEntity(
      id: '9',
      name: 'Sandwich',
      imageUrl: null,
      categoryPath: 'Fast food | Sandwichs | Sandwichs classiques',
      subRecipesCount: 1,
      ingredientsCount: 4,
      isCategory: false,
    ),
    // Cocktails fruités category
    TechnicalSheetEntity(
      id: '10',
      name: 'Cocktails fruités',
      imageUrl: null,
      categoryPath: 'Cocktails | Cocktails fruités',
      subRecipesCount: 0,
      ingredientsCount: null,
      isCategory: true,
    ),
    TechnicalSheetEntity(
      id: '11',
      name: 'Mojito',
      imageUrl: null,
      categoryPath: 'Cocktails | Cocktails fruités',
      subRecipesCount: 0,
      ingredientsCount: 5,
      isCategory: false,
    ),
    TechnicalSheetEntity(
      id: '12',
      name: 'Cocktail aux fruits rouges',
      imageUrl: null,
      categoryPath: 'Cocktails | Cocktails fruités',
      subRecipesCount: 0,
      ingredientsCount: 5,
      isCategory: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    if (_showAddForm) {
      return TabletAddTechnicalSheetView(
        onBack: () {
          setState(() {
            _showAddForm = false;
          });
        },
      );
    }

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with title and add button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Localized.of(context).technical_sheet,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(
                  width: 340.w,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _showAddForm = true;
                      });
                    },
                    icon: const ThemedSvg(AppImages.addIconPath),
                    label: const Text(
                      'Ajouter une fiche technique',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.orangeFF6B3F,
                      foregroundColor: AppColors.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
            24.h.verticalSpace,
            // Table
            Expanded(
              child: SingleChildScrollView(
                child: DataTableWidget(
                  tableActions: [
                    Localized.of(context).image,
                    'Fiche technique d\'article',
                    Localized.of(context).category,
                    'Sous-recettes',
                    'Ingrédients',
                    Localized.of(context).action,
                  ],
                  columnWidths: {
                    0: FixedColumnWidth(100.w), // Image
                    1: FixedColumnWidth(250.w), // Fiche technique d'article
                    2: FixedColumnWidth(300.w), // Catégorie
                    3: FixedColumnWidth(150.w), // Sous-recettes
                    4: FixedColumnWidth(150.w), // Ingrédients
                    5: FixedColumnWidth(100.w), // Actions
                  },
                  items: _technicalSheets.map((sheet) {
                    return _buildTableRow(context, sheet);
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TableRow _buildTableRow(BuildContext context, TechnicalSheetEntity sheet) {
    final backgroundColor = Colors.transparent;

    Widget buildCell(Widget child) {
      return Container(
        color: backgroundColor,
        child: child,
      );
    }

    return TableRow(
      children: [
        // Image
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: buildCell(
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Center(
                child: sheet.imageUrl != null && sheet.imageUrl!.isNotEmpty
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: CachedNetworkImage(
                          imageUrl: sheet.imageUrl!,
                          width: 60.w,
                          height: 60.h,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            width: 60.w,
                            height: 60.h,
                            color: Colors.grey[300],
                            child: const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 60.w,
                            height: 60.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: Colors.grey[300],
                            ),
                            child: Icon(
                              Icons.image_not_supported,
                              size: 24.sp,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                      )
                    : Container(
                        width: 60.w,
                        height: 60.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: Colors.grey[300],
                        ),
                        child: Icon(
                          Icons.image_not_supported,
                          size: 24.sp,
                          color: Colors.grey[600],
                        ),
                      ),
              ),
            ),
          ),
        ),
        // Fiche technique d'article (Item name)
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: buildCell(
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Text(
                sheet.name ?? '-',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: sheet.isCategory
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
              ),
            ),
          ),
        ),
        // Catégorie (Category)
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: buildCell(
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Text(
                sheet.categoryPath ?? '-',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        ),
        // Sous-recettes (Sub-recipes)
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: buildCell(
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Center(
                child: Text(
                  sheet.subRecipesCount != null
                      ? sheet.subRecipesCount.toString()
                      : '-',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
          ),
        ),
        // Ingrédients (Ingredients)
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: buildCell(
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Center(
                child: Text(
                  sheet.ingredientsCount != null
                      ? sheet.ingredientsCount.toString()
                      : '-',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
          ),
        ),
        // Actions (three dots menu)
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: buildCell(
            Padding(
              padding: EdgeInsets.all(12.r),
              child: Center(
                child: PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert,
                    size: 24.sp,
                  ),
                  onSelected: (value) {
                    // Handle action selection
                    switch (value) {
                      case 'edit':
                        // TODO: Navigate to edit screen
                        break;
                      case 'delete':
                        // TODO: Show delete confirmation
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Text(Localized.of(context).edit),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text(Localized.of(context).delete),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

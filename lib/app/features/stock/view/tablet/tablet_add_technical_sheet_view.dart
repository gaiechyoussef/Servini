import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/stock/domain/ingredient_entity.dart';
import 'package:srp/app/features/stock/domain/preparation_step_entity.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletAddTechnicalSheetView extends StatefulWidget {
  const TabletAddTechnicalSheetView({
    required this.onBack,
    super.key,
  });

  final VoidCallback onBack;

  @override
  State<TabletAddTechnicalSheetView> createState() =>
      _TabletAddTechnicalSheetViewState();
}

class _TabletAddTechnicalSheetViewState
    extends State<TabletAddTechnicalSheetView> {
  // Basic Information controllers
  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _estimatedCostController =
      TextEditingController();
  final TextEditingController _timePrepMinController = TextEditingController();
  final TextEditingController _timePrepMaxController = TextEditingController();

  // Focus nodes
  final FocusNode _itemNameFocus = FocusNode();
  final FocusNode _descriptionFocus = FocusNode();
  final FocusNode _estimatedCostFocus = FocusNode();
  final FocusNode _timePrepMinFocus = FocusNode();
  final FocusNode _timePrepMaxFocus = FocusNode();

  // Ingredients
  final List<IngredientEntity> _ingredients = [];
  bool _showIngredientInputRow = true;
  final TextEditingController _ingredientNameController =
      TextEditingController();
  final TextEditingController _grossQuantityController =
      TextEditingController();
  final TextEditingController _netQuantityController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  // Focus nodes for ingredients
  final FocusNode _grossQuantityFocus = FocusNode();
  final FocusNode _netQuantityFocus = FocusNode();
  final FocusNode _priceFocus = FocusNode();

  // Preparation steps
  final List<PreparationStepEntity> _preparationSteps = [];
  final TextEditingController _stepNameController = TextEditingController();
  final TextEditingController _stepDescriptionController =
      TextEditingController();
  final TextEditingController _stepTimeController = TextEditingController();
  final FocusNode stepNameFocusNode = FocusNode();
  final FocusNode _stepDescriptionFocusNode = FocusNode();
  final FocusNode _stepTimeFocusNode = FocusNode();
  String? _selectedItemName;
  final List<String> _availableItems = [
    'Pizza Thon',
    'Pizza Margherita',
    'Pizza Pepperoni',
  ];

  String? _selectedIngredient;
  final List<String> _availableIngredients = [
    'Select ingredient/recipe',
    'Flour',
    'Tomato',
    'Cheese',
  ];

  String? _selectedUnit;
  final List<String> _availableUnits = ['KG', 'G', 'L', 'ML', 'PIECE'];

  @override
  void initState() {
    super.initState();
    // Listen to input field changes to update footer button state
    _grossQuantityController.addListener(() {
      setState(() {});
    });
    _netQuantityController.addListener(() {
      setState(() {});
    });
    _priceController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _descriptionController.dispose();
    _estimatedCostController.dispose();
    _timePrepMinController.dispose();
    _timePrepMaxController.dispose();
    _itemNameFocus.dispose();
    _descriptionFocus.dispose();
    _estimatedCostFocus.dispose();
    _timePrepMinFocus.dispose();
    _timePrepMaxFocus.dispose();
    _ingredientNameController.dispose();
    _grossQuantityController.dispose();
    _netQuantityController.dispose();
    _unitController.dispose();
    _priceController.dispose();
    _grossQuantityFocus.dispose();
    _netQuantityFocus.dispose();
    _priceFocus.dispose();
    _stepNameController.dispose();
    _stepDescriptionController.dispose();
    _stepTimeController.dispose();
    stepNameFocusNode.dispose();
    _stepDescriptionFocusNode.dispose();
    _stepTimeFocusNode.dispose();
    super.dispose();
  }

  void _removeIngredientInputRow() {
    setState(() {
      _showIngredientInputRow = false;
      _selectedIngredient = null;
      _grossQuantityController.clear();
      _netQuantityController.clear();
      _selectedUnit = null;
      _priceController.clear();
    });
    // Clear focus from all input fields
    _grossQuantityFocus.unfocus();
    _netQuantityFocus.unfocus();
    _priceFocus.unfocus();
  }

  void _saveIngredient() {
    if (_selectedIngredient != null &&
        _grossQuantityController.text.isNotEmpty &&
        _netQuantityController.text.isNotEmpty &&
        _selectedUnit != null) {
      setState(() {
        _ingredients.add(
          IngredientEntity(
            name: _selectedIngredient,
            grossQuantity: double.tryParse(_grossQuantityController.text),
            netQuantity: double.tryParse(_netQuantityController.text),
            unit: _selectedUnit,
            price: double.tryParse(_priceController.text) ?? 0.0,
          ),
        );
        // Clear input fields after adding (but keep the row visible)
        _selectedIngredient = null;
        _grossQuantityController.clear();
        _netQuantityController.clear();
        _selectedUnit = null;
        _priceController.clear();
      });
    }
  }

  void _addPreparationStep() {
    if (_stepNameController.text.isNotEmpty &&
        _stepDescriptionController.text.isNotEmpty &&
        _stepTimeController.text.isNotEmpty) {
      setState(() {
        _preparationSteps.add(
          PreparationStepEntity(
            stepName: _stepNameController.text,
            description: _stepDescriptionController.text,
            time: _stepTimeController.text,
          ),
        );
        _stepNameController.clear();
        _stepDescriptionController.clear();
        _stepTimeController.clear();
      });
    }
  }

  void _removeIngredient(int index) {
    setState(() {
      _ingredients.removeAt(index);
    });
  }

  void _removePreparationStep(int index) {
    setState(() {
      _preparationSteps.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: widget.onBack,
                      child: const ThemedSvg(AppImages.backIconPath),
                    ),
                    16.w.horizontalSpace,
                    Text(
                      Localized.of(context).create_datasheet_item,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
                SizedBox(
                  width: 226.w,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Save technical sheet
                      widget.onBack();
                    },
                    child: Text(Localized.of(context).save),
                  ),
                ),
              ],
            ),
            32.h.verticalSpace,
            // Form content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Basic Information
                    _buildSectionTitle(
                        '1. ${Localized.of(context).item_basic_informations}'),
                    24.h.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: SizedBox(
                        width: double.infinity,
                        child: DataTableWidget(
                          actionsRowBgColor: AppColors.greyE3E3E3,
                          tableActions: [
                            Localized.of(context).item_name,
                            Localized.of(context).description,
                            Localized.of(context).estimated_cost,
                            Localized.of(context).preparation_time,
                          ],
                          columnWidths: const {
                            0: FlexColumnWidth(1.0),
                            1: FlexColumnWidth(1.0),
                            2: FlexColumnWidth(1.0),
                            3: FlexColumnWidth(1.2),
                          },
                          items: [
                            TableRow(
                              children: [
                                // Item name
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child:
                                              DropdownButtonFormField<String>(
                                            isDense: true,
                                            hint: Text(
                                              Localized.of(context).select_item,
                                            ),
                                            value: _selectedItemName,
                                            decoration: InputDecoration(
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8.r),
                                              ),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                horizontal: 12.w,
                                                vertical: 16.h,
                                              ),
                                            ),
                                            items: _availableItems.map((item) {
                                              return DropdownMenuItem(
                                                value: item,
                                                child: Text(item),
                                              );
                                            }).toList(),
                                            onChanged: (value) {
                                              setState(() {
                                                _selectedItemName = value;
                                                _itemNameController.text =
                                                    value ?? '';
                                              });
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Description
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: InputTextField(
                                      controller: _descriptionController,
                                      focusNode: _descriptionFocus,
                                      hintText:
                                          Localized.of(context).description,
                                      keyboardType: TextInputType.text,
                                      label: emptyString,
                                      withLabel: false,
                                    ),
                                  ),
                                ),
                                // Estimated cost
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: InputTextField(
                                      controller: _estimatedCostController,
                                      focusNode: _estimatedCostFocus,
                                      hintText:
                                          Localized.of(context).estimated_cost,
                                      keyboardType: TextInputType.number,
                                      label: emptyString,
                                      withLabel: false,
                                    ),
                                  ),
                                ),
                                // Time prep
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: InputTextField(
                                            controller: _timePrepMinController,
                                            focusNode: _timePrepMinFocus,
                                            hintText: Localized.of(context)
                                                .time_prep_min,
                                            keyboardType: TextInputType.text,
                                            label: emptyString,
                                            withLabel: false,
                                          ),
                                        ),
                                        8.w.horizontalSpace,
                                        Text(
                                          '-',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium,
                                        ),
                                        8.w.horizontalSpace,
                                        Expanded(
                                          child: InputTextField(
                                            controller: _timePrepMaxController,
                                            focusNode: _timePrepMaxFocus,
                                            hintText: Localized.of(context)
                                                .time_prep_max,
                                            keyboardType: TextInputType.text,
                                            label: emptyString,
                                            withLabel: false,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    48.h.verticalSpace,
                    // 2. Ingredients
                    _buildSectionTitle(
                        '2. ${Localized.of(context).ingredients}'),
                    24.h.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: SizedBox(
                        width: double.infinity,
                        child: DataTableWidget(
                          actionsRowBgColor: AppColors.greyE3E3E3,
                          tableActions: [
                            Localized.of(context).ingredient,
                            Localized.of(context).unit,
                            Localized.of(context).gross_quantity,
                            Localized.of(context).net_quantity,
                            Localized.of(context).price,
                            Localized.of(context).action,
                          ],
                          columnWidths: const {
                            0: FlexColumnWidth(2.0),
                            1: FlexColumnWidth(1.0),
                            2: FlexColumnWidth(1.0),
                            3: FlexColumnWidth(0.8),
                            4: FlexColumnWidth(0.8),
                            5: FlexColumnWidth(0.8),
                          },
                          footer: _buildAddIngredientFooter(),
                          items: [
                            // Input row (shown when _showIngredientInputRow is true)
                            if (_showIngredientInputRow)
                              _buildAddIngredientRow(),
                            // Existing ingredients rows
                            ..._ingredients.asMap().entries.map((entry) {
                              final index = entry.key;
                              final ingredient = entry.value;
                              return TableRow(
                                children: [
                                  TableCell(
                                    child: Padding(
                                      padding: EdgeInsets.all(12.r),
                                      child: Text(ingredient.name ?? '-'),
                                    ),
                                  ),
                                  TableCell(
                                    child: Padding(
                                      padding: EdgeInsets.all(12.r),
                                      child: Text(
                                        ingredient.grossQuantity?.toString() ??
                                            placeHolder,
                                      ),
                                    ),
                                  ),
                                  TableCell(
                                    child: Padding(
                                      padding: EdgeInsets.all(12.r),
                                      child: Text(
                                        ingredient.netQuantity?.toString() ??
                                            placeHolder,
                                      ),
                                    ),
                                  ),
                                  TableCell(
                                    child: Padding(
                                      padding: EdgeInsets.all(12.r),
                                      child:
                                          Text(ingredient.unit ?? placeHolder),
                                    ),
                                  ),
                                  TableCell(
                                    child: Padding(
                                      padding: EdgeInsets.all(12.r),
                                      child: Text(
                                        ingredient.price?.toString() ??
                                            placeHolder,
                                      ),
                                    ),
                                  ),
                                  TableCell(
                                    child: Padding(
                                      padding: EdgeInsets.all(12.r),
                                      child: IconButton(
                                        onPressed: () =>
                                            _removeIngredient(index),
                                        icon: const Icon(Icons.delete),
                                        color: AppColors.redE14D5A,
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ],
                        ),
                      ),
                    ),
                    48.h.verticalSpace,
                    // 12. étape de préparation
                    _buildSectionTitle(
                        '3. ${Localized.of(context).preparation_steps}'),
                    24.h.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: SizedBox(
                        width: double.infinity,
                        child: DataTableWidget(
                          actionsRowBgColor: AppColors.greyE3E3E3,
                          tableActions: [
                            Localized.of(context).preparation_steps_detail,
                            Localized.of(context).description,
                            Localized.of(context).time,
                            Localized.of(context).action,
                          ],
                          columnWidths: const {
                            0: FlexColumnWidth(1.0),
                            1: FlexColumnWidth(2.0),
                            2: FlexColumnWidth(0.8),
                            3: FlexColumnWidth(0.6),
                          },
                          items: [
                            // Input row
                            TableRow(
                              children: [
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: InputTextField(
                                            controller: _stepNameController,
                                            focusNode: stepNameFocusNode,
                                            hintText: Localized.of(context)
                                                .step_description,
                                            keyboardType: TextInputType.text,
                                            label: emptyString,
                                            withLabel: false,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        InputTextField(
                                          controller:
                                              _stepDescriptionController,
                                          minLines: 3,
                                          maxLines: 1000,
                                          hintText: Localized.of(context)
                                              .preparation_steps_detail,
                                          focusNode: _stepDescriptionFocusNode,
                                          keyboardType: TextInputType.multiline,
                                          label: emptyString,
                                          withLabel: false,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: InputTextField(
                                      controller: _stepTimeController,
                                      focusNode: _stepTimeFocusNode,
                                      hintText: Localized.of(context).time,
                                      keyboardType: TextInputType.text,
                                      label: emptyString,
                                      withLabel: false,
                                    ),
                                  ),
                                ),
                                TableCell(
                                  child: Padding(
                                    padding: EdgeInsets.all(8.r),
                                    child: IconButton(
                                      onPressed: _addPreparationStep,
                                      icon: const Icon(Icons.add),
                                      style: IconButton.styleFrom(
                                        backgroundColor: AppColors.green2ECC71,
                                        foregroundColor: AppColors.whiteColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Display added steps below the table
                    if (_preparationSteps.isNotEmpty) ...[
                      24.h.verticalSpace,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:
                              _preparationSteps.asMap().entries.map((entry) {
                            final index = entry.key;
                            final step = entry.value;
                            return Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              padding: EdgeInsets.all(16.r),
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: AppColors.greyDCDCDC,
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.03),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Step number badge
                                  Container(
                                    width: 32.w,
                                    height: 32.h,
                                    decoration: BoxDecoration(
                                      color: AppColors.greyE3E3E3,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${index + 1}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.black0A0A0A,
                                            ),
                                      ),
                                    ),
                                  ),
                                  16.w.horizontalSpace,
                                  // Step content
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (step.stepName != null &&
                                            step.stepName!.isNotEmpty)
                                          Padding(
                                            padding:
                                                EdgeInsets.only(bottom: 4.h),
                                            child: Text(
                                              step.stepName!,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        AppColors.black0A0A0A,
                                                  ),
                                            ),
                                          ),
                                        if (step.description != null &&
                                            step.description!.isNotEmpty)
                                          Padding(
                                            padding:
                                                EdgeInsets.only(bottom: 4.h),
                                            child: Text(
                                              step.description!,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: AppColors.grey676767,
                                                    height: 1.4,
                                                  ),
                                            ),
                                          ),
                                        if (step.time != null &&
                                            step.time!.isNotEmpty)
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.access_time,
                                                size: 14.sp,
                                                color: AppColors.grey676767,
                                              ),
                                              4.w.horizontalSpace,
                                              Text(
                                                step.time!,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          AppColors.grey676767,
                                                      fontStyle:
                                                          FontStyle.italic,
                                                    ),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                  8.w.horizontalSpace,
                                  // Delete button
                                  IconButton(
                                    onPressed: () =>
                                        _removePreparationStep(index),
                                    icon: const Icon(Icons.delete_outline),
                                    color: AppColors.redE14D5A,
                                    padding: EdgeInsets.all(8.r),
                                    constraints: const BoxConstraints(),
                                    tooltip: 'Remove step',
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  bool _isIngredientInputFilled() {
    return _selectedIngredient != null ||
        _grossQuantityController.text.isNotEmpty ||
        _netQuantityController.text.isNotEmpty ||
        _selectedUnit != null ||
        _priceController.text.isNotEmpty;
  }

  void _addIngredientInputRow() {
    setState(() {
      _showIngredientInputRow = true;
    });
  }

  Widget _buildAddIngredientFooter() {
    final isEnabled = _isIngredientInputFilled();
    final bool shouldEnableButton = _showIngredientInputRow
        ? isEnabled
        : true; // Always enable when row is hidden to show it again

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border.all(
          color: AppColors.greyDCDCDC,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: _showIngredientInputRow
                ? (isEnabled ? _saveIngredient : null)
                : _addIngredientInputRow,
            child: Container(
              height: 35.h,
              width: 35.w,
              decoration: BoxDecoration(
                color: shouldEnableButton
                    ? AppColors.black0A0A0A
                    : AppColors.greyDCDCDC,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add,
                color: shouldEnableButton
                    ? AppColors.whiteColor
                    : AppColors.grey676767,
                size: 16.sp,
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            Localized.of(context).add,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: shouldEnableButton
                      ? AppColors.black0A0A0A
                      : AppColors.grey676767,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }

  TableRow _buildAddIngredientRow() {
    return TableRow(
      children: [
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    isDense: true,
                    value: _selectedIngredient,
                    decoration: InputDecoration(
                      labelText: Localized.of(context).select_ingredient_recipe,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 16.h,
                      ),
                    ),
                    items: _availableIngredients.map((ingredient) {
                      return DropdownMenuItem(
                        value: ingredient,
                        child: Text(ingredient),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedIngredient = value;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: DropdownButtonFormField<String>(
              isDense: true,
              hint: Text(Localized.of(context).unit),
              value: _selectedUnit,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 16.h,
                ),
              ),
              items: _availableUnits.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text(unit),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedUnit = value;
                });
              },
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: InputTextField(
              controller: _grossQuantityController,
              focusNode: _grossQuantityFocus,
              hintText: Localized.of(context).quantity,
              keyboardType: TextInputType.number,
              label: emptyString,
              withLabel: false,
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: InputTextField(
              controller: _netQuantityController,
              focusNode: _netQuantityFocus,
              hintText: '',
              keyboardType: TextInputType.number,
              label: emptyString,
              withLabel: false,
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: InputTextField(
              controller: _priceController,
              focusNode: _priceFocus,
              hintText: '',
              keyboardType: TextInputType.number,
              label: emptyString,
              withLabel: false,
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: IconButton(
              onPressed: _removeIngredientInputRow,
              icon: const Icon(Icons.delete),
              color: AppColors.redE14D5A,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/app/features/catalog/domain/extra_entity.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_bloc.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_event.dart';
import 'package:srp/app/features/catalog/view/bloc/catalog/catalog_state.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/enums/available_tax_types_enum.dart';
import 'package:srp/config/enums/catalog_entry_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletAddExtraView extends StatefulWidget {
  const TabletAddExtraView({
    required this.onBack,
    required this.categoryId,
    this.menuId,
    this.extra,
    super.key,
  });

  final VoidCallback onBack;
  final String categoryId;
  final String? menuId;
  final ExtraEntity? extra; // Optional extra for editing

  @override
  State<TabletAddExtraView> createState() => _TabletAddExtraViewState();
}

class _TabletAddExtraViewState extends State<TabletAddExtraView> {
  // Store original values for comparison
  String? _originalName;
  String? _originalDescription;
  double? _originalPriceTaxed;
  double? _originalPriceTax;
  bool? _originalEnabled;

  @override
  void initState() {
    super.initState();
    // Prefill form if editing
    if (widget.extra != null) {
      // Store original values
      _originalName = widget.extra!.name;
      _originalDescription = widget.extra!.description;
      _originalPriceTaxed = widget.extra!.priceTaxed;
      _originalPriceTax = widget.extra!.priceTax;
      _originalEnabled = widget.extra!.enabled ?? widget.extra!.isActive;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        final catalogBloc = context.read<CatalogBloc>();
        catalogBloc.extraNameTextEditingController.text =
            widget.extra!.name ?? '';
        catalogBloc.extraDesctiptionTextEditingController.text =
            widget.extra!.description ?? '';
        catalogBloc.extraPriceTextEditingController.text =
            widget.extra!.priceTaxed?.toStringAsFixed(2) ?? '';
        if (widget.extra!.priceTax != null) {
          catalogBloc.selectedTax = widget.extra!.priceTax!.toStringAsFixed(0);
        }
        catalogBloc.extraAvailable =
            widget.extra!.enabled ?? widget.extra!.isActive ?? true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use existing bloc from context if available, otherwise create new one
    final catalogBloc = context.read<CatalogBloc>();
    final isEditing = widget.extra != null;

    return BlocListener<CatalogBloc, CatalogState>(
      listener: (context, state) {
        // Close form on successful creation or update
        if (state is ItemExtraOrChoiceCreatedState ||
            state is ExtraOrChoiceUpdatedState) {
          // Clear form fields
          catalogBloc.extraNameTextEditingController.clear();
          catalogBloc.extraDesctiptionTextEditingController.clear();
          catalogBloc.extraPriceTextEditingController.clear();
          catalogBloc.selectedTax = null;

          // Reload extras list if menuId is available
          if (widget.menuId != null && widget.menuId!.isNotEmpty) {
            catalogBloc.add(LoadExtrasByMenuEvent(
              menuId: widget.menuId!,
              type: CatalogEntryEnum.EXTRA.name,
            ));
          }

          // Close the form
          widget.onBack();
        }
      },
      child: BlocBuilder<CatalogBloc, CatalogState>(
        builder: (context, state) {
          // Get selected tax from state if available, otherwise from bloc
          final selectedTax = state is TaxSelectedState
              ? state.selectedTax
              : (catalogBloc.selectedTax ?? emptyString);
          return Container(
            color: context.read<MainAppBloc>().state.isDarkMode
                ? AppColors.blackColor
                : AppColors.whiteColor,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                children: [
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
                            widget.extra != null
                                ? 'Edit Extra'
                                : Localized.of(context).add_new_extra,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 226.w,
                        child: ElevatedButton(
                          onPressed: () =>
                              _handleSave(context, catalogBloc, selectedTax),
                          child: Text(isEditing
                              ? 'Update'
                              : Localized.of(context).save),
                        ),
                      ),
                    ],
                  ),
                  32.h.verticalSpace,
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InputTextField(
                            controller:
                                catalogBloc.extraNameTextEditingController,
                            focusNode: catalogBloc.extraNameFocusNode,
                            hintText: Localized.of(context).extra_name,
                            keyboardType: TextInputType.text,
                            label: Localized.of(context).extra_name,
                            withLabel: false,
                          ),
                          24.h.verticalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InputTextField(
                                controller: catalogBloc
                                    .extraDesctiptionTextEditingController,
                                focusNode:
                                    catalogBloc.extraDescriptionFocusNode,
                                hintText:
                                    Localized.of(context).optional_description,
                                keyboardType: TextInputType.multiline,
                                label:
                                    Localized.of(context).optional_description,
                                minLines: 6,
                                maxLines: 10,
                              ),
                            ],
                          ),
                          24.h.verticalSpace,
                          Row(
                            children: [
                              Text(
                                Localized.of(context).tax,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              16.w.horizontalSpace,
                              ...AvailableTaxTypesEnum.values.map((e) {
                                return Padding(
                                  padding: EdgeInsets.only(right: 8.w),
                                  child: _buildTaxButton(
                                    e.toPercentageString(),
                                    selectedTax,
                                  ),
                                );
                              }).toList(),
                            ],
                          ),
                          24.h.verticalSpace,
                          InputTextField(
                            controller:
                                catalogBloc.extraPriceTextEditingController,
                            focusNode: catalogBloc.extraPriceFocusNode,
                            hintText: Localized.of(context).extra_price,
                            keyboardType: TextInputType.number,
                            label: Localized.of(context).extra_price,
                            withLabel: false,
                          ),
                          24.h.verticalSpace,
                          Row(
                            children: [
                              AppSwitchWidget(
                                isActive: catalogBloc.extraAvailable,
                                switchValueUpdated: (value) => setState(() {
                                  catalogBloc.extraAvailable = value;
                                }),
                              ),
                              12.w.horizontalSpace,
                              Text(
                                Localized.of(context).extra_available,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                          32.h.verticalSpace,
                          Text(
                            Localized.of(context).stock,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Row(
                            children: [
                              Text(
                                Localized.of(context).link_to_datasheet,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              12.w.horizontalSpace,
                              _buildStockButton(
                                text: Localized.of(context).link,
                                onPressed: () {},
                              ),
                              12.w.horizontalSpace,
                              _buildStockButton(
                                text: Localized.of(context).add,
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleSave(
    BuildContext context,
    CatalogBloc catalogBloc,
    String selectedTax,
  ) {
    final name = catalogBloc.extraNameTextEditingController.text.trim();
    final description =
        catalogBloc.extraDesctiptionTextEditingController.text.trim();
    final priceText = catalogBloc.extraPriceTextEditingController.text.trim();

    // Validate required fields
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter extra name')),
      );
      return;
    }

    if (priceText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter extra price')),
      );
      return;
    }

    if (selectedTax.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select tax')),
      );
      return;
    }

    if (widget.categoryId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Category ID is required')),
      );
      return;
    }

    // Parse price
    final price = double.tryParse(priceText);
    if (price == null || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid price')),
      );
      return;
    }

    // Parse tax percentage (remove % sign)
    final taxPercentageStr = selectedTax.replaceAll('%', '');
    final taxPercentage = double.tryParse(taxPercentageStr);
    if (taxPercentage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid tax percentage')),
      );
      return;
    }
    if (widget.extra != null && widget.extra!.id != null) {
      // Update existing extra - only include changed fields
      final input = <String, dynamic>{};

      // Compare and add only changed fields using stored original values
      if (name != (_originalName ?? '')) {
        input['name'] = name;
      }

      if (description != (_originalDescription ?? '')) {
        input['description'] = description.isEmpty ? null : description;
      }

      final priceTaxed = price * (1 + taxPercentage / 100);
      final priceTax = price * taxPercentage / 100;

      // Round to 2 decimal places for comparison to avoid floating point precision issues
      final roundedPriceTaxed = (priceTaxed * 100).round() / 100;
      final roundedPriceTax = (priceTax * 100).round() / 100;
      final roundedOriginalPriceTaxed = _originalPriceTaxed != null
          ? (_originalPriceTaxed! * 100).round() / 100
          : null;
      final roundedOriginalPriceTax = _originalPriceTax != null
          ? (_originalPriceTax! * 100).round() / 100
          : null;

      // Only include if values actually changed
      if (roundedOriginalPriceTaxed != null &&
          roundedPriceTaxed != roundedOriginalPriceTaxed) {
        input['priceTaxed'] = priceTaxed;
      }

      if (roundedOriginalPriceTax != null &&
          roundedPriceTax != roundedOriginalPriceTax) {
        input['priceTax'] = priceTax;
      }

      if (catalogBloc.extraAvailable != (_originalEnabled ?? true)) {
        input['enabled'] = catalogBloc.extraAvailable;
      }

      // Always include categoryId as it's required
      input['categoryId'] = widget.categoryId;

      catalogBloc.add(
        UpdateExtraOrChoiceEvent(
          id: widget.extra!.id!,
          input: input,
        ),
      );
    } else {
      // Create new extra - include all fields
      final priceTaxed = price * (1 + taxPercentage / 100);
      final priceTax = price * taxPercentage / 100;
      final input = {
        'priceTaxed': priceTaxed,
        'priceTax': priceTax,
        'name': name,
        'description': description.isEmpty ? null : description,
        'categoryId': widget.categoryId,
        // 'enabled': catalogBloc.extraAvailable,
      };

      catalogBloc.add(
        CreateItemExtraOrChoiceEvent(
          input: input,
          type: CatalogEntryEnum.EXTRA.name,
        ),
      );
    }
  }

  Widget _buildTaxButton(String percentage, String selectedTax) {
    final isSelected = selectedTax == percentage;
    return GestureDetector(
      onTap: () {
        context.read<CatalogBloc>().add(
              ChangeSelectedTaxEvent(taxValue: percentage),
            );
      },
      child: Container(
        width: 50.w,
        height: 50.h,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.orangeFF6B3F : AppColors.whiteColor,
          border: Border.all(
            color: isSelected ? AppColors.orangeFF6B3F : AppColors.greyDCDCDC,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: Text(
            percentage,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.blackColor,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12.sp,
                ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildStockButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          border: Border.all(
            color: AppColors.blue64748B,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppImages.addImagePath),
            8.w.horizontalSpace,
            Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

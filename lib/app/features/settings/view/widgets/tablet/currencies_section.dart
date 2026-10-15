import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_state.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_event.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/core/widgets/yes_no_button.dart';
import 'package:srp/generated/l10n.dart';

class CurrenciesSection extends StatefulWidget {
  const CurrenciesSection({super.key});

  @override
  State<CurrenciesSection> createState() => _CurrenciesSectionState();
}

class _CurrenciesSectionState extends State<CurrenciesSection> {
  bool isAddingCurrency = false;
  bool isEditingCurrency = false;
  int? editingCurrencyIndex;

  final TextEditingController newCurrencyCodeController =
      TextEditingController();
  final TextEditingController newCurrencyRateValueController =
      TextEditingController();
  final TextEditingController newCurrencyNameController =
      TextEditingController();
  bool newCurrencyIsActive = false;

  final TextEditingController editCurrencyCodeController =
      TextEditingController();
  final TextEditingController editCurrencyRateValueController =
      TextEditingController();
  final TextEditingController editCurrencyNameController =
      TextEditingController();
  bool editCurrencyIsActive = false;

  @override
  void dispose() {
    newCurrencyCodeController.dispose();
    newCurrencyRateValueController.dispose();
    newCurrencyNameController.dispose();
    editCurrencyCodeController.dispose();
    editCurrencyRateValueController.dispose();
    editCurrencyNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GeneralConfigBloc, GeneralConfigState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Localized.of(context).currencies,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.black1C1C1C,
                    fontSize: 14.sp,
                  ),
            ),
            SizedBox(height: 20.h),
            Text(
              Localized.of(context).choose_principal_currency,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.blue64748B,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                  ),
            ),
            SizedBox(height: 12.h),
            Container(
              width: 520.w,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyD0D0D0),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: state.selectedPrincipalCurrency,
                  isExpanded: true,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.blue64748B,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400),
                  items: ['TND', 'EUR', 'USD'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    context.read<GeneralConfigBloc>().add(
                          ChangePrincipalCurrency(currency: newValue!),
                        );
                  },
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              Localized.of(context).display_secondary_currency_question,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.blue64748B,
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                  ),
            ),
            SizedBox(height: 12.h),
            YesNoButtons(
              selectedValue: state.showSecondaryCurrency,
              onChanged: (value) {
                context.read<GeneralConfigBloc>().add(
                      ToggleSecondaryCurrency(showSecondary: value),
                    );
              },
              yesText: Localized.of(context).yes,
              noText: Localized.of(context).no,
            ),
            SizedBox(height: 20.h),
            Text(
              Localized.of(context).rate_type,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Radio<bool>(
                  value: true,
                  groupValue: state.isManualRate,
                  onChanged: (bool? value) {
                    context.read<GeneralConfigBloc>().add(
                          ChangeRateType(isManual: value!),
                        );
                  },
                  activeColor: AppColors.secondaryColor,
                ),
                Text(
                  Localized.of(context).manual,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(width: 20.w),
                Radio<bool>(
                  value: false,
                  backgroundColor: WidgetStateProperty.all(
                    context.read<MainAppBloc>().state.isDarkMode
                        ? AppColors.whiteColor
                        : null,
                  ),
                  groupValue: state.isManualRate,
                  onChanged: (bool? value) {
                    context.read<GeneralConfigBloc>().add(
                          ChangeRateType(isManual: value!),
                        );
                  },
                  activeColor: AppColors.secondaryColor,
                ),
                Text(
                  Localized.of(context).auto,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            SizedBox(height: 20.h),
            DataTableWidget(
              tableActions: [
                Localized.of(context).currency,
                Localized.of(context).conversion_rate,
                Localized.of(context).name,
                Localized.of(context).active,
                Localized.of(context).action
              ],
              columnWidths: const {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(1),
                4: FlexColumnWidth(1),
              },
              items: [
                ...state.currencies.asMap().entries.map((entry) {
                  final index = entry.key;
                  final currency = entry.value;
                  final isEditing =
                      isEditingCurrency && editingCurrencyIndex == index;

                  return TableRow(
                    children: [
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: isEditing
                              ? TextField(
                                  controller: editCurrencyCodeController,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: AppColors.blue64748B,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4.r),
                                      borderSide: const BorderSide(
                                          color: AppColors.greyD0D0D0),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 8.w, vertical: 8.h),
                                  ),
                                )
                              : Text(
                                  currency.code,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: AppColors.blue64748B,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                ),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: isEditing
                              ? _buildEditableConversionRate(
                                  editCurrencyCodeController,
                                  editCurrencyRateValueController)
                              : Text(
                                  currency.rate,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: AppColors.blue64748B,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                ),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: isEditing
                              ? TextField(
                                  controller: editCurrencyNameController,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: AppColors.blue64748B,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(4.r),
                                      borderSide: const BorderSide(
                                          color: AppColors.redDB4437),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: 8.w, vertical: 8.h),
                                  ),
                                )
                              : Text(
                                  currency.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: AppColors.blue64748B,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                ),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Center(
                            child: isEditing
                                ? AppSwitchWidget(
                                    isActive: editCurrencyIsActive,
                                    switchValueUpdated: (value) {
                                      setState(() {
                                        editCurrencyIsActive = value;
                                      });
                                    },
                                  )
                                : AppSwitchWidget(
                                    isActive: currency.isActive,
                                    switchValueUpdated: (value) {
                                      context.read<GeneralConfigBloc>().add(
                                            ToggleCurrency(
                                                index: index, isActive: value),
                                          );
                                    },
                                  ),
                          ),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Center(
                            child: isEditing
                                ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          context.read<GeneralConfigBloc>().add(
                                                UpdateCurrency(
                                                  index: index,
                                                  code:
                                                      editCurrencyCodeController
                                                          .text,
                                                  rate:
                                                      '1 ${editCurrencyCodeController.text} ≈ ${editCurrencyRateValueController.text} TND',
                                                  name:
                                                      editCurrencyNameController
                                                          .text,
                                                  isActive:
                                                      editCurrencyIsActive,
                                                ),
                                              );
                                          setState(() {
                                            isEditingCurrency = false;
                                            editingCurrencyIndex = null;
                                          });
                                        },
                                        icon: Icon(
                                          Icons.check,
                                          color: AppColors.green0B8A00,
                                          size: 20.sp,
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            isEditingCurrency = false;
                                            editingCurrencyIndex = null;
                                          });
                                        },
                                        icon: Icon(
                                          Icons.close,
                                          color: AppColors.redE14D5A,
                                          size: 20.sp,
                                        ),
                                      ),
                                    ],
                                  )
                                : OutlinedButton.icon(
                                    onPressed: () {
                                      setState(() {
                                        isEditingCurrency = true;
                                        editingCurrencyIndex = index;
                                        editCurrencyCodeController.text =
                                            currency.code;
                                        final rateParts =
                                            currency.rate.split('≈');
                                        if (rateParts.length > 1) {
                                          editCurrencyRateValueController.text =
                                              rateParts[1].trim().split(' ')[0];
                                        }
                                        editCurrencyNameController.text =
                                            currency.name;
                                        editCurrencyIsActive =
                                            currency.isActive;
                                      });
                                    },
                                    label: Text(Localized.of(context).edit,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: AppColors.black0A0A0A,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14.sp,
                                            )),
                                    icon: Icon(
                                      Icons.edit_outlined,
                                      size: 14.sp,
                                      color: AppColors.black0A0A0A,
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                          color: AppColors.black0A0A0A),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(4.r),
                                      ),
                                      backgroundColor: AppColors.whiteColor,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),

                // Add new currency row
                if (isAddingCurrency)
                  TableRow(
                    children: [
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: TextField(
                            controller: newCurrencyCodeController,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColors.blue64748B,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.r),
                                borderSide: const BorderSide(
                                    color: AppColors.greyD0D0D0),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 8.h),
                            ),
                          ),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: _buildEditableConversionRate(
                              newCurrencyCodeController,
                              newCurrencyRateValueController),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: TextField(
                            controller: newCurrencyNameController,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColors.blue64748B,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.r),
                                borderSide: const BorderSide(
                                    color: AppColors.greyD0D0D0),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 8.h),
                            ),
                          ),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Center(
                            child: AppSwitchWidget(
                              isActive: newCurrencyIsActive,
                              switchValueUpdated: (value) {
                                setState(() {
                                  newCurrencyIsActive = value;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                      TableCell(
                        child: Padding(
                          padding: EdgeInsets.all(12.r),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    context.read<GeneralConfigBloc>().add(
                                          AddCurrency(
                                            code:
                                                newCurrencyCodeController.text,
                                            rate:
                                                '1 ${newCurrencyCodeController.text} ≈ ${newCurrencyRateValueController.text} TND',
                                            name:
                                                newCurrencyNameController.text,
                                            isActive: newCurrencyIsActive,
                                          ),
                                        );
                                    setState(() {
                                      isAddingCurrency = false;
                                      newCurrencyCodeController.clear();
                                      newCurrencyRateValueController.clear();
                                      newCurrencyNameController.clear();
                                      newCurrencyIsActive = false;
                                    });
                                  },
                                  icon: Icon(
                                    Icons.check,
                                    color: AppColors.green0B8A00,
                                    size: 20.sp,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      isAddingCurrency = false;
                                      newCurrencyCodeController.clear();
                                      newCurrencyRateValueController.clear();
                                      newCurrencyNameController.clear();
                                      newCurrencyIsActive = false;
                                    });
                                  },
                                  icon: Icon(
                                    Icons.close,
                                    color: AppColors.redE14D5A,
                                    size: 20.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
              footer: !isAddingCurrency
                  ? Container(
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
                            onTap: () {
                              setState(() {
                                isAddingCurrency = true;
                              });
                            },
                            child: Container(
                              height: 35.h,
                              width: 35.w,
                              decoration: const BoxDecoration(
                                color: AppColors.black0A0A0A,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.add,
                                color: AppColors.whiteColor,
                                size: 16.sp,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            Localized.of(context).add,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.black0A0A0A,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ],
                      ),
                    )
                  : null,
            ),
          ],
        );
      },
    );
  }

  Widget _buildEditableConversionRate(TextEditingController currencyController,
      TextEditingController rateController) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 40.w,
              child: TextField(
                controller: TextEditingController(text: '1'),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.blue64748B,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: const BorderSide(color: AppColors.greyD0D0D0),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
                ),
                enabled: false,
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              currencyController.text.isNotEmpty
                  ? currencyController.text
                  : 'USD',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.blue64748B,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(width: 4.w),
            Text(
              '≈',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.blue64748B,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: TextField(
                controller: rateController,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.blue64748B,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4.r),
                    borderSide: const BorderSide(color: AppColors.greyD0D0D0),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                ),
              ),
            ),
            SizedBox(width: 4.w),
            Text(
              'TND',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.blue64748B,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ],
    );
  }
}

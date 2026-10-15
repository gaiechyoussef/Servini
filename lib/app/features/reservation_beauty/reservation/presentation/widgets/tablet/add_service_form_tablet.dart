import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/validator.dart';
import 'package:srp/core/widgets/country_phone_input.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AddServiceFormTabletEst extends StatefulWidget {
  const AddServiceFormTabletEst({
    super.key,
    required this.addBookBloc,
    required this.paymentMethods,
    required this.selectedPaymentMethod,
    required this.selectedBeautyServiceNumber,
    required this.onServiceNumberChanged,
    required this.onPaymentMethodChanged,
  });

  final AddBookBloc addBookBloc;
  final List<String> paymentMethods;
  final String selectedPaymentMethod;
  final String? selectedBeautyServiceNumber;
  final ValueChanged<String?> onServiceNumberChanged;
  final ValueChanged<String> onPaymentMethodChanged;

  @override
  State<AddServiceFormTabletEst> createState() =>
      _AddServiceFormTabletEstState();
}

class _AddServiceFormTabletEstState extends State<AddServiceFormTabletEst> {
  AddBookBloc get _bloc => widget.addBookBloc;

  bool get _showBankTransferField =>
      widget.selectedPaymentMethod == Localized.of(context).bank_transfer;

  Widget _buildServiceRow(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (index > 0) 24.h.verticalSpace,
        Text(
          "${Localized.of(context).service} ${index + 1}",
          style: Theme.of(context).textTheme.displayMedium,
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              flex: 2,
              child: InputDropdownField(
                value: _bloc.beautyServices[index].selectedService,
                items: _bloc.beautyServiceList.map((String service) {
                  return DropdownMenuItem<String>(
                    value: service,
                    child: Text(service),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _bloc.beautyServices[index].selectedService = newValue;
                  });
                },
                label: Localized.of(context).pick_service,
                hintText: _bloc.beautyServiceList[0],
              ),
            ),
            16.w.horizontalSpace,
            Expanded(
              flex: 1,
              child: InputDropdownField(
                value: _bloc.beautyServices[index].selectedStaff,
                items: _bloc.beautyStaffList.map((String staff) {
                  return DropdownMenuItem<String>(
                    value: staff,
                    child: Text(staff),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _bloc.beautyServices[index].selectedStaff = newValue;
                  });
                },
                label: Localized.of(context).choose_staff,
                hintText: _bloc.beautyStaffList[0],
              ),
            ),
            16.w.horizontalSpace,
            Expanded(
              flex: 1,
              child: InputDropdownField(
                value: _bloc.beautyServices[index].selectedExtra,
                items: _bloc.beautyExtraList.map((String extra) {
                  return DropdownMenuItem<String>(
                    value: extra,
                    child: Text(extra),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _bloc.beautyServices[index].selectedExtra = newValue;
                  });
                },
                label: Localized.of(context).select_extras,
                hintText: _bloc.beautyExtraList[0],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _handleDateTap() async {
    await CustomDatePickerDialog.show(
      context: context,
      onDateSelected: (date) {
        setState(() {
          _bloc.dateController.text = DateFormat('dd/MM/yyyy').format(date);
        });
      },
      initialDate: _bloc.dateController.text.isNotEmpty
          ? DateFormat('dd/MM/yyyy').parse(_bloc.dateController.text)
          : DateTime.now(),
    );
  }

  Future<void> _handleTimeTap() async {
    final picked = await showTimePickerWidget(context);
    if (picked != null && mounted) {
      setState(() {
        _bloc.timeController.text = _bloc.formatTimeOfDay(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InputTextField(
                    controller: _bloc.firstNameTextEditingController,
                    focusNode: _bloc.firstNameFocusNode,
                    hintText: Localized.of(context).name,
                    validator: (value) => validateName(context, value),
                    keyboardType: TextInputType.text,
                    label: Localized.of(context).client_name,
                  ),
                  16.h.verticalSpace,
                  InputDropdownField(
                    value: widget.selectedBeautyServiceNumber,
                    items: _bloc.beautyNumberOfService
                        .map((String tableNumber) {
                      return DropdownMenuItem<String>(
                        value: tableNumber,
                        child: Text(tableNumber),
                      );
                    }).toList(),
                    onChanged: widget.onServiceNumberChanged,
                    label: Localized.of(context).service_number,
                    hintText: _bloc.beautyNumberOfService[0],
                  ),
                  16.h.verticalSpace,
                  InputTextField(
                    keyboardType: TextInputType.datetime,
                    controller: _bloc.dateController,
                    focusNode: FocusNode(),
                    hintText: Localized.of(context).pick_date,
                    label: Localized.of(context).pick_date,
                    textInputAction: TextInputAction.next,
                    readOnly: true,
                    suffixIcon: const ThemedSvg(AppImages.calendarIcon),
                    onTap: _handleDateTap,
                  ),
                ],
              ),
            ),
            24.h.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CountryPhoneInput(
                    validator: (value) =>
                        validatePhoneNumber(value, _bloc.countryCode),
                    phoneController: _bloc.phoneNumber1Controller,
                    label: Localized.of(context).phone_number,
                    hintText: Localized.of(context).phone_number,
                  ),
                  16.h.verticalSpace,
                  InputDropdownField(
                    value: _bloc.selectedBeautyTypeService,
                    items:
                        _bloc.beautyTypeOfService.map((String typeService) {
                      return DropdownMenuItem<String>(
                        value: typeService,
                        child: Text(typeService),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _bloc.selectedBeautyTypeService =
                            newValue ?? _bloc.selectedBeautyTypeService;
                      });
                    },
                    label: Localized.of(context).type_of_service,
                    hintText: _bloc.beautyTypeOfService[0],
                  ),
                  16.h.verticalSpace,
                  InputTextField(
                    controller: _bloc.timeController,
                    focusNode: _bloc.timeFocusNode,
                    label: Localized.of(context).pick_time,
                    hintText: Localized.of(context).pick_time,
                    keyboardType: TextInputType.datetime,
                    readOnly: true,
                    suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
                    onTap: _handleTimeTap,
                  ),
                ],
              ),
            ),
          ],
        ),
        24.h.verticalSpace,
        ...List.generate(
          _bloc.beautyServices.length,
          (index) => _buildServiceRow(index),
        ),
        24.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                controller: _bloc.specialRequestController,
                focusNode: _bloc.specialRequestFocusNode,
                hintText: Localized.of(context).add_a_special_request,
                keyboardType: TextInputType.text,
                label: Localized.of(context).add_a_special_request,
                maxLines: 3,
              ),
            ),
            24.h.horizontalSpace,
            Expanded(
              child: InputTextField(
                controller: _bloc.internalNoteController,
                focusNode: _bloc.internalNoteFocusNode,
                hintText: Localized.of(context).add_internal_note,
                keyboardType: TextInputType.text,
                label: Localized.of(context).add_internal_note,
                maxLines: 3,
              ),
            ),
          ],
        ),
        24.h.verticalSpace,
        Text(
          Localized.of(context).payment_information,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        16.h.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              children: [
                Text(
                  Localized.of(context).total,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                8.h.verticalSpace,
                Text(
                  "1000 DT",
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
            40.w.horizontalSpace,
            Column(
              children: [
                Text(
                  Localized.of(context).avance,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                8.h.verticalSpace,
                Text(
                  "200 DT",
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
            40.w.horizontalSpace,
            Column(
              children: [
                Text(
                  Localized.of(context).rest,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                8.h.verticalSpace,
                Text(
                  "800 DT",
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ],
            ),
          ],
        ),
        24.h.verticalSpace,
        Text(
          Localized.of(context).pay_advance_with,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        16.h.verticalSpace,
        Row(
          children: [
            ...widget.paymentMethods.map((method) {
              final bool isSelected = widget.selectedPaymentMethod == method;
              final bool isLast = method == widget.paymentMethods.last;
              return Padding(
                padding: EdgeInsets.only(right: isLast ? 0 : 20.w),
                child: GestureDetector(
                  onTap: () => widget.onPaymentMethodChanged(method),
                  child: RadioOptionWidget(
                    option: method,
                    initiallySelected: isSelected,
                    onChanged: (selected) {
                      if (selected) {
                        widget.onPaymentMethodChanged(method);
                      }
                    },
                  ),
                ),
              );
            }),
            const Spacer(),
          ],
        ),
        if (_showBankTransferField) ...[
          16.h.verticalSpace,
          SizedBox(
            width: 300.w,
            child: InputTextField(
              controller: _bloc.bankTransferController,
              focusNode: _bloc.bankTransferFocusNode,
              hintText: Localized.of(context).enter_bank_transfer,
              keyboardType: TextInputType.text,
              label: Localized.of(context).enter_bank_transfer,
            ),
          ),
        ],
        24.h.verticalSpace,
      ],
    );
  }
}


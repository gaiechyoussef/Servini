import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/validator.dart';
import 'package:srp/core/widgets/country_phone_input.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:intl/intl.dart';

class AddServiceFormMobileEst extends StatefulWidget {
  const AddServiceFormMobileEst({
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
  State<AddServiceFormMobileEst> createState() =>
      _AddServiceFormMobileEstState();
}

class _AddServiceFormMobileEstState extends State<AddServiceFormMobileEst> {
  AddBookBloc get _bloc => widget.addBookBloc;

  bool get _showBankTransferField =>
      widget.selectedPaymentMethod == Localized.of(context).bank_transfer;

  Widget _buildServiceCard(int index) {
    final service = _bloc.beautyServices[index];
    return Padding(
      padding: AppPaddings.allOffsetSmallPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${Localized.of(context).service} ${index + 1}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          12.h.verticalSpace,
          InputDropdownField<String>(
            value: service.selectedService,
            items: _bloc.beautyServiceList.map((String serviceName) {
              return DropdownMenuItem<String>(
                value: serviceName,
                child: Text(serviceName),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                service.selectedService = newValue;
              });
            },
            label: Localized.of(context).pick_service,
            hintText: _bloc.beautyServiceList.first,
          ),
          12.h.verticalSpace,
          Row(
            children: [
              Expanded(
                child: InputDropdownField<String>(
                  value: service.selectedStaff,
                  items: _bloc.beautyStaffList.map((String staff) {
                    return DropdownMenuItem<String>(
                      value: staff,
                      child: Text(staff),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      service.selectedStaff = newValue;
                    });
                  },
                  label: Localized.of(context).choose_staff,
                  hintText: _bloc.beautyStaffList.first,
                ),
              ),
              12.w.horizontalSpace,
              Expanded(
                child: InputDropdownField<String>(
                  value: service.selectedExtra,
                  items: _bloc.beautyExtraList.map((String extra) {
                    return DropdownMenuItem<String>(
                      value: extra,
                      child: Text(extra),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      service.selectedExtra = newValue;
                    });
                  },
                  label: Localized.of(context).select_extras,
                  hintText: _bloc.beautyExtraList.first,
                ),
              ),
            ],
          ),
        ],
      ),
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
        12.verticalSpace,
        InputTextField(
          controller: _bloc.firstNameTextEditingController,
          focusNode: _bloc.firstNameFocusNode,
          hintText: Localized.of(context).name,
          validator: (value) => validateName(context, value),
          keyboardType: TextInputType.text,
          label: Localized.of(context).client_name,
        ),
        16.h.verticalSpace,
        CountryPhoneInput(
          validator: (value) => validatePhoneNumber(value, _bloc.countryCode),
          phoneController: _bloc.phoneNumber1Controller,
          label: Localized.of(context).phone_number,
          hintText: Localized.of(context).phone_number,
        ),
        16.h.verticalSpace,
        InputDropdownField<String>(
          value: widget.selectedBeautyServiceNumber,
          items: _bloc.beautyNumberOfService.map((String serviceCount) {
            return DropdownMenuItem<String>(
              value: serviceCount,
              child: Text(serviceCount),
            );
          }).toList(),
          onChanged: widget.onServiceNumberChanged,
          label: Localized.of(context).service_number,
          hintText: Localized.of(context).service_number,
        ),
        16.h.verticalSpace,
        ...List.generate(
          _bloc.beautyServices.length,
          (index) => _buildServiceCard(index),
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InputTextField(
                    keyboardType: TextInputType.datetime,
                    controller: _bloc.dateController,
                    focusNode: FocusNode(),
                    hintText: Localized.of(context).date,
                    label: Localized.of(context).pick_date,
                    textInputAction: TextInputAction.next,
                    readOnly: true,
                    suffixIcon: const ThemedSvg(AppImages.calendarIcon),
                    onTap: _handleDateTap,
                  ),
                ],
              ),
            ),
            16.w.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InputTextField(
                    controller: _bloc.timeController,
                    focusNode: _bloc.timeFocusNode,
                    label: Localized.of(context).pick_time,
                    hintText: Localized.of(context).time,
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
        16.h.verticalSpace,
        InputTextField(
          controller: _bloc.specialRequestController,
          focusNode: _bloc.specialRequestFocusNode,
          hintText: Localized.of(context).add_a_special_request,
          keyboardType: TextInputType.text,
          label: Localized.of(context).add_a_special_request,
          maxLines: 3,
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: _bloc.internalNoteController,
          focusNode: _bloc.internalNoteFocusNode,
          hintText: Localized.of(context).add_internal_note,
          keyboardType: TextInputType.text,
          label: Localized.of(context).add_internal_note,
          maxLines: 3,
        ),
        12.h.verticalSpace,
        InputDropdownField<String>(
          value: _bloc.selectedBeautyTypeService,
          items: _bloc.beautyTypeOfService.map((String type) {
            return DropdownMenuItem<String>(
              value: type,
              child: Text(type),
            );
          }).toList(),
          onChanged: (String? newValue) {
            setState(() {
              _bloc.selectedBeautyTypeService =
                  newValue ?? _bloc.selectedBeautyTypeService;
            });
          },
          label: Localized.of(context).type_of_service,
          hintText: _bloc.beautyTypeOfService.first,
        ),
        16.h.verticalSpace,
        Text(
          Localized.of(context).payment_information,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    Localized.of(context).total,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  8.h.verticalSpace,
                  Text(
                    '1000 DT',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ],
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    Localized.of(context).avance,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  8.h.verticalSpace,
                  Text(
                    '200 DT',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ],
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    Localized.of(context).rest,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  8.h.verticalSpace,
                  Text(
                    '800 DT',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        Text(
          Localized.of(context).pay_advance_with,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        16.h.verticalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: widget.paymentMethods.map((method) {
            final bool isSelected = widget.selectedPaymentMethod == method;
            final double bottomPadding =
                method == widget.paymentMethods.last ? 0 : 8.h;

            return Padding(
              padding: EdgeInsets.only(bottom: bottomPadding),
              child: RadioOptionWidget(
                option: method,
                initiallySelected: isSelected,
                onChanged: (selected) {
                  if (selected) {
                    widget.onPaymentMethodChanged(method);
                  }
                },
              ),
            );
          }).toList(),
        ),
        if (_showBankTransferField) ...[
          16.h.verticalSpace,
          InputTextField(
            controller: _bloc.bankTransferController,
            focusNode: _bloc.bankTransferFocusNode,
            hintText: Localized.of(context).enter_bank_transfer,
            keyboardType: TextInputType.text,
            label: Localized.of(context).enter_bank_transfer,
          ),
        ],
        16.h.verticalSpace,
      ],
    );
  }
}

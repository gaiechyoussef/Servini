import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/validator.dart';
import 'package:srp/core/widgets/country_phone_input.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AddPackFormMobileEst extends StatelessWidget {
  const AddPackFormMobileEst({
    super.key,
    required this.addBookBloc,
    required this.paymentMethods,
    required this.selectedPack,
    required this.selectedTypeService,
    required this.selectedExtra,
    required this.selectedPaymentMethod,
    required this.onPackChanged,
    required this.onTypeServiceChanged,
    required this.onExtraChanged,
    required this.onPaymentMethodChanged,
    required this.onDateTap,
    required this.onTimeTap,
  });

  final AddBookBloc addBookBloc;
  final List<String> paymentMethods;
  final String? selectedPack;
  final String? selectedTypeService;
  final String? selectedExtra;
  final String selectedPaymentMethod;
  final ValueChanged<String?> onPackChanged;
  final ValueChanged<String?> onTypeServiceChanged;
  final ValueChanged<String?> onExtraChanged;
  final ValueChanged<String> onPaymentMethodChanged;
  final Future<void> Function() onDateTap;
  final Future<void> Function() onTimeTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        12.verticalSpace,
        InputTextField(
          controller: addBookBloc.firstNameTextEditingController,
          focusNode: addBookBloc.firstNameFocusNode,
          hintText: Localized.of(context).name,
          keyboardType: TextInputType.text,
          label: Localized.of(context).client_name,
          validator: (value) => validateName(context, value),
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: addBookBloc.cinController,
          focusNode: addBookBloc.cinFocusNode,
          hintText: Localized.of(context).cin_number,
          keyboardType: TextInputType.number,
          label: Localized.of(context).cin,
        ),
        16.h.verticalSpace,
        CountryPhoneInput(
          validator: (value) =>
              validatePhoneNumber(value, addBookBloc.countryCode),
          phoneController: addBookBloc.phoneNumber1Controller,
          label: Localized.of(context).phone_number_1,
          hintText: Localized.of(context).phone_number,
        ),
        16.h.verticalSpace,
        CountryPhoneInput(
          validator: (value) =>
              validatePhoneNumber(value, addBookBloc.countryCode),
          phoneController: addBookBloc.phoneNumber2Controller,
          label: Localized.of(context).phone_number_2,
          hintText: Localized.of(context).phone_number,
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: addBookBloc.addressController,
          focusNode: addBookBloc.addressFocusNode,
          hintText: Localized.of(context).address,
          keyboardType: TextInputType.streetAddress,
          label: Localized.of(context).address,
        ),
        16.h.verticalSpace,
        InputTextField(
          validator: (value) => validateEmail(context, value?.trim()),
          controller: addBookBloc.emailController,
          focusNode: addBookBloc.emailFocusNode,
          hintText: Localized.of(context).email,
          keyboardType: TextInputType.emailAddress,
          label: Localized.of(context).email,
        ),
        16.h.verticalSpace,
        InputDropdownField<String>(
          value: selectedPack,
          items: addBookBloc.packList.map((String pack) {
            return DropdownMenuItem<String>(
              value: pack,
              child: Text(pack),
            );
          }).toList(),
          onChanged: onPackChanged,
          label: Localized.of(context).pack,
          hintText: addBookBloc.packList.first,
        ),
        8.h.verticalSpace,
        Text(
          'Pack wtia / Gold include : ...',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                keyboardType: TextInputType.datetime,
                controller: addBookBloc.dateController,
                focusNode: addBookBloc.dateFocusNode,
                hintText: Localized.of(context).date,
                label: Localized.of(context).pick_date,
                textInputAction: TextInputAction.next,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.calendarIcon),
                onTap: onDateTap,
              ),
            ),
            16.w.horizontalSpace,
            Expanded(
              child: InputTextField(
                controller: addBookBloc.timeController,
                focusNode: addBookBloc.timeFocusNode,
                label: Localized.of(context).pick_time,
                hintText: Localized.of(context).time,
                keyboardType: TextInputType.datetime,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
                onTap: onTimeTap,
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputDropdownField<String>(
                value: selectedTypeService,
                items: addBookBloc.typeOfService.map((String type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: onTypeServiceChanged,
                label: Localized.of(context).type_of_service,
                hintText: addBookBloc.typeOfService.first,
              ),
            ),
            16.w.horizontalSpace,
            Expanded(
              child: InputDropdownField<String>(
                value: selectedExtra,
                items: addBookBloc.extraList.map((String extra) {
                  return DropdownMenuItem<String>(
                    value: extra,
                    child: Text(extra),
                  );
                }).toList(),
                onChanged: onExtraChanged,
                label: Localized.of(context).extra,
                hintText: addBookBloc.extraList.first,
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: addBookBloc.specialRequestController,
          focusNode: addBookBloc.specialRequestFocusNode,
          hintText: Localized.of(context).add_a_special_request,
          keyboardType: TextInputType.multiline,
          label: Localized.of(context).add_a_special_request,
          maxLines: 3,
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: addBookBloc.internalNoteController,
          focusNode: addBookBloc.internalNoteFocusNode,
          hintText: Localized.of(context).add_internal_note,
          keyboardType: TextInputType.multiline,
          label: Localized.of(context).add_internal_note,
          maxLines: 3,
        ),
        24.h.verticalSpace,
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
        24.h.verticalSpace,
        Text(
          Localized.of(context).pay_advance_with,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        16.h.verticalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: paymentMethods.map((method) {
            final bool isSelected = selectedPaymentMethod == method;
            final double bottomPadding =
                method == paymentMethods.last ? 0 : 8.h;
            return Padding(
              padding: EdgeInsets.only(bottom: bottomPadding),
              child: RadioOptionWidget(
                option: method,
                initiallySelected: isSelected,
                onChanged: (selected) {
                  if (selected) {
                    onPaymentMethodChanged(method);
                  }
                },
              ),
            );
          }).toList(),
        ),
        if (selectedPaymentMethod == Localized.of(context).bank_transfer) ...[
          16.h.verticalSpace,
          InputTextField(
            controller: addBookBloc.bankTransferController,
            focusNode: addBookBloc.bankTransferFocusNode,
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

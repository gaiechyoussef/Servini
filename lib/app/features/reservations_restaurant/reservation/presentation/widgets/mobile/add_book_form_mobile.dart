import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/blocs/add_book_bloc/add_book_bloc.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/drowdown_field.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/radio_option_widget.dart';

import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/validator.dart';
import 'package:srp/core/widgets/widgets.dart';
import 'package:srp/generated/l10n.dart';

class AddBookFormMobile extends StatelessWidget {
  final AddBookBloc addBookBloc;
  final List<String> tableNumbers;
  final List<String> listOccasionReservation;
  final String selectedTableNumber;
  final String selectedOccasion;
  final String selectedNumberOfGuests;
  final String selectedConsumerProfile;
  final String selectedArea;
  final String countryCode;
  final Future<void> Function() onDateTap;
  final Future<void> Function() onTimeTap;

  const AddBookFormMobile({
    super.key,
    required this.addBookBloc,
    required this.tableNumbers,
    required this.listOccasionReservation,
    required this.selectedTableNumber,
    required this.selectedOccasion,
    required this.selectedNumberOfGuests,
    required this.selectedConsumerProfile,
    required this.selectedArea,
    required this.countryCode,
    required this.onDateTap,
    required this.onTimeTap,
  });

  @override
  Widget build(BuildContext context) {
    final bloc = addBookBloc;
    final guestNumbers = List.generate(10, (index) => '${index + 1}');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InputTextField(
          controller: bloc.firstNameTextEditingController,
          focusNode: bloc.firstNameFocusNode,
          hintText: Localized.of(context).name,
          validator: (value) => validateName(context, value),
          keyboardType: TextInputType.text,
          label: Localized.of(context).client_name,
          onChanged: (value) => bloc.add(FirstNameChanged(value)),
        ),
        16.h.verticalSpace,
        CountryPhoneInput(
          validator: (value) => validatePhoneNumber(value, countryCode),
          phoneController: bloc.phoneController,
          label: Localized.of(context).phone_number,
          hintText: Localized.of(context).phone_number,
        ),
        16.h.verticalSpace,
        Row(
          children: [
            Expanded(
              child: InputTextField(
                keyboardType: TextInputType.datetime,
                controller: bloc.dateController,
                focusNode: bloc.dateFocusNode,
                hintText: Localized.of(context).date,
                label: Localized.of(context).pick_date,
                textInputAction: TextInputAction.next,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.calendarIcon),
                onTap: onDateTap,
              ),
            ),
            8.w.horizontalSpace,
            Expanded(
              child: InputTextField(
                controller: bloc.timeController,
                focusNode: bloc.timeFocusNode,
                hintText: Localized.of(context).time,
                label: Localized.of(context).pick_time,
                keyboardType: TextInputType.datetime,
                readOnly: true,
                suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
                onTap: onTimeTap,
              ),
            ),
          ],
        ),
        16.h.verticalSpace,
        InputDropdownField(
          value: selectedTableNumber,
          items: tableNumbers.map((String tableNumber) {
            return DropdownMenuItem<String>(
              value: tableNumber,
              child: Text(tableNumber),
            );
          }).toList(),
          onChanged: (String? newValue) =>
              bloc.add(TableNumberChanged(newValue)),
          label: Localized.of(context).table_number,
          hintText: Localized.of(context).tables,
        ),
        16.h.verticalSpace,
        InputDropdownField(
          value: selectedNumberOfGuests,
          items: guestNumbers.map((String guestCount) {
            return DropdownMenuItem<String>(
              value: guestCount,
              child: Text(guestCount),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue == null) return;
            bloc.add(NumberOfGuestsChanged(newValue));
          },
          label: Localized.of(context).number_of_guests,
          hintText: Localized.of(context).number_of_guests,
        ),
        16.verticalSpace,
        InputDropdownField(
          value: selectedOccasion,
          items: listOccasionReservation.map((String occasionReservation) {
            return DropdownMenuItem<String>(
              value: occasionReservation,
              child: Text(occasionReservation),
            );
          }).toList(),
          onChanged: (String? newValue) =>
              bloc.add(OccasionReservationChanged(newValue)),
          label: Localized.of(context).select_an_occasion,
          hintText: Localized.of(context).select_an_occasion,
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.specialRequestController,
          focusNode: bloc.specialRequestFocusNode,
          hintText: Localized.of(context).add_a_special_request,
          keyboardType: TextInputType.multiline,
          label: Localized.of(context).add_a_special_request,
          textInputAction: TextInputAction.newline,
          minLines: 3,
          maxLines: 5,
          onChanged: (value) => bloc.add(SpecialRequestChanged(value)),
        ),
        24.verticalSpace,
        Text(
          Localized.of(context).consumer_profile,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        12.h.verticalSpace,
        CustomRadioGroup(
          groupValue: selectedConsumerProfile,
          options: [
            Localized.of(context).without_alcohol,
            Localized.of(context).with_alcohol,
            Localized.of(context).moderate,
          ],
          onChanged: (value) {
            if (value == null) return;
            bloc.add(ConsumerProfileChanged(value));
          },
        ),
        24.h.verticalSpace,
        Text(
          Localized.of(context).select_area,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        12.h.verticalSpace,
        CustomRadioGroup(
          groupValue: selectedArea,
          options: [
            Localized.of(context).main_room,
            Localized.of(context).open_space,
          ],
          onChanged: (value) => bloc.add(AreaChanged(value)),
        ),
        32.h.verticalSpace,
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/custom_date_picker_dialog.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/drowdown_field.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/time_picker_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/validator.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AdvancedFeatureSpecialEventSection extends StatelessWidget {
  const AdvancedFeatureSpecialEventSection({
    super.key,
    required this.bloc,
    required this.selectTypeEvent,
    required this.typeEvent,
    required this.formatTimeOfDay,
    required this.onTypeEventChanged,
  });

  final AdvancedFeatureBloc bloc;
  final String selectTypeEvent;
  final List<String> typeEvent;
  final String Function(TimeOfDay) formatTimeOfDay;
  final ValueChanged<String> onTypeEventChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(
          color: AppColors.greyD0D0D0,
          thickness: 1,
        ),
        20.h.verticalSpace,
        InputTextField(
          controller: bloc.firstNameTextEditingController,
          focusNode: bloc.firstNameFocusNode,
          hintText: Localized.of(context).event_name,
          validator: (value) => validateName(context, value),
          keyboardType: TextInputType.text,
          label: Localized.of(context).event_name,
        ),
        16.h.verticalSpace,
        InputDropdownField(
          value: selectTypeEvent,
          items: typeEvent.map((String typeEvent) {
            return DropdownMenuItem<String>(
              value: typeEvent,
              child: Text(typeEvent),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              onTypeEventChanged(newValue);
            }
          },
          label: Localized.of(context).event_type,
          hintText: Localized.of(context).event_type,
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.timeController,
          focusNode: bloc.timeFocusNode,
          label: Localized.of(context).event_time,
          hintText: Localized.of(context).event_time,
          keyboardType: TextInputType.datetime,
          readOnly: true,
          suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
          onTap: () async {
            final picked = await showTimePickerWidget(context);
            if (picked != null) {
              bloc.timeController.text = formatTimeOfDay(picked);
            }
          },
        ),
        16.h.verticalSpace,
        InputTextField(
          keyboardType: TextInputType.datetime,
          controller: bloc.dateController,
          focusNode: bloc.dateFocusNode,
          hintText: Localized.of(context).event_date,
          label: Localized.of(context).event_date,
          textInputAction: TextInputAction.next,
          readOnly: true,
          suffixIcon: const ThemedSvg(AppImages.calendarIcon),
          onTap: () {
            CustomDatePickerDialog.show(
              context: context,
              onDateSelected: (date) {
                bloc.dateController.text =
                    DateFormat('dd-MM-yyyy').format(date);
              },
              initialDate: bloc.dateController.text.isNotEmpty
                  ? DateFormat('dd-MM-yyyy').parse(bloc.dateController.text)
                  : DateTime.now(),
            );
          },
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.priceEventController,
          focusNode: bloc.priceEventFocusNode,
          hintText: Localized.of(context).price_event_passe,
          keyboardType: TextInputType.number,
          label: Localized.of(context).price_event,
        ),
        16.h.verticalSpace,
        InputTextField(
          controller: bloc.consumableValueController,
          focusNode: bloc.consumableValueFocusNode,
          hintText: Localized.of(context).consumable_value,
          keyboardType: TextInputType.number,
          label: Localized.of(context).consumable_value,
        ),
        20.h.verticalSpace,
      ],
    );
  }
}

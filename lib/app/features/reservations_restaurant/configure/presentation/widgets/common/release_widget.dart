import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/time_picker_widget.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

import 'package:srp/core/widgets/date_picker_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:intl/intl.dart';
import 'package:srp/generated/l10n.dart';

class ReleaseWidget extends StatelessWidget {
  final TextEditingController dateController;
  final FocusNode timeFocusNode = FocusNode();
  final TextEditingController? timeEventController;
  final TextEditingController? priceController;
  final ValueChanged<String>? onDateChanged;
  final ValueChanged<String>? onTimeChanged;
  final ValueChanged<String>? onPriceChanged;
  final VoidCallback? onRemove;
  final String label;
  final DateTime? initialDate;
  final FocusNode priceEventFocusNode = FocusNode();

  ReleaseWidget({
    super.key,
    required this.label,
    required this.dateController,
    this.timeEventController,
    this.priceController,
    this.onDateChanged,
    this.onTimeChanged,
    this.onPriceChanged,
    this.onRemove,
    this.initialDate,
  });

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        16.w.horizontalSpace,
        Expanded(
          flex: 2,
          child: InputTextField(
            controller: dateController,
            hintText: Localized.of(context).date,
            label: '',
            textInputAction: TextInputAction.next,
            readOnly: true,
            suffixIcon: const ThemedSvg(AppImages.calendarIcon),
            onTap: () {
              _showDatePickerDialog(context);
            },
            focusNode: timeFocusNode,
            keyboardType: TextInputType.datetime,
          ),
        ),
        16.w.horizontalSpace,
        Expanded(
          flex: 2,
          child: InputTextField(
            controller: timeEventController!,
            focusNode: FocusNode(),
            label: '',
            hintText: Localized.of(context).time,
            keyboardType: TextInputType.datetime,
            readOnly: true,
            suffixIcon: const ThemedSvg(AppImages.waitListIconPath),
            onTap: () async {
              final picked = await showTimePickerWidget(context);
              if (picked != null) {
                timeEventController!.text = _formatTimeOfDay(picked);
                onTimeChanged?.call(timeEventController!.text);
              }
            },
          ),
        ),
        16.w.horizontalSpace,
        Expanded(
          flex: 2,
          child: InputTextField(
            controller: priceController!,
            hintText: Localized.of(context).price,
            label: '',
            keyboardType: TextInputType.number,
            focusNode: priceEventFocusNode,
            validator: (value) => validatePrice(context, value),
            onChanged: onPriceChanged,
          ),
        ),
        if (onRemove != null) ...[
          16.w.horizontalSpace,
          GestureDetector(
            onTap: onRemove,
            child: Container(
              padding: AppPaddings.allOffsetSmallPadding,
              decoration: const BoxDecoration(
                color: AppColors.orangeFF6B3F,
                borderRadius: AppBorderRadius.smallBorderRadius,
              ),
              child: Icon(
                Icons.delete,
                color: AppColors.whiteColor,
                size: 20.w,
              ),
            ),
          ),
        ],
      ],
    );
  }

  void _showDatePickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.transparentColor,
          insetPadding: AppPaddings.allOffsetMediumPadding,
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxWidth: 500.w,
              maxHeight: 600.h,
            ),
            child: BirthDateCalendar(
              onDateSelected: (DateTime selectedDate) {
                dateController.text =
                    DateFormat('dd-MM-yyyy').format(selectedDate);

                Navigator.of(context).pop();

                onDateChanged?.call(dateController.text);
              },
              firstDate: DateTime(1940, 1, 1),
              lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
              initialDate: initialDate ?? DateTime.now(),
            ),
          ),
        );
      },
    );
  }

  static String? validatePrice(BuildContext context, String? value) {
    if (value == null || value.isEmpty) {
      return Localized.of(context).please_enter_a_price;
    }

    final price = double.tryParse(value.replaceAll(',', '.'));
    if (price == null) {
      return Localized.of(context).please_enter_a_valid_price;
    }

    if (price < 0) {
      return Localized.of(context).the_price_cannot_be_negative;
    }

    return null;
  }
}

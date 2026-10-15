import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsDateSectionTablet extends StatelessWidget {
  const GeneralSettingsDateSectionTablet({
    super.key,
    required this.isEnabled,
    required this.selectedDateOption,
    required this.shouldShowCalendar,
    required this.startDate,
    required this.endDate,
    required this.dateRangeKey,
    required this.onOptionSelected,
    required this.onSelectCustomDate,
    required this.onDateRangeSelected,
  });

  final bool isEnabled;
  final String? selectedDateOption;
  final bool shouldShowCalendar;
  final DateTime? startDate;
  final DateTime? endDate;
  final Key dateRangeKey;
  final ValueChanged<String> onOptionSelected;
  final VoidCallback onSelectCustomDate;
  final void Function(DateTime?, DateTime?)? onDateRangeSelected;

  @override
  Widget build(BuildContext context) {
    final selected = selectedDateOption ?? 'all';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).reservation_lead_time,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        16.h.verticalSpace,
        Wrap(
          children: [
            DateOptionWidget(
              option: 'All',
              isSelected: selected == 'all',
              onTap: () => onOptionSelected('all'),
            ),
            12.w.horizontalSpace,
            DateOptionWidget(
              option: 'D',
              isSelected: selected == 'D',
              onTap: () => onOptionSelected('D'),
            ),
            12.w.horizontalSpace,
            DateOptionWidget(
              option: 'W',
              isSelected: selected == 'W',
              onTap: () => onOptionSelected('W'),
            ),
            12.w.horizontalSpace,
            DateOptionWidget(
              option: '2W',
              isSelected: selected == '2W',
              onTap: () => onOptionSelected('2W'),
            ),
            12.w.horizontalSpace,
            DateOptionWidget(
              option: 'M',
              isSelected: selected == 'M',
              onTap: () => onOptionSelected('M'),
            ),
            12.w.horizontalSpace,
            CustomDateOptionWidget(
              isSelected: selected == 'custom',
              onTap: onSelectCustomDate,
            ),
          ],
        ),
        if (shouldShowCalendar) ...[
          16.h.verticalSpace,
          Container(
            width: 400.w,
            padding: AppPaddings.allOffsetMediumPadding,
            child: DateRange(
              key: dateRangeKey,
              initialStartDate: startDate,
              initialEndDate: endDate,
              onDateRangeSelected: isEnabled ? onDateRangeSelected : null,
            ),
          ),
        ],
      ],
    );
  }
}

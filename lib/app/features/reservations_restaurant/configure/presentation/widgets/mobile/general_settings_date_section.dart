import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsDateSection extends StatelessWidget {
  const GeneralSettingsDateSection({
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).reservation_lead_time,
          style: Theme.of(context)
              .textTheme
              .displayMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        22.h.verticalSpace,
        _buildDateOptions(context),
        if (shouldShowCalendar) ...[
          20.h.verticalSpace,
          Container(
            width: double.infinity,
            padding: AppPaddings.allOffsetSmallPadding,
            child: DateRange(
              key: dateRangeKey,
              initialStartDate: startDate,
              initialEndDate: endDate,
              onDateRangeSelected: isEnabled ? onDateRangeSelected : null,
            ),
          ),
        ],
        22.h.verticalSpace,
        const Divider(
          color: AppColors.greyD0D0D0,
          thickness: 1,
        ),
        20.h.verticalSpace,
      ],
    );
  }

  Widget _buildDateOptions(BuildContext context) {
    final selected = selectedDateOption ?? 'all';
    return Wrap(
      spacing: 12.w,
      runSpacing: 12.h,
      children: [
        DateOptionWidget(
          option: 'All',
          isSelected: selected == 'all',
          onTap: () => onOptionSelected('all'),
        ),
        DateOptionWidget(
          option: 'D',
          isSelected: selected == 'D',
          onTap: () => onOptionSelected('D'),
        ),
        DateOptionWidget(
          option: 'W',
          isSelected: selected == 'W',
          onTap: () => onOptionSelected('W'),
        ),
        DateOptionWidget(
          option: '2W',
          isSelected: selected == '2W',
          onTap: () => onOptionSelected('2W'),
        ),
        DateOptionWidget(
          option: 'M',
          isSelected: selected == 'M',
          onTap: () => onOptionSelected('M'),
        ),
        CustomDateOptionWidget(
          isSelected: selected == 'custom',
          onTap: onSelectCustomDate,
        ),
      ],
    );
  }
}


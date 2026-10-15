import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/generated/l10n.dart';
class GeneralSettingsGroupSectionTablet extends StatelessWidget {
  const GeneralSettingsGroupSectionTablet({
    super.key,
    required this.groupReservationsEnabled,
    required this.modificationLimitMinutes,
    required this.cancellationLimitMinutes,
    required this.modificationOptions,
    required this.cancellationOptions,
    required this.onGroupReservationsChanged,
    required this.onModificationLimitChanged,
    required this.onCancellationLimitChanged,
  });

  final bool groupReservationsEnabled;
  final int modificationLimitMinutes;
  final int cancellationLimitMinutes;
  final List<int> modificationOptions;
  final List<int> cancellationOptions;
  final ValueChanged<bool> onGroupReservationsChanged;
  final ValueChanged<int> onModificationLimitChanged;
  final ValueChanged<int> onCancellationLimitChanged;

  @override
  Widget build(BuildContext context) {
    return BeautySectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BeautySwitchRow(
            label: Localized.of(context).beauty_allow_group_reservations,
            value: groupReservationsEnabled,
            onChanged: onGroupReservationsChanged,
          ),
          16.h.verticalSpace,
          BeautyDropdownRow(
            label: Localized.of(context).beauty_modification_limit,
            value: modificationLimitMinutes,
            items: modificationOptions,
            suffix: Localized.of(context).beauty_minutes_suffix,
            onChanged: onModificationLimitChanged,
            padWithZero: false,
          ),
          16.h.verticalSpace,
          BeautyDropdownRow(
            label: Localized.of(context).beauty_cancellation_policy,
            value: cancellationLimitMinutes,
            items: cancellationOptions,
            suffix: Localized.of(context).beauty_minutes_suffix,
            onChanged: onCancellationLimitChanged,
            padWithZero: false,
          ),
        ],
      ),
    );
  }
}


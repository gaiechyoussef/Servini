import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsGroupSectionMobile extends StatelessWidget {
  const GeneralSettingsGroupSectionMobile({
    super.key,
    required this.groupReservationsEnabled,
    required this.modificationLimitMinutes,
    required this.cancellationLimitMinutes,
    required this.modificationOptions,
    required this.cancellationOptions,
    required this.cancellationPolicyController,
    required this.cancellationPolicyFocusNode,
    required this.onGroupReservationsChanged,
    required this.onModificationLimitChanged,
    required this.onCancellationLimitChanged,
    required this.onCancellationPolicyChanged,
  });

  final bool groupReservationsEnabled;
  final int modificationLimitMinutes;
  final int cancellationLimitMinutes;
  final List<int> modificationOptions;
  final List<int> cancellationOptions;
  final TextEditingController cancellationPolicyController;
  final FocusNode cancellationPolicyFocusNode;
  final ValueChanged<bool> onGroupReservationsChanged;
  final ValueChanged<int> onModificationLimitChanged;
  final ValueChanged<int> onCancellationLimitChanged;
  final ValueChanged<String> onCancellationPolicyChanged;

  @override
  Widget build(BuildContext context) {
    return BeautySectionContainer(
      padding: AppPaddings.allOffsetSmallPadding,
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
          16.h.verticalSpace,
          InputTextField(
            controller: cancellationPolicyController,
            focusNode: cancellationPolicyFocusNode,
            hintText: Localized.of(context).beauty_cancellation_policy_message,
            label: Localized.of(context).beauty_cancellation_policy_message,
            withLabel: false,
            keyboardType: TextInputType.text,
            onChanged: onCancellationPolicyChanged,
          ),
        ],
      ),
    );
  }
}


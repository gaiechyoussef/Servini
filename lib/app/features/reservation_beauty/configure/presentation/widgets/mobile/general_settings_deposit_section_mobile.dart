import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsDepositSectionMobile extends StatelessWidget {
  const GeneralSettingsDepositSectionMobile({
    super.key,
    required this.depositRequired,
    required this.depositPercentage,
    required this.depositOptions,
    required this.autoRefundEnabled,
    required this.onDepositToggle,
    required this.onDepositPercentageChanged,
    required this.onAutoRefundToggle,
  });

  final bool depositRequired;
  final int depositPercentage;
  final List<int> depositOptions;
  final bool autoRefundEnabled;
  final ValueChanged<bool> onDepositToggle;
  final ValueChanged<int> onDepositPercentageChanged;
  final ValueChanged<bool> onAutoRefundToggle;

  @override
  Widget build(BuildContext context) {
    return BeautySectionContainer(
      padding: AppPaddings.allOffsetSmallPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BeautySwitchRow(
            label: Localized.of(context).beauty_deposit_required,
            value: depositRequired,
            onChanged: onDepositToggle,
          ),
          16.h.verticalSpace,
          BeautyDropdownRow(
            label: Localized.of(context).beauty_deposit_percentage,
            value: depositPercentage,
            items: depositOptions,
            suffix: Localized.of(context).beauty_percent_suffix,
            onChanged: onDepositPercentageChanged,
            isDisabled: !depositRequired,
            padWithZero: false,
          ),
          16.h.verticalSpace,
          BeautySwitchRow(
            label: Localized.of(context).beauty_auto_refund_on_cancel,
            value: autoRefundEnabled,
            onChanged: onAutoRefundToggle,
          ),
        ],
      ),
    );
  }
}


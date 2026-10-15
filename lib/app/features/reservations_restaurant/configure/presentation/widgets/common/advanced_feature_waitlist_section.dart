import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class AdvancedFeatureWaitlistSection extends StatelessWidget {
  const AdvancedFeatureWaitlistSection({
    super.key,
    required this.waitListEnabled,
    required this.autoFillWaitListEnabled,
    required this.onWaitListChanged,
    required this.onAutoFillWaitListChanged,
  });

  final bool waitListEnabled;
  final bool autoFillWaitListEnabled;
  final ValueChanged<bool> onWaitListChanged;
  final ValueChanged<bool> onAutoFillWaitListChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReservationToggleWidget(
          value: Localized.of(context).wait_list_management,
          isEnabled: waitListEnabled,
          onChanged: onWaitListChanged,
        ),
        20.h.verticalSpace,
        ReservationToggleWidget(
          value: Localized.of(context).auto_fill_wait_lists_spots,
          isEnabled: autoFillWaitListEnabled,
          onChanged: onAutoFillWaitListChanged,
        ),
        20.h.verticalSpace,
        const Divider(
          color: AppColors.greyD0D0D0,
          thickness: 1,
        ),
        20.h.verticalSpace,
      ],
    );
  }
}


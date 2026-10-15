import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class NotificationsReminderDetailsSection extends StatelessWidget {
  const NotificationsReminderDetailsSection({
    super.key,
    required this.isReminderEnabled,
    required this.isModificationAlertsEnabled,
    required this.onModificationAlertsChanged,
  });

  final bool isReminderEnabled;
  final bool isModificationAlertsEnabled;
  final ValueChanged<bool> onModificationAlertsChanged;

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
        BookingCutoffWidget(
          label: Localized.of(context).time_selector,
        ),
        20.h.verticalSpace,
        const Divider(
          color: AppColors.greyD0D0D0,
          thickness: 1,
        ),
        20.h.verticalSpace,
        ReservationToggleWidget(
          value:
              Localized.of(context).reservation_modification_alerts_for_client,
          isEnabled: isModificationAlertsEnabled,
          onChanged: isReminderEnabled ? onModificationAlertsChanged : (_) {},
        ),
      ],
    );
  }
}

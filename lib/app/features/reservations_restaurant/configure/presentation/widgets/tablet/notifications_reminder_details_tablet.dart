import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/generated/l10n.dart';

class NotificationsReminderDetailsTablet extends StatelessWidget {
  const NotificationsReminderDetailsTablet({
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
        BookingCutoffWidget(
          label: Localized.of(context).time_selector,
        ),
        16.h.verticalSpace,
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

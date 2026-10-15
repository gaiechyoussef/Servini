import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class ReminderNotificationsSectionTablet extends StatelessWidget {
  const ReminderNotificationsSectionTablet({
    super.key,
    required this.reminderEnabled,
    required this.reminderOneHourEnabled,
    required this.reminderMessageController,
    required this.reminderMessageFocusNode,
    required this.cancelNotificationEnabled,
    required this.cancelMessageController,
    required this.cancelMessageFocusNode,
    required this.vipBenefitsEnabled,
    required this.vipBenefitController,
    required this.vipBenefitFocusNode,
    required this.onReminderToggle,
    required this.onReminderOneHourToggle,
    required this.onReminderMessageChanged,
    required this.onCancelNotificationToggle,
    required this.onCancelMessageChanged,
    required this.onVipBenefitsToggle,
    required this.onVipBenefitsDescriptionChanged,
  });

  final bool reminderEnabled;
  final bool reminderOneHourEnabled;
  final TextEditingController reminderMessageController;
  final FocusNode reminderMessageFocusNode;
  final bool cancelNotificationEnabled;
  final TextEditingController cancelMessageController;
  final FocusNode cancelMessageFocusNode;
  final bool vipBenefitsEnabled;
  final TextEditingController vipBenefitController;
  final FocusNode vipBenefitFocusNode;
  final ValueChanged<bool> onReminderToggle;
  final ValueChanged<bool> onReminderOneHourToggle;
  final ValueChanged<String> onReminderMessageChanged;
  final ValueChanged<bool> onCancelNotificationToggle;
  final ValueChanged<String> onCancelMessageChanged;
  final ValueChanged<bool> onVipBenefitsToggle;
  final ValueChanged<String> onVipBenefitsDescriptionChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BeautySwitchRow(
          label: Localized.of(context).beauty_reminder_notifications,
          value: reminderEnabled,
          onChanged: onReminderToggle,
        ),
        16.h.verticalSpace,
        IgnorePointer(
          ignoring: !reminderEnabled,
          child: Opacity(
            opacity: reminderEnabled ? 1.0 : 0.5,
            child: Column(
              children: [
                BeautySwitchRow(
                  label: Localized.of(context).beauty_one_hour_reminder_push,
                  value: reminderOneHourEnabled,
                  onChanged: onReminderOneHourToggle,
                ),
                16.h.verticalSpace,
                InputTextField(
                  controller: reminderMessageController,
                  focusNode: reminderMessageFocusNode,
                  hintText: Localized.of(context).beauty_reminder_message,
                  label: Localized.of(context).beauty_reminder_message,
                  withLabel: false,
                  keyboardType: TextInputType.text,
                  onChanged: onReminderMessageChanged,
                ),
                16.h.verticalSpace,
                BeautySwitchRow(
                  label: Localized.of(context).beauty_cancel_notification,
                  value: cancelNotificationEnabled,
                  onChanged: onCancelNotificationToggle,
                ),
                16.h.verticalSpace,
                InputTextField(
                  controller: cancelMessageController,
                  focusNode: cancelMessageFocusNode,
                  hintText: Localized.of(context).beauty_cancel_message,
                  label: Localized.of(context).beauty_cancel_message,
                  withLabel: false,
                  keyboardType: TextInputType.text,
                  onChanged: onCancelMessageChanged,
                ),
                16.h.verticalSpace,
                BeautySwitchRow(
                  label: Localized.of(context).beauty_vip_benefits,
                  value: vipBenefitsEnabled,
                  onChanged: onVipBenefitsToggle,
                ),
                12.h.verticalSpace,
                InputTextField(
                  controller: vipBenefitController,
                  focusNode: vipBenefitFocusNode,
                  hintText: Localized.of(context).beauty_vip_benefits_detail,
                  label: Localized.of(context).beauty_vip_benefits_detail,
                  withLabel: false,
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.done,
                  onChanged: onVipBenefitsDescriptionChanged,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

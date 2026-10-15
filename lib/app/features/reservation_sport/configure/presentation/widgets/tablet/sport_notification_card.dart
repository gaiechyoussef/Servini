import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class SportNotificationCard extends StatelessWidget {
  const SportNotificationCard({
    super.key,
    required this.title,
    required this.enabled,
    required this.availableChannels,
    required this.selectedChannels,
    required this.onToggle,
    required this.onChannelChanged,
    required this.onMessageChanged,
    required this.messageController,
    required this.messageFocusNode,
    required this.hintText,
  });

  final String title;
  final bool enabled;
  final List<SportNotificationChannel> availableChannels;
  final Set<SportNotificationChannel> selectedChannels;
  final ValueChanged<bool> onToggle;
  final void Function(SportNotificationChannel channel, bool isSelected)
      onChannelChanged;
  final ValueChanged<String> onMessageChanged;
  final TextEditingController messageController;
  final FocusNode messageFocusNode;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.allOffsetMediumPadding,
      decoration: BoxDecoration(
        color: AppColors.transparentColor,
        border: Border.all(color: AppColors.greyD0D0D0),
        borderRadius: AppBorderRadius.mediumBorderRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
              AppSwitchWidget(
                isActive: enabled,
                switchValueUpdated: onToggle,
              ),
            ],
          ),
          12.h.verticalSpace,
          IgnorePointer(
            ignoring: !enabled,
            child: Opacity(
              opacity: enabled ? 1.0 : 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: [
                      ...availableChannels.map(
                        (channel) => SportPillToggle(
                          label: _channelLabel(channel, Localized.of(context)),
                          isSelected: selectedChannels.contains(channel),
                          onTap: () => onChannelChanged(
                            channel,
                            !selectedChannels.contains(channel),
                          ),
                        ),
                      ),
                    ],
                  ),
                  12.h.verticalSpace,
                  InputTextField(
                    controller: messageController,
                    focusNode: messageFocusNode,
                    hintText: hintText,
                    label: hintText,
                    withLabel: false,
                    keyboardType: TextInputType.text,
                    minLines: 2,
                    maxLines: 3,
                    onChanged: onMessageChanged,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _channelLabel(SportNotificationChannel channel, Localized l10n) {
    switch (channel) {
      case SportNotificationChannel.sms:
        return l10n.sport_notification_channel_sms;
      case SportNotificationChannel.inApp:
        return l10n.sport_notification_channel_in_app;
      case SportNotificationChannel.push:
        return l10n.sport_notification_channel_push;
    }
  }
}

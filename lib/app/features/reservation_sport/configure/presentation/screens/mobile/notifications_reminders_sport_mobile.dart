import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class NotificationsRemindersSportMobilePage extends StatefulWidget {
  const NotificationsRemindersSportMobilePage({
    super.key,
    required this.onBackToSidebar,
  });

  final VoidCallback onBackToSidebar;

  @override
  State<NotificationsRemindersSportMobilePage> createState() =>
      _NotificationsRemindersSportMobilePageState();
}

class _NotificationsRemindersSportMobilePageState
    extends State<NotificationsRemindersSportMobilePage> {
  void _syncControllers(
    SportNotificationsState state,
    SportNotificationsBloc bloc,
  ) {
    _updateController(bloc.confirmationController, state.confirmation.message);
    _updateController(bloc.reminder24Controller, state.reminder24h.message);
    _updateController(bloc.reminder1hController, state.reminder1h.message);
    _updateController(bloc.cancelController, state.cancellation.message);
  }

  void _updateController(TextEditingController controller, String text) {
    if (controller.text != text) {
      controller.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SportNotificationsBloc(),
      child: BlocBuilder<SportNotificationsBloc, SportNotificationsState>(
        builder: (context, state) {
          final bloc = context.read<SportNotificationsBloc>();
          _syncControllers(state, bloc);

          return Scaffold(
            body: SingleChildScrollView(
              padding: AppPaddings.allOffsetMediumPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SportNotificationCard(
                    title: Localized.of(context)
                        .sport_notification_confirmation_title,
                    enabled: state.confirmation.enabled,
                    availableChannels: const [
                      SportNotificationChannel.sms,
                      SportNotificationChannel.inApp,
                    ],
                    selectedChannels: state.confirmation.channels,
                    onToggle: (value) => bloc.add(
                      SportNotificationToggled(
                        type: SportNotificationType.confirmation,
                        isEnabled: value,
                      ),
                    ),
                    onChannelChanged: (channel, isSelected) => bloc.add(
                      SportNotificationChannelToggled(
                        type: SportNotificationType.confirmation,
                        channel: channel,
                        isSelected: isSelected,
                      ),
                    ),
                    onMessageChanged: (value) => bloc.add(
                      SportNotificationMessageChanged(
                        type: SportNotificationType.confirmation,
                        message: value,
                      ),
                    ),
                    messageController: bloc.confirmationController,
                    messageFocusNode: bloc.confirmationFocusNode,
                    hintText: Localized.of(context)
                        .sport_notification_confirmation_hint,
                  ),
                  20.h.verticalSpace,
                  SportNotificationCard(
                    title: Localized.of(context)
                        .sport_notification_reminder24_title,
                    enabled: state.reminder24h.enabled,
                    availableChannels: const [
                      SportNotificationChannel.sms,
                      SportNotificationChannel.inApp,
                    ],
                    selectedChannels: state.reminder24h.channels,
                    onToggle: (value) => bloc.add(
                      SportNotificationToggled(
                        type: SportNotificationType.reminder24h,
                        isEnabled: value,
                      ),
                    ),
                    onChannelChanged: (channel, isSelected) => bloc.add(
                      SportNotificationChannelToggled(
                        type: SportNotificationType.reminder24h,
                        channel: channel,
                        isSelected: isSelected,
                      ),
                    ),
                    onMessageChanged: (value) => bloc.add(
                      SportNotificationMessageChanged(
                        type: SportNotificationType.reminder24h,
                        message: value,
                      ),
                    ),
                    messageController: bloc.reminder24Controller,
                    messageFocusNode: bloc.reminder24FocusNode,
                    hintText: Localized.of(context)
                        .sport_notification_reminder24_hint,
                  ),
                  20.h.verticalSpace,
                  SportNotificationCard(
                    title: Localized.of(context)
                        .sport_notification_reminder1_title,
                    enabled: state.reminder1h.enabled,
                    availableChannels: const [SportNotificationChannel.push],
                    selectedChannels: state.reminder1h.channels,
                    onToggle: (value) => bloc.add(
                      SportNotificationToggled(
                        type: SportNotificationType.reminder1h,
                        isEnabled: value,
                      ),
                    ),
                    onChannelChanged: (channel, isSelected) => bloc.add(
                      SportNotificationChannelToggled(
                        type: SportNotificationType.reminder1h,
                        channel: channel,
                        isSelected: isSelected,
                      ),
                    ),
                    onMessageChanged: (value) => bloc.add(
                      SportNotificationMessageChanged(
                        type: SportNotificationType.reminder1h,
                        message: value,
                      ),
                    ),
                    messageController: bloc.reminder1hController,
                    messageFocusNode: bloc.reminder1hFocusNode,
                    hintText:
                        Localized.of(context).sport_notification_reminder1_hint,
                  ),
                  20.h.verticalSpace,
                  SportNotificationCard(
                    title: Localized.of(context)
                        .sport_notification_cancellation_title,
                    enabled: state.cancellation.enabled,
                    availableChannels: const [
                      SportNotificationChannel.sms,
                      SportNotificationChannel.inApp,
                    ],
                    selectedChannels: state.cancellation.channels,
                    onToggle: (value) => bloc.add(
                      SportNotificationToggled(
                        type: SportNotificationType.cancellation,
                        isEnabled: value,
                      ),
                    ),
                    onChannelChanged: (channel, isSelected) => bloc.add(
                      SportNotificationChannelToggled(
                        type: SportNotificationType.cancellation,
                        channel: channel,
                        isSelected: isSelected,
                      ),
                    ),
                    onMessageChanged: (value) => bloc.add(
                      SportNotificationMessageChanged(
                        type: SportNotificationType.cancellation,
                        message: value,
                      ),
                    ),
                    messageController: bloc.cancelController,
                    messageFocusNode: bloc.cancelFocusNode,
                    hintText: Localized.of(context)
                        .sport_notification_cancellation_hint,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

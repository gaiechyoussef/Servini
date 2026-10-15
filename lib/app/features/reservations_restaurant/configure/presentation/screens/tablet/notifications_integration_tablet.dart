import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class NotificationsIntegration extends StatelessWidget {
  const NotificationsIntegration({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationsIntegrationBloc(),
      child: BlocBuilder<NotificationsIntegrationBloc,
          NotificationsIntegrationState>(
        builder: (context, state) {
          final bloc = context.read<NotificationsIntegrationBloc>();

          return Container(
            padding: AppPaddings.allOffsetRegularPadding,
            child: Column(
              children: [
                NotificationsReminderToggle(
                  isEnabled: state.isReminderNotificationsEnabled,
                  onChanged: (value) => bloc.add(
                    ToggleReminderNotificationsEvent(isEnabled: value),
                  ),
                ),
                16.h.verticalSpace,
                IgnorePointer(
                  ignoring: !state.isReminderNotificationsEnabled,
                  child: Opacity(
                    opacity: state.isReminderNotificationsEnabled ? 1.0 : 0.5,
                    child: NotificationsReminderDetailsTablet(
                      isReminderEnabled: state.isReminderNotificationsEnabled,
                      isModificationAlertsEnabled:
                          state.isModificationAlertsEnabled,
                      onModificationAlertsChanged: (value) => bloc.add(
                        ToggleModificationAlertsEvent(isEnabled: value),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

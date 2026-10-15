import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class NotificationsIntegrationMobilePage extends StatelessWidget {
  const NotificationsIntegrationMobilePage({
    Key? key,
    required this.onBackToSidebar,
  }) : super(key: key);

  final VoidCallback onBackToSidebar;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationsIntegrationBloc(),
      child: BlocBuilder<NotificationsIntegrationBloc,
          NotificationsIntegrationState>(
        builder: (context, state) {
          final bloc = context.read<NotificationsIntegrationBloc>();

          return Scaffold(
            body: Container(
              padding: AppPaddings.allOffsetMediumPadding,
              decoration: const BoxDecoration(
                color: AppColors.transparentColor,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NotificationsReminderToggle(
                      isEnabled: state.isReminderNotificationsEnabled,
                      onChanged: (value) => bloc.add(
                        ToggleReminderNotificationsEvent(isEnabled: value),
                      ),
                    ),
                    20.h.verticalSpace,
                    IgnorePointer(
                      ignoring: !state.isReminderNotificationsEnabled,
                      child: Opacity(
                        opacity:
                            state.isReminderNotificationsEnabled ? 1.0 : 0.5,
                        child: NotificationsReminderDetailsSection(
                          isReminderEnabled:
                              state.isReminderNotificationsEnabled,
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
              ),
            ),
          );
        },
      ),
    );
  }
}

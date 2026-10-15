import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class TimeSchedulingRulesMobilePage extends StatefulWidget {
  const TimeSchedulingRulesMobilePage({
    Key? key,
    required this.onBackToSidebar,
  }) : super(key: key);

  final VoidCallback onBackToSidebar;

  @override
  State<TimeSchedulingRulesMobilePage> createState() =>
      _TimeSchedulingRulesMobilePageState();
}

class _TimeSchedulingRulesMobilePageState
    extends State<TimeSchedulingRulesMobilePage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimeSchedulingRulesBloc(),
      child: BlocBuilder<TimeSchedulingRulesBloc, TimeSchedulingRulesState>(
        builder: (context, state) {
          final bloc = context.read<TimeSchedulingRulesBloc>();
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
                    TimeSchedulingMaxReservationsRow(
                      selectedValue: state.maxDailyReservations,
                      onSelected: (value) => bloc.add(
                        SetMaxDailyReservationsEvent(maxReservations: value),
                      ),
                    ),
                    12.h.verticalSpace,
                    const Divider(
                      color: AppColors.greyD0D0D0,
                      thickness: 1,
                    ),
                    12.h.verticalSpace,
                    TimeSchedulingConsumerProfilesSection(
                      state: state,
                      bloc: bloc,
                    ),
                    const Divider(
                      color: AppColors.greyD0D0D0,
                      thickness: 1,
                    ),
                    12.h.verticalSpace,
                    TimeSchedulingAreasSection(
                      state: state,
                      bloc: bloc,
                    ),
                    const Divider(
                      color: AppColors.greyD0D0D0,
                      thickness: 1,
                    ),
                    12.h.verticalSpace,
                    ReservationToggleWidget(
                      value: Localized.of(context)
                          .consumer_special_requests_handling,
                      isEnabled: state.isConsumerRequestHandlingEnabled,
                      onChanged: (value) => bloc.add(
                        ToggleConsumerRequestHandlingEvent(isEnabled: value),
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

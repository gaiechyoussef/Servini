import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class TimeSchedullingRules extends StatefulWidget {
  const TimeSchedullingRules({
    super.key,
  });

  @override
  State<TimeSchedullingRules> createState() => _TimeSchedullingRulesState();
}

class _TimeSchedullingRulesState extends State<TimeSchedullingRules> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimeSchedulingRulesBloc(),
      child: BlocBuilder<TimeSchedulingRulesBloc, TimeSchedulingRulesState>(
        builder: (context, state) {
          final bloc = context.read<TimeSchedulingRulesBloc>();
          return Container(
            padding: AppPaddings.allOffsetRegularPadding,
            child: Column(
              children: [
                TimeSchedulingMaxReservationsRow(
                  selectedValue: state.maxDailyReservations,
                  onSelected: (value) => bloc.add(
                    SetMaxDailyReservationsEvent(maxReservations: value),
                  ),
                ),
                16.h.verticalSpace,
                TimeSchedulingConsumerProfilesSection(
                  state: state,
                  bloc: bloc,
                ),
                16.h.verticalSpace,
                TimeSchedulingAreasSection(
                  state: state,
                  bloc: bloc,
                ),
                16.h.verticalSpace,
                ReservationToggleWidget(
                  value:
                      Localized.of(context).consumer_special_requests_handling,
                  isEnabled: state.isConsumerRequestHandlingEnabled,
                  onChanged: (value) => bloc.add(
                    ToggleConsumerRequestHandlingEvent(isEnabled: value),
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

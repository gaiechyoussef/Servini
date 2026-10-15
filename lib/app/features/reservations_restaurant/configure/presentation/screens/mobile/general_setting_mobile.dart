import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsMobilePage extends StatelessWidget {
  const GeneralSettingsMobilePage({
    Key? key,
    required this.onBackToSidebar,
  }) : super(key: key);

  final VoidCallback onBackToSidebar;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GeneralSettingsBloc(),
      child: BlocBuilder<GeneralSettingsBloc, GeneralSettingsState>(
        builder: (context, state) {
          final bloc = context.read<GeneralSettingsBloc>();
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
                    GeneralSettingsReservationToggle(
                      isEnabled: state.isReservationEnabled,
                      onChanged: (value) =>
                          bloc.add(ToggleReservationEvent(isEnabled: value)),
                    ),
                    20.h.verticalSpace,
                    IgnorePointer(
                      ignoring: !state.isReservationEnabled,
                      child: Opacity(
                        opacity: state.isReservationEnabled ? 1.0 : 0.5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GeneralSettingsGuestLimits(
                              isEnabled: state.isReservationEnabled,
                              minGuests: state.minGuests,
                              maxGuests: state.maxGuests,
                              onMinGuestsChanged: (value) => bloc.add(
                                SetMinGuestsEvent(minGuests: value),
                              ),
                              onMaxGuestsChanged: (value) => bloc.add(
                                SetMaxGuestsEvent(maxGuests: value),
                              ),
                            ),
                            const Divider(
                              color: AppColors.greyD0D0D0,
                              thickness: 1,
                            ),
                            20.h.verticalSpace,
                            GeneralSettingsDateSection(
                              isEnabled: state.isReservationEnabled,
                              selectedDateOption: state.selectedDateOption,
                              shouldShowCalendar: state.shouldShowCalendar,
                              startDate: state.localStartDate,
                              endDate: state.localEndDate,
                              dateRangeKey: ValueKey(
                                '${state.localStartDate}_${state.localEndDate}',
                              ),
                              onOptionSelected: (option) => bloc.add(
                                SelectDateOptionEvent(option: option),
                              ),
                              onSelectCustomDate: () =>
                                  bloc.add(SelectCustomDateEvent()),
                              onDateRangeSelected: (start, end) => bloc.add(
                                SetDateRangeEvent(
                                  startDate: start,
                                  endDate: end,
                                ),
                              ),
                            ),
                            BookingCutoffWidget(
                              label: Localized.of(context)
                                  .last_minute_bboking_cutoff,
                            ),
                          ],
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

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsBeautyTablet extends StatelessWidget {
  const GeneralSettingsBeautyTablet({super.key});

  static const List<int> _modificationOptions = [15, 30, 45, 60, 90, 120];
  static const List<int> _cancellationOptions = [15, 30, 45, 60, 90, 120];
  static const List<int> _depositOptions = [10, 15, 20, 25, 30, 40, 50];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BeautyGeneralSettingsBloc(),
      child: BlocBuilder<BeautyGeneralSettingsBloc, BeautyGeneralSettingsState>(
        builder: (context, state) {
          final bloc = context.read<BeautyGeneralSettingsBloc>();
          return SingleChildScrollView(
            padding: AppPaddings.allOffsetRegularPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BeautySwitchRow(
                  label: Localized.of(context).enable_disable_reservations,
                  value: state.isReservationEnabled,
                  onChanged: (val) => bloc.add(
                    BeautyToggleReservationEvent(isEnabled: val),
                  ),
                ),
                32.h.verticalSpace,
                IgnorePointer(
                  ignoring: !state.isReservationEnabled,
                  child: Opacity(
                    opacity: state.isReservationEnabled ? 1.0 : 0.5,
                    child: BeautySectionContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GeneralSettingsGroupSectionTablet(
                            groupReservationsEnabled:
                                state.groupReservationsEnabled,
                            modificationLimitMinutes:
                                state.modificationLimitMinutes,
                            cancellationLimitMinutes:
                                state.cancellationLimitMinutes,
                            modificationOptions: _modificationOptions,
                            cancellationOptions: _cancellationOptions,
                            onGroupReservationsChanged: (val) => bloc.add(
                              BeautyToggleGroupReservationsEvent(
                                isEnabled: val,
                              ),
                            ),
                            onModificationLimitChanged: (val) => bloc.add(
                              BeautySetModificationLimitEvent(minutes: val),
                            ),
                            onCancellationLimitChanged: (val) => bloc.add(
                              BeautySetCancellationLimitEvent(minutes: val),
                            ),
                          ),
                          20.h.verticalSpace,
                          GeneralSettingsDepositSectionTablet(
                            depositRequired: state.depositRequired,
                            depositPercentage: state.depositPercentage,
                            depositOptions: _depositOptions,
                            autoRefundEnabled: state.autoRefundEnabled,
                            onDepositToggle: (val) => bloc.add(
                              BeautyToggleDepositRequiredEvent(
                                isRequired: val,
                              ),
                            ),
                            onDepositPercentageChanged: (val) => bloc.add(
                              BeautySetDepositPercentageEvent(
                                percentage: val,
                              ),
                            ),
                            onAutoRefundToggle: (val) => bloc.add(
                              BeautyToggleAutoRefundEvent(isEnabled: val),
                            ),
                          ),
                        ],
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

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class RulesSlotsSportMobilePage extends StatelessWidget {
  const RulesSlotsSportMobilePage({
    super.key,
    required this.onBackToSidebar,
  });

  final VoidCallback onBackToSidebar;

  static const List<int> _sessionDurationOptions = [
    60,
    75,
    90,
    105,
    120,
  ];
  static const List<int> _minAdvanceOptions = [15, 30, 45, 60, 90];
  static const List<int> _maxParticipantsOptions = [
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SportRulesSlotsBloc(),
      child: BlocBuilder<SportRulesSlotsBloc, SportRulesSlotsState>(
        builder: (context, state) {
          final bloc = context.read<SportRulesSlotsBloc>();
  
          return Scaffold(
            body: SingleChildScrollView(
              padding: AppPaddings.allOffsetMediumPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SportDropdownRow(
                    label: Localized.of(context).sport_default_session_duration_label,
                    value: state.sessionDurationMinutes,
                    items: _sessionDurationOptions,
                    onChanged: (value) => bloc.add(
                      SportSessionDurationChanged(minutes: value),
                    ),
                    displayBuilder: (value) => _formatDuration(value, Localized.of(context)),
                  ),
                  20.h.verticalSpace,
                  SportDropdownRow(
                    label: Localized.of(context).sport_min_advance_reservation_label,
                    value: state.minAdvanceMinutes,
                    items: _minAdvanceOptions,
                    onChanged: (value) => bloc.add(
                      SportMinAdvanceChanged(minutes: value),
                    ),
                    suffix: Localized.of(context).sport_minutes_suffix,
                  ),
                  20.h.verticalSpace,
                  SportSwitchRow(
                    label: Localized.of(context).sport_shared_reservation_label,
                    value: state.sharedReservationEnabled,
                    onChanged: (value) => bloc.add(
                      SportSharedReservationToggled(isEnabled: value),
                    ),
                  ),
                  20.h.verticalSpace,
                  SportSwitchRow(
                    label: Localized.of(context).sport_consecutive_slots_label,
                    value: state.consecutiveSlotsEnabled,
                    onChanged: (value) => bloc.add(
                      SportConsecutiveSlotsToggled(isEnabled: value),
                    ),
                  ),
                  20.h.verticalSpace,
                  _buildMaxParticipantsRow(context, state, bloc),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatDuration(int minutes, Localized l10n) {
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (hours > 0 && mins > 0) {
      return '${hours}h${mins.toString().padLeft(2, '0')}';
    }
    if (hours > 0) {
      return '${hours}h';
    }
    return '$minutes ${l10n.sport_minutes_suffix}';
  }

  Widget _buildMaxParticipantsRow(
    BuildContext context,
    SportRulesSlotsState state,
    SportRulesSlotsBloc bloc,
  ) {
    final l10n = Localized.of(context);
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Text(
            l10n.sport_max_participants_label,
            style: theme.textTheme.displayMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        12.w.horizontalSpace,
        SportDropdownWidget(
          value: state.maxParticipants,
          items: _maxParticipantsOptions,
          onChanged: (value) => bloc.add(
            SportMaxParticipantsChanged(maxParticipants: value),
          ),
          padWithZero: false,
        ),
      ],
    );
  }
}



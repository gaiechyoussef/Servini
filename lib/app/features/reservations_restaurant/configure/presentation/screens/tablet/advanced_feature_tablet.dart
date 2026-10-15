import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class AdvancedFeature extends StatefulWidget {
  const AdvancedFeature({
    super.key,
  });

  @override
  State<AdvancedFeature> createState() => _AdvancedFeatureState();
}

class _AdvancedFeatureState extends State<AdvancedFeature> {
  late final AdvancedFeatureBloc _bloc;

  final List<String> typeEvent = [
    'Event-01',
    'Event-02',
    'Event-03',
    'Event-04'
  ];

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  void initState() {
    super.initState();
    _bloc = AdvancedFeatureBloc();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BlocBuilder<AdvancedFeatureBloc, AdvancedFeatureState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: AppPaddings.allOffsetRegularPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ReservationToggleWidget(
                  value:
                      Localized.of(context).force_prepayment_for_special_event,
                  isEnabled: state.specialEventIsRequestEnabled,
                  onChanged: (value) => _bloc.add(
                    AdvancedFeatureSpecialEventToggleChanged(isEnabled: value),
                  ),
                ),
                16.h.verticalSpace,
                IgnorePointer(
                  ignoring: !state.specialEventIsRequestEnabled,
                  child: Opacity(
                    opacity: state.specialEventIsRequestEnabled ? 1.0 : 0.6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AdvancedFeatureSpecialEventSection(
                          bloc: _bloc,
                          selectTypeEvent: state.selectedTypeEvent,
                          typeEvent: typeEvent,
                          formatTimeOfDay: _formatTimeOfDay,
                          onTypeEventChanged: (value) => _bloc.add(
                            AdvancedFeatureTypeEventChanged(
                              selectedTypeEvent: value,
                            ),
                          ),
                        ),
                        16.h.verticalSpace,
                        ReservationToggleWidget(
                          value: Localized.of(context).add_events_release,
                          isEnabled: state.eventReleaseIsRequestEnabled,
                          onChanged: (value) => _bloc.add(
                            AdvancedFeatureEventReleaseToggleChanged(
                              isEnabled: value,
                            ),
                          ),
                        ),
                        16.h.verticalSpace,
                        IgnorePointer(
                          ignoring: !state.eventReleaseIsRequestEnabled,
                          child: Opacity(
                            opacity:
                                state.eventReleaseIsRequestEnabled ? 1.0 : 0.6,
                            child: AdvancedFeatureReleaseSection(
                              releases: _bloc.releases,
                              onAddRelease: _bloc.addRelease,
                              onRemoveRelease: _bloc.removeRelease,
                            ),
                          ),
                        ),
                        16.h.verticalSpace,
                        AdvancedFeatureWaitlistSection(
                          waitListEnabled: state.waitListEnabled,
                          autoFillWaitListEnabled:
                              state.autoFillWaitListEnabled,
                          onWaitListChanged: (value) => _bloc.add(
                            AdvancedFeatureWaitListToggleChanged(
                              isEnabled: value,
                            ),
                          ),
                          onAutoFillWaitListChanged: (value) => _bloc.add(
                            AdvancedFeatureAutoFillWaitListToggleChanged(
                              isEnabled: value,
                            ),
                          ),
                        ),
                        16.h.verticalSpace,
                        AdvancedFeatureGuestAllowedSection(
                          guestAllowed: state.guestAllowed,
                          onGuestAllowedChanged: (value) => _bloc.add(
                            AdvancedFeatureGuestAllowedChanged(
                              guestAllowed: value,
                            ),
                          ),
                        ),
                      ],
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

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }
}

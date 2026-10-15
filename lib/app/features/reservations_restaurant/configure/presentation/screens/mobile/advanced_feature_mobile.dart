import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class AdvancedFeatureMobilePage extends StatefulWidget {
  const AdvancedFeatureMobilePage({
    Key? key,
    required this.onBackToSidebar,
  }) : super(key: key);

  final VoidCallback onBackToSidebar;

  @override
  State<AdvancedFeatureMobilePage> createState() =>
      _AdvancedFeatureMobilePageState();
}

class _AdvancedFeatureMobilePageState extends State<AdvancedFeatureMobilePage> {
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
                    ReservationToggleWidget(
                      value: Localized.of(context).prepayment_for_special_event,
                      isEnabled: state.specialEventIsRequestEnabled,
                      onChanged: (value) => _bloc.add(
                        AdvancedFeatureSpecialEventToggleChanged(
                          isEnabled: value,
                        ),
                      ),
                    ),
                    20.h.verticalSpace,
                    IgnorePointer(
                      ignoring: !state.specialEventIsRequestEnabled,
                      child: Opacity(
                        opacity: state.specialEventIsRequestEnabled ? 1.0 : 0.5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AdvancedFeatureSpecialEventSection(
                              bloc: _bloc,
                              selectTypeEvent: state.selectedTypeEvent,
                              typeEvent: typeEvent,
                              formatTimeOfDay: _formatTimeOfDay,
                              onTypeEventChanged: (newValue) => _bloc.add(
                                AdvancedFeatureTypeEventChanged(
                                  selectedTypeEvent: newValue,
                                ),
                              ),
                            ),
                            AdvancedFeatureEventReleaseSection(
                              bloc: _bloc,
                              eventReleaseIsRequestEnabled:
                                  state.eventReleaseIsRequestEnabled,
                              onEventReleaseChanged: (value) => _bloc.add(
                                AdvancedFeatureEventReleaseToggleChanged(
                                  isEnabled: value,
                                ),
                              ),
                              onAddRelease: _bloc.addRelease,
                              onRemoveRelease: _bloc.removeRelease,
                            ),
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
              ),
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

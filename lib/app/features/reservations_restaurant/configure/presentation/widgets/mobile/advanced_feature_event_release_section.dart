import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class AdvancedFeatureEventReleaseSection extends StatelessWidget {
  const AdvancedFeatureEventReleaseSection({
    super.key,
    required this.bloc,
    required this.eventReleaseIsRequestEnabled,
    required this.onEventReleaseChanged,
    required this.onAddRelease,
    required this.onRemoveRelease,
  });

  final AdvancedFeatureBloc bloc;
  final bool eventReleaseIsRequestEnabled;
  final ValueChanged<bool> onEventReleaseChanged;
  final VoidCallback onAddRelease;
  final void Function(int id) onRemoveRelease;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(
          color: AppColors.greyD0D0D0,
          thickness: 1,
        ),
        20.h.verticalSpace,
        ReservationToggleWidget(
          value: Localized.of(context).add_events_release,
          isEnabled: eventReleaseIsRequestEnabled,
          onChanged: onEventReleaseChanged,
        ),
        20.h.verticalSpace,
        IgnorePointer(
          ignoring: !eventReleaseIsRequestEnabled,
          child: Opacity(
            opacity: eventReleaseIsRequestEnabled ? 1.0 : 0.5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      Localized.of(context).add_release,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium
                          ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    GestureDetector(
                      onTap: eventReleaseIsRequestEnabled ? onAddRelease : null,
                      child: Container(
                        padding: AppPaddings.allOffsetMediumPadding,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.greyD0D0D0),
                          borderRadius: AppBorderRadius.mediumBorderRadius,
                        ),
                        child: Text(
                          Localized.of(context).add,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                    ),
                  ],
                ),
                20.h.verticalSpace,
                ...bloc.releases.map(
                  (release) => Column(
                    children: [
                      ReleaseWidget(
                        key: ValueKey(release.id),
                        label: release.label,
                        timeEventController: release.timeController,
                        priceController: release.priceController,
                        dateController: release.dateController,
                        onRemove: () => onRemoveRelease(release.id),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const Divider(
          color: AppColors.greyD0D0D0,
          thickness: 1,
        ),
        20.h.verticalSpace,
      ],
    );
  }
}


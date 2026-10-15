import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class AdvancedFeatureReleaseSection extends StatelessWidget {
  const AdvancedFeatureReleaseSection({
    super.key,
    required this.releases,
    required this.onAddRelease,
    required this.onRemoveRelease,
  });

  final List<AdvancedFeatureRelease> releases;
  final VoidCallback onAddRelease;
  final ValueChanged<int> onRemoveRelease;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              Localized.of(context).add_release,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            GestureDetector(
              onTap: onAddRelease,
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
        if (releases.isNotEmpty) ...[
          16.h.verticalSpace,
          ...releases.map(
            (release) => Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: ReleaseWidget(
                key: ValueKey(release.id),
                label: release.label,
                timeEventController: release.timeController,
                priceController: release.priceController,
                dateController: release.dateController,
                onRemove: () => onRemoveRelease(release.id),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

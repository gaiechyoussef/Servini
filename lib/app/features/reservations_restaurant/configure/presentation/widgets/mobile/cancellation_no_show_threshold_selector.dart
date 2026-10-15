import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class CancellationNoShowThresholdSelector extends StatelessWidget {
  const CancellationNoShowThresholdSelector({
    super.key,
    required this.isEnabled,
    required this.noShowThreshold,
    required this.onChanged,
  });

  final bool isEnabled;
  final int noShowThreshold;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !isEnabled,
      child: Opacity(
        opacity: isEnabled ? 1.0 : 0.5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(
              color: AppColors.greyD0D0D0,
              thickness: 1,
            ),
            20.h.verticalSpace,
            Padding(
              padding: AppPaddings.allOffsetSmallPadding,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      Localized.of(context).auto_block_after_no_shows,
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                  ),
                  12.w.horizontalSpace,
                  CustomDropdownWidget(
                    value: noShowThreshold,
                    items: List.generate(10, (i) => i + 1),
                    onChanged: isEnabled ? onChanged : (_) {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

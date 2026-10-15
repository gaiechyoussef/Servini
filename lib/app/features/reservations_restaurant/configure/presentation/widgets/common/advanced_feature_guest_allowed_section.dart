import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class AdvancedFeatureGuestAllowedSection extends StatelessWidget {
  const AdvancedFeatureGuestAllowedSection({
    super.key,
    required this.guestAllowed,
    required this.onGuestAllowedChanged,
  });

  final int guestAllowed;
  final ValueChanged<int> onGuestAllowedChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.allOffsetSmallPadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              Localized.of(context).maximum_guests_allowed,
              style: Theme.of(context)
                  .textTheme
                  .displayMedium
                  ?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          12.w.horizontalSpace,
          CustomDropdownWidget(
            value: guestAllowed,
            items: List.generate(11, (index) => index),
            onChanged: onGuestAllowedChanged,
          ),
        ],
      ),
    );
  }
}


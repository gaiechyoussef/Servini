import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/generated/l10n.dart';

class GeneralSettingsGuestLimitsTablet extends StatelessWidget {
  const GeneralSettingsGuestLimitsTablet({
    super.key,
    required this.isEnabled,
    required this.minGuests,
    required this.maxGuests,
    required this.onMinGuestsChanged,
    required this.onMaxGuestsChanged,
  });

  final bool isEnabled;
  final int minGuests;
  final int maxGuests;
  final ValueChanged<int> onMinGuestsChanged;
  final ValueChanged<int> onMaxGuestsChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Text(
                Localized.of(context).min_guests,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              12.w.horizontalSpace,
              CustomDropdownWidget(
                value: minGuests,
                items: List.generate(30, (i) => i + 1),
                onChanged: isEnabled ? onMinGuestsChanged : (_) {},
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Text(
                Localized.of(context).max_guests,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              12.w.horizontalSpace,
              CustomDropdownWidget(
                value: maxGuests,
                items: List.generate(50, (i) => i + 1),
                onChanged: isEnabled ? onMaxGuestsChanged : (_) {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

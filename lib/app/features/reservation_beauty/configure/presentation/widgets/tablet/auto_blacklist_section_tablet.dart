import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/generated/l10n.dart';

class AutoBlacklistSectionTablet extends StatelessWidget {
  const AutoBlacklistSectionTablet({
    super.key,
    required this.autoBlacklistEnabled,
    required this.blockAfterCount,
    required this.blockOptions,
    required this.autoBlockEnabled,
    required this.onAutoBlacklistToggle,
    required this.onBlockAfterCountChanged,
    required this.onAutoBlockToggle,
  });

  final bool autoBlacklistEnabled;
  final int blockAfterCount;
  final List<int> blockOptions;
  final bool autoBlockEnabled;
  final ValueChanged<bool> onAutoBlacklistToggle;
  final ValueChanged<int> onBlockAfterCountChanged;
  final ValueChanged<bool> onAutoBlockToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BeautySwitchRow(
          label: Localized.of(context).beauty_auto_blacklist_title,
          value: autoBlacklistEnabled,
          onChanged: onAutoBlacklistToggle,
        ),
        16.h.verticalSpace,
        IgnorePointer(
          ignoring: !autoBlacklistEnabled,
          child: Opacity(
            opacity: autoBlacklistEnabled ? 1.0 : 0.5,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        Localized.of(context)
                            .beauty_auto_block_after_count(blockAfterCount),
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ),
                    CustomDropdownWidget(
                      value: blockAfterCount,
                      items: blockOptions,
                      onChanged: onBlockAfterCountChanged,
                      padWithZero: false,
                    ),
                  ],
                ),
                16.h.verticalSpace,
                BeautySwitchRow(
                  label: Localized.of(context).beauty_auto_block_toggle,
                  value: autoBlockEnabled,
                  onChanged: onAutoBlockToggle,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


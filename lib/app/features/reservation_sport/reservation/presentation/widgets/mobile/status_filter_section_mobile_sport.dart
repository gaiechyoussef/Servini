import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class StatusFilterSectionMobileSport extends StatelessWidget {
  final bool showStatusFilter;
  final List<String> selectedStatuses;
  final VoidCallback onToggle;
  final VoidCallback onSelectAll;
  final ValueChanged<String> onStatusToggled;

  const StatusFilterSectionMobileSport({
    super.key,
    required this.showStatusFilter,
    required this.selectedStatuses,
    required this.onToggle,
    required this.onSelectAll,
    required this.onStatusToggled,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FiltreSectionMobileSport(
          title: Localized.of(context).by_status,
          onTap: onToggle,
          trailing: Container(
            padding: AppPaddings.allOffsetSmallPadding,
            child: InkWell(
              onTap: onSelectAll,
              child: Text(
                Localized.of(context).all,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        ),
        if (showStatusFilter) ...[
          18.h.verticalSpace,
          Wrap(
            spacing: 7.h,
            runSpacing: 7.h,
            children: ReservationStatus.values
                .map(
                  (status) => StatusChipSportWidget(
                    status: status,
                    isSelected: selectedStatuses.contains(status.getStatusText()),
                    onTap: () => onStatusToggled(status.getStatusText()),
                  ),
                )
                .toList(),
          ),
        ],
      ],
    );
  }
}


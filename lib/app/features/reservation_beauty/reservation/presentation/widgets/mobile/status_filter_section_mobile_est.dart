import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class StatusFilterSectionMobileEst extends StatelessWidget {
  final bool showStatusFilter;
  final List<ReservationStatus> selectedStatuses;
  final VoidCallback onToggle;
  final VoidCallback onSelectAll;
  final ValueChanged<ReservationStatus> onStatusToggled;

  const StatusFilterSectionMobileEst({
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
        FiltreSectionMobileEst(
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
                  (status) => StatusChipEstWidget(
                    status: status,
                    isSelected: selectedStatuses.contains(status),
                    onTap: () => onStatusToggled(status),
                  ),
                )
                .toList(),
          ),
        ],
      ],
    );
  }
}


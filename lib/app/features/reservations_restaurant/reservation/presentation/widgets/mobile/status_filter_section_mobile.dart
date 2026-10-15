import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class StatusFilterSectionMobile extends StatelessWidget {
  final bool showStatusFilter;
  final List<ReservationStatus> selectedStatuses;
  final VoidCallback onToggle;
  final VoidCallback onSelectAll;
  final ValueChanged<List<ReservationStatus>> onSelectionChanged;

  const StatusFilterSectionMobile({
    super.key,
    required this.showStatusFilter,
    required this.selectedStatuses,
    required this.onToggle,
    required this.onSelectAll,
    required this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FiltreSectionMobile(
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
          StatusMenuFiltreWidget(
            selectedStatuses: selectedStatuses,
            onSelectionChanged: onSelectionChanged,
          ),
        ],
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DateFilterSectionMobileEst extends StatelessWidget {
  final bool showDateFilter;
  final VoidCallback onToggle;
  final VoidCallback onResetAll;
  final DateFilterHelper dateFilterHelper;
  final VoidCallback onDateFilterChanged;

  const DateFilterSectionMobileEst({
    super.key,
    required this.showDateFilter,
    required this.onToggle,
    required this.onResetAll,
    required this.dateFilterHelper,
    required this.onDateFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        FiltreSectionMobileEst(
          title: Localized.of(context).by_date,
          onTap: onToggle,
          trailing: Container(
            padding: AppPaddings.allOffsetSmallPadding,
            child: InkWell(
              onTap: onResetAll,
              child: Text(
                Localized.of(context).all,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
        ),
        if (showDateFilter) ...[
          18.h.verticalSpace,
          CommonDateFilterSection(
            dateFilterHelper: dateFilterHelper,
            onDateFilterChanged: onDateFilterChanged,
            layout: DateFilterLayout.wrap,
            showCustomText: false,
          ),
        ],
      ],
    );
  }
}


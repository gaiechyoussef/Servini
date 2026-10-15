import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/common/date_filter_section.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/widgets/mobile/filtre_section_mobile.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/generated/l10n.dart';

class DateFilterSectionMobile extends StatelessWidget {
  final bool showDateFilter;
  final VoidCallback onToggle;
  final VoidCallback onResetAll;
  final DateFilterHelper dateFilterHelper;
  final VoidCallback onDateFilterChanged;

  const DateFilterSectionMobile({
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
        FiltreSectionMobile(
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


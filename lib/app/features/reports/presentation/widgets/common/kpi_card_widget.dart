import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/app/features/reports/domain/entities/kpi_entity.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class KPICardWidget extends StatelessWidget {
  final KPIEntity kpi;

  const KPICardWidget({
    super.key,
    required this.kpi,
  });

  String _getLocalizedLabel(BuildContext context, String labelKey) {
    final localized = Localized.of(context);
    switch (labelKey) {
      case 'All Reservations':
        return localized.all_reservations;
      case 'All Reservations':
        return localized.all_reservations;
      case 'occupancy_rate':
        return localized.occupancy_rate;
      case 'wastage_ratio':
        return localized.wastage_ratio;
      case 'gross_margin':
        return localized.gross_margin;
      case 'gross_margin_rate':
        return localized.gross_margin_rate;
      case 'total_number_of_tickets':
        return localized.total_number_of_tickets;
      case 'average_ticket':
        return localized.average_ticket;
      case 'return_cancellation_rate':
        return localized.return_cancellation_rate;
      case 'overall_discount_rate':
        return localized.overall_discount_rate;
      default:
        return labelKey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.whiteColor : AppColors.blackColor;
    final bgColor = isDark ? AppColors.black252836 : AppColors.whiteColor;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDark ? AppColors.grey4A4A4A : AppColors.greyD0D0D0,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                kpi.iconPath,
                width: 40.w,
                height: 40.h,
              ),
              8.w.horizontalSpace,
              Flexible(
                child: Text(
                  _getLocalizedLabel(context, kpi.label),
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          8.h.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  '${kpi.value.toStringAsFixed(kpi.value.truncateToDouble() == kpi.value ? 0 : 1)}${kpi.unit ?? ''}',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (kpi.percentageChange != null) ...[
                8.w.horizontalSpace,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 6.w,
                    vertical: 2.h,
                  ),
                  decoration: BoxDecoration(
                    color: kpi.isPositiveChange
                        ? AppColors.greenDEF6DA
                        : AppColors.redFEE3E3,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        kpi.isPositiveChange
                            ? Icons.arrow_upward
                            : Icons.arrow_downward,
                        size: 12.sp,
                        color: kpi.isPositiveChange
                            ? AppColors.green0B8A00
                            : AppColors.redC71026,
                      ),
                      2.w.horizontalSpace,
                      Text(
                        '${kpi.isPositiveChange ? '+' : ''}${kpi.percentageChange!.toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: kpi.isPositiveChange
                              ? AppColors.green0B8A00
                              : AppColors.redC71026,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

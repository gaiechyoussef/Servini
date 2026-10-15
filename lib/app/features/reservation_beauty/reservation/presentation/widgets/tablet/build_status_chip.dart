import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class StatusChipEstWidget extends StatelessWidget {
  final ReservationStatus status;
  final bool isSelected;
  final VoidCallback onTap;

  const StatusChipEstWidget({
    Key? key,
    required this.status,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final statusColor = status.getStatusColor();
    final statusText = status.getStatusText();

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.allOffsetSmallPadding,
        decoration: BoxDecoration(
          borderRadius: AppBorderRadius.regularBorderRadius,
          border: Border.all(
              color: isSelected ? statusColor : AppColors.greyD0D0D0,
              width: 2.r),
          color: isSelected ? statusColor : AppColors.greyF7F7F7,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
                width: 20.w, height: 20.h, child: status.getStatusIconBlack()),
            6.h.horizontalSpace,
            Text(statusText,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.black080D1C,
                    fontSize: 13.sp)),
          ],
        ),
      ),
    );
  }
}

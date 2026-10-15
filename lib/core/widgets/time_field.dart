import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/generated/l10n.dart';

class TimeField extends StatelessWidget {
  const TimeField({
    required this.time,
    required this.isFrom,
    required this.day,
    this.shiftIndex,
    this.enabled = true,
    required this.onTap,
    required this.timeFieldKeys,
    this.globalKey,
    super.key,
  });

  final TimeOfDay time;
  final bool isFrom;
  final String day;
  final int? shiftIndex;
  final bool enabled;
  final Map<String, GlobalKey<State<StatefulWidget>>> timeFieldKeys;
  final void Function(String fieldKey, GlobalKey fieldGlobalKey)? onTap;
  final GlobalKey? globalKey;

  @override
  Widget build(BuildContext context) {
    // Create field key based on whether it's a shift-based time or regular time
    String fieldKey;
    if (shiftIndex != null) {
      // For shift-based times: day_shiftIndex_from/to
      fieldKey = '${day}_${shiftIndex}_${isFrom ? 'from' : 'to'}';
    } else {
      // For regular times: day_From/To
      fieldKey =
          '${day}_${isFrom ? Localized.of(context).from : Localized.of(context).to}';
    }

    // Use the provided globalKey if available, otherwise get/create one from the map
    GlobalKey fieldGlobalKey = globalKey ??
        getFieldKey(
          fieldKey: fieldKey,
          timeFieldKeys: timeFieldKeys,
        );

    return GestureDetector(
      key: fieldGlobalKey,
      onTap: enabled
          ? () {
              onTap?.call(fieldKey, fieldGlobalKey);
            }
          : null,
      child: Container(
        width: 160.w,
        height: 38.h,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.blue64748B,
            width: 1,
          ),
          borderRadius: AppBorderRadius.regularBorderRadius,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              formatTime(time),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.blue64748B,
                    fontSize: 12.sp,
                  ),
            ),
            SvgPicture.asset(AppImages.clockIconPath)
          ],
        ),
      ),
    );
  }
}

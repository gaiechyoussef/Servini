import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class AppSwitchWidget extends StatefulWidget {
  const AppSwitchWidget({
    required this.isActive,
    required this.switchValueUpdated,
    super.key,
  });
  final bool isActive;
  final Function(bool isActive)? switchValueUpdated;
  @override
  State<AppSwitchWidget> createState() => _AppSwitchWidgetState();
}

class _AppSwitchWidgetState extends State<AppSwitchWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.w,
      height: 20.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: FittedBox(
        fit: BoxFit.contain,
        child: CupertinoSwitch(
          value: widget.isActive,
          onChanged: (value) {
            widget.switchValueUpdated?.call(value);
          },
          activeTrackColor: AppColors.secondaryColor,
        ),
      ),
    );
  }
}

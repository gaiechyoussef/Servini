import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

class SideMenuItem extends StatelessWidget {
  final String title;
  final String iconPath;
  final bool isSelected;
  final bool isCollapsed;
  final VoidCallback onTap;

  const SideMenuItem({
    Key? key,
    required this.title,
    required this.iconPath,
    required this.isSelected,
    this.isCollapsed = false,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.read<MainAppBloc>().state.isDarkMode;
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12.h),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryColor.withValues(alpha: .18)
                  : Colors.transparent,
              border: isSelected
                  ? Border(
                      right: BorderSide(
                        color: AppColors.primaryColor,
                        width: 5.w,
                      ),
                    )
                  : null,
            ),
            child: isCollapsed
                ? Center(
                    child: ThemedSvg(
                      iconPath,
                      width: 24.w,
                      height: 24.h,
                      colorFilter: ColorFilter.mode(
                        isSelected
                            ? AppColors.primaryColor
                            : isDarkMode
                                ? AppColors.whiteColor
                                : AppColors.blue64748B,
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                : Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 16.w),
                        child: SizedBox(
                          width: 25.w,
                          child: ThemedSvg(
                            iconPath,
                            width: 20.w,
                            height: 20.h,
                            colorFilter: ColorFilter.mode(
                              isSelected
                                  ? AppColors.primaryColor
                                  : isDarkMode
                                      ? AppColors.whiteColor
                                      : AppColors.blue64748B,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                      12.w.horizontalSpace,
                      Expanded(
                        child: Text(
                          title,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: isSelected
                                        ? AppColors.primaryColor
                                        : isDarkMode
                                            ? AppColors.whiteColor
                                            : AppColors.blue64748B,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

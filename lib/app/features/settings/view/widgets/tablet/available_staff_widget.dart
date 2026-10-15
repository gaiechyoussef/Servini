import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/domain/entities/staff_entity.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';

class AvailableStaffWidget extends StatelessWidget {
  const AvailableStaffWidget({
    required this.staffList,
    super.key,
  });
  final List<StaffEntity> staffList;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(
        children: staffList
            .map((staff) => Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      margin: EdgeInsets.only(right: 12.w),
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: const Color(0xFFEBEEF1)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.blackColor.withValues(alpha: .05),
                            blurRadius: 4.r,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 48.w,
                            height: 48.h,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEBEEF1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                staff.staffName
                                    .toString()
                                    .split(" ")
                                    .map((e) => e.isNotEmpty ? e[0] : "")
                                    .join("")
                                    .toUpperCase(),
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF1C1C1C),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                staff.staffName ?? placeHolder,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF1C1C1C),
                                ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                staff.roleName ?? placeHolder,
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (staff.isSelected)
                      Positioned(
                        right: 12.w + 2.w,
                        top: -10.h,
                        child: Container(
                          width: 24.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D8847),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 1.5.w,
                            ),
                          ),
                          child: Icon(
                            Icons.check,
                            size: 18.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ))
            .toList(),
      ),
    ]);
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/domain/entities/role_entity.dart';
import 'package:srp/config/colors/app_colors.dart';

class RoleSelectionWidget extends StatelessWidget {
  const RoleSelectionWidget({
    required this.roles,
    required this.onRoleTapped,
    super.key,
  });
  final List<RoleEntity> roles;
  final Function(int tappedRoleIndex) onRoleTapped;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: roles.asMap().entries.map(
        (entry) {
          int index = entry.key;
          RoleEntity role = entry.value;
          return Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: GestureDetector(
              onTap: () => onRoleTapped.call(index),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
                decoration: BoxDecoration(
                  color: role.isSelected
                      ? AppColors.secondaryColor
                      : AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: role.isSelected
                        ? AppColors.secondaryColor
                        : AppColors.greyEBEEF1,
                  ),
                ),
                child: Text(
                  role.roleName,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: role.isSelected
                        ? AppColors.whiteColor
                        : AppColors.black1C1C1C,
                  ),
                ),
              ),
            ),
          );
        },
      ).toList(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/generated/l10n.dart';

class UserProfileCard extends StatelessWidget {
  final String userName;
  final String userId;
  final String? avatarUrl;

  const UserProfileCard({
    Key? key,
    required this.userName,
    required this.userId,
    this.avatarUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.grey4A4A4A,
          width: 1,
        ),
        borderRadius: AppBorderRadius.normalBorderRadius,
      ),
      child: Row(
        children: [
          _buildAvatar(),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildUserInfo(context),
          ),
          _buildActiveStatus(context),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return CircleAvatar(
      radius: 24.r,
      backgroundColor: AppColors.blue64748B,
      backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
      child: avatarUrl == null
          ? Icon(
              Icons.person,
              color: AppColors.whiteColor,
              size: 28.sp,
            )
          : null,
    );
  }

  Widget _buildUserInfo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${Localized.of(context).good_morning} 👋',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 10.sp,
              ),
        ),
        SizedBox(height: 4.h),
        Text(
          userName,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
        ),
        SizedBox(height: 2.h),
        Text(
          userId,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 10.sp,
              ),
        ),
      ],
    );
  }

  Widget _buildActiveStatus(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: .2),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.circle,
            color: Colors.green,
            size: 8.sp,
          ),
          SizedBox(width: 4.w),
          Text(
            Localized.of(context).account_active,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.green,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}

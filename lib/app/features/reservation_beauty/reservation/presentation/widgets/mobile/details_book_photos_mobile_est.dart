import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class DetailsBookPhotosSectionMobileEst extends StatelessWidget {
  const DetailsBookPhotosSectionMobileEst({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Client photos', style: Theme.of(context).textTheme.bodySmall),
        12.h.verticalSpace,
        Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: List.generate(4, (index) {
            return CircleAvatar(
              radius: 26.r,
              backgroundColor: AppColors.greyF9F9FA,
              child:
                  const Icon(Icons.person_outline, color: AppColors.grey676767),
            );
          }),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class DetailsBookPhotosTabletEst extends StatelessWidget {
  const DetailsBookPhotosTabletEst({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Client photos',
          style: Theme.of(context).textTheme.displayMedium,
        ),
        16.h.verticalSpace,
        Wrap(
          spacing: 16.w,
          children: List.generate(4, (index) {
            return CircleAvatar(
              radius: 24.r,
              backgroundColor: AppColors.greyD0D0D0,
              child: const Icon(Icons.person, color: AppColors.whiteColor),
            );
          }),
        ),
      ],
    );
  }
}


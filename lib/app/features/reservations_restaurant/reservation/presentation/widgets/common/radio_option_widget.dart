import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';

class CustomRadioGroup extends StatelessWidget {
  final String? groupValue;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  const CustomRadioGroup({
    super.key,
    required this.groupValue,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey8E8E8E),
        borderRadius: AppBorderRadius.mediumBorderRadius,
      ),
      child: Column(
        children: List.generate(
          options.length,
          (index) => Column(
            children: [
              InkWell(
                onTap: () => onChanged(options[index]),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 20.w,
                        height: 20.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: groupValue == options[index]
                                ? AppColors.orangeFF4B26
                                : Colors.grey.shade400,
                            width: 2.w,
                          ),
                        ),
                        child: groupValue == options[index]
                            ? Center(
                                child: Container(
                                  width: 10.w,
                                  height: 10.h,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.orangeFF4B26,
                                  ),
                                ),
                              )
                            : null,
                      ),
                      12.w.horizontalSpace,
                      Expanded(
                        child: Text(
                          options[index],
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.fontSize
                                        ?.sp,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (index < options.length - 1)
                Divider(height: 1.h, color: AppColors.grey676767),
            ],
          ),
        ),
      ),
    );
  }
}

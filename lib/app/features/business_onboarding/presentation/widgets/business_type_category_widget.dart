import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';

class BusinessTypeCategoryWidget extends StatelessWidget {
  final double? width;
  final double? height;
  final double borderWidth;
  final Widget image;
  final String title;
  final VoidCallback? onTap;
  final bool isSelected;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final double? imageSize;
  final EdgeInsetsGeometry? padding;
  final bool showCheckmark;

  const BusinessTypeCategoryWidget({
    super.key,
    this.width,
    this.height,
    this.borderWidth = 1.0,
    required this.title,
    this.onTap,
    this.isSelected = false,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.imageSize,
    this.padding,
    this.showCheckmark = false,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.whiteF4F4F4,
            border: Border.all(
              color: borderColor ?? AppColors.transparentColor,
              width: borderWidth,
            ),
            boxShadow: isSelected
                ? [
                    const BoxShadow(
                      color: Color(0x80000000),
                      offset: Offset(0, 1),
                      blurRadius: 20,
                      spreadRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      child: SizedBox.expand(
                        child: FittedBox(
                          fit: BoxFit.fill,
                          child: image,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: backgroundColor ?? AppColors.whiteF4F4F4,
                        borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(12),
                            bottomLeft: Radius.circular(12))),
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            color: textColor ?? AppColors.black080D1C,
                            fontSize: 12,
                          ),
                      textAlign: TextAlign.left,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                ],
              ),
              if (showCheckmark)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.secondaryColor
                            : AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(4.r)),
                    child: const Icon(
                      Icons.check,
                      color: AppColors.whiteColor,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
        ));
  }
}

import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';

class BusinessLocationCard extends StatelessWidget {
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

  const BusinessLocationCard({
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
              color: isSelected
                  ? AppColors.primaryColor
                  : (borderColor ?? AppColors.black080D1C),
              width: borderWidth,
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                child: image,
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryColor
                        : (borderColor ?? AppColors.black080D1C),
                    borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(12),
                        bottomLeft: Radius.circular(12))),
                padding: const EdgeInsets.all(12),
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.whiteColor,
                        fontSize: 12,
                      ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          ),
        ));
  }
}

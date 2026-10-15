import 'package:flutter/material.dart';
import 'package:srp/app/features/kds/domain/chief_special_category_entity.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';

class TabletChiefSpecialCategoryWidget extends StatelessWidget {
  const TabletChiefSpecialCategoryWidget({
    required this.category,
    required this.onCategoryTapped,
    super.key,
  });
  final ChiefSpecialCategoryEntity category;
  final VoidCallback onCategoryTapped;

  @override
  Widget build(BuildContext context) {
    final isSelected = category.isSelected ?? false;

    return GestureDetector(
      onTap: onCategoryTapped,
      child: Opacity(
        opacity: isSelected ? 1.0 : 0.7,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.blackE3E3E3,
            borderRadius: AppBorderRadius.mediumBorderRadius,
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    child: Image.asset(
                      AppImages.tabletBgImagePlaceHolder,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: onCategoryTapped,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.blue
                              : Colors.white.withValues(alpha: .8),
                          borderRadius: BorderRadius.circular(8),
                          border: isSelected
                              ? null
                              : Border.all(
                                  color: Colors.grey.shade300,
                                  width: 2,
                                ),
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 20,
                              )
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  category.categoryName ?? placeHolder,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

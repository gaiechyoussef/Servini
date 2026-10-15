import 'package:flutter/material.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/generated/l10n.dart';

class TabletSideBarBgImagePlaceholder extends StatelessWidget {
  const TabletSideBarBgImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        Container(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AppImages.authBackgroundImagePlaceholder,
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Image.asset(
            AppImages.multipleStaffImagePath,
            fit: BoxFit.contain,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 30.0, top: 48, right: 200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Localized.of(context).centralize,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: AppColors.whiteColor,
                    ),
              ),
              Text(
                Localized.of(context).your,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 48,
                      fontWeight: FontWeight.w600,
                      color: AppColors.whiteColor,
                    ),
              ),
              Text(
                Localized.of(context).restaurant,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: AppColors.whiteColor,
                    ),
              ),
              Text(
                'Lorem ipsum dolor sit amet,\nvLorem ipsum dolor sit amet,\nconsectetur adipiscing elit, sed \nconsectetur adipiscing elit, sed do\nconsectetur  elit, sed do\nconsectetur adipiscing , sed do\nconsectetur adipiscing elit, sed do\nconsectetur  elit, sed do',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: 15,
                      height: 1.3,
                    ),
              ),
            ],
          ),
        )
      ],
    );
  }
}

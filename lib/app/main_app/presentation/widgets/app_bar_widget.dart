import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_event.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/text_sizes/app_text_size.dart';
import 'package:srp/core/controllers/menu_app_bloc.dart';
import 'package:intl/intl.dart';
import 'package:srp/core/singletons/store_manager.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final bool isMobile;

  const AppBarWidget({
    Key? key,
    this.isMobile = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      automaticallyImplyLeading: false,
      title:
          isMobile ? _buildMobileAppBar(context) : _buildTabletAppBar(context),
      toolbarHeight: 80.h,
    );
  }

  Widget _buildMobileAppBar(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 12.w),
        Row(
          children: [
            Container(
              width: 35.w,
              height: 42.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                image: const DecorationImage(
                  image: AssetImage(
                    AppImages.sampleBusiness,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('BowlinRoll',
                      style: Theme.of(context).textTheme.displayMedium),
                  SizedBox(height: 4.h),
                  Text(
                    'Rue touristique Sousse',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
        const Spacer(),
        Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: AppColors.greyF0F0F0,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Stack(
            children: [
              Center(
                child: SvgPicture.asset(
                  AppImages.notificationsIconPath,
                  width: 20.w,
                  height: 20.h,
                ),
              ),
              Positioned(
                right: 8.w,
                top: 8.h,
                child: Container(
                  width: 8.w,
                  height: 8.h,
                  decoration: const BoxDecoration(
                    color: AppColors.redE14D5A,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        GestureDetector(
          onTap: () {
            context.read<MenuAppBloc>().add(const ToggleMobileMenu());
          },
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: AppColors.greyF0F0F0,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: Icon(
                Icons.menu,
                size: 20.w,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabletAppBar(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 35.w,
          height: 42.h,
          decoration: BoxDecoration(
            color: AppColors.blackE3E3E3,
            borderRadius: BorderRadius.circular(8.r),
            image: const DecorationImage(
              image: AssetImage(
                AppImages.sampleBusiness,
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                StoreManager.instance.storeName,
                style: Theme.of(context).textTheme.displayMedium,
              ),
            ],
          ),
        ),
        Container(
          height: 40.h,
          width: 350.w,
          decoration: BoxDecoration(
            color: AppColors.greyF9FAFB,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: Localized.of(context).search_here,
              hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: AppTextSize.bodyTextSize,
                    color: AppColors.blue64748B,
                  ),
              prefixIcon: Icon(
                Icons.search,
                size: 20.w,
                color: AppColors.secondaryColor,
              ),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            ),
          ),
        ),
        35.w.horizontalSpace,
        Row(
          children: [
            Center(
              child: Container(
                width: 45.w,
                height: 45.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.read<MainAppBloc>().state.isDarkMode
                      ? AppColors.blackColor
                      : AppColors.whiteF4F4F4,
                ),
                child: Center(
                  child: ThemedSvg(
                    AppImages.calendarIcon,
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
              ),
            ),
            5.w.horizontalSpace,
            Text(
              DateFormat('EEE, dd MMM yyyy').format(DateTime.now()),
              style: Theme.of(context).textTheme.titleSmall,
            ),
            10.w.horizontalSpace,
            Text(
              '-',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            10.w.horizontalSpace,
            Center(
              child: Container(
                width: 45.w,
                height: 45.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.read<MainAppBloc>().state.isDarkMode
                      ? AppColors.blackColor
                      : AppColors.whiteF4F4F4,
                ),
                child: Center(
                  child: ThemedSvg(
                    AppImages.clockIconPath,
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
              ),
            ),
            5.w.horizontalSpace,
            Text(
              DateFormat('hh:mm a').format(
                DateTime.now(),
              ),
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ],
        ),
        SizedBox(width: 16.w),
        BlocBuilder<MainAppBloc, MainAppState>(
          builder: (context, state) {
            return GestureDetector(
              onTap: () {
                context.read<MainAppBloc>().add(ToggleThemeEvent());
              },
              child: Icon(
                state.isDarkMode ? Icons.dark_mode : Icons.wb_sunny,
                size: 20.w,
                color: AppColors.blue64748B,
              ),
            );
          },
        ),
        const Spacer(),
        BlocBuilder<MainAppBloc, MainAppState>(
          builder: (context, state) {
            final currentLanguage = state.appLocale?.languageCode ?? 'en';
            final languageDisplay = _getLanguageDisplay(currentLanguage);

            return PopupMenuButton<String>(
              onSelected: (languageCode) {
                context.read<MainAppBloc>().add(
                      UpdateLanguageEvent(context, languageCode),
                    );
              },
              offset: Offset(0, 45.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              itemBuilder: (BuildContext context) => [
                _buildLanguageMenuItem('en', 'English', currentLanguage),
                _buildLanguageMenuItem('fr', 'Français', currentLanguage),
                _buildLanguageMenuItem('ar', 'العربية', currentLanguage),
              ],
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      languageDisplay,
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontSize: 16,
                              ),
                    ),
                    4.w.horizontalSpace,
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      size: 16.w,
                      color: context.read<MainAppBloc>().state.isDarkMode
                          ? AppColors.whiteColor
                          : AppColors.blackColor,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        SizedBox(width: 8.w),
        SvgPicture.asset(AppImages.notificationsIconPath),
        SizedBox(width: 8.w),
        Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: AppColors.primaryColor.withAlpha(18),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Text(
              'A',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 25.sp,
                    color: AppColors.primaryColor,
                  ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Icon(
              Icons.lock_open,
              size: 20.w,
              color: AppColors.whiteColor,
            ),
          ),
        ),
      ],
    );
  }

  PopupMenuItem<String> _buildLanguageMenuItem(
    String languageCode,
    String languageName,
    String currentLanguage,
  ) {
    final isSelected = currentLanguage == languageCode;

    return PopupMenuItem<String>(
      value: languageCode,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            languageName,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? AppColors.primaryColor : null,
            ),
          ),
          if (isSelected)
            const Icon(
              Icons.check,
              size: 18,
              color: AppColors.primaryColor,
            ),
        ],
      ),
    );
  }

  String _getLanguageDisplay(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'En';
      case 'fr':
        return 'Fr';
      case 'ar':
        return 'ع';
      default:
        return 'En';
    }
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}

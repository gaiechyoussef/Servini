import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_event.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/app/main_app/presentation/widgets/expandable_option_item.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/generated/l10n.dart';

class ExpandableOptionsWidget extends StatelessWidget {
  final bool isHelpExpanded;
  final bool isLanguageExpanded;
  final bool isProfileExpanded;
  final bool isDarkModeExpanded;
  final bool isSettingsExpanded;
  final VoidCallback onHelpTap;
  final VoidCallback onLanguageTap;
  final VoidCallback onProfileTap;
  final VoidCallback onDarkModeTap;
  final VoidCallback onSettingsTap;

  const ExpandableOptionsWidget({
    Key? key,
    required this.isHelpExpanded,
    required this.isLanguageExpanded,
    required this.isProfileExpanded,
    required this.isDarkModeExpanded,
    required this.isSettingsExpanded,
    required this.onHelpTap,
    required this.onLanguageTap,
    required this.onProfileTap,
    required this.onDarkModeTap,
    required this.onSettingsTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localized = Localized.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.whiteColor.withValues(alpha: .03),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          ExpandableOptionItem(
            icon: Icons.help_outline,
            title: localized.help_and_assistance,
            isExpanded: isHelpExpanded,
            onTap: onHelpTap,
          ),
          _buildDivider(),
          ExpandableOptionItem(
            icon: Icons.language,
            title: localized.language_option,
            isExpanded: isLanguageExpanded,
            onTap: onLanguageTap,
            expandedContent: isLanguageExpanded
                ? BlocBuilder<MainAppBloc, MainAppState>(
                    builder: (context, state) {
                      final currentLanguage =
                          state.appLocale?.languageCode ?? 'en';
                      return Column(
                        children: [
                          _buildLanguageOption(
                            context,
                            'en',
                            'English',
                            currentLanguage,
                          ),
                          SizedBox(height: 8.h),
                          _buildLanguageOption(
                            context,
                            'fr',
                            'Français',
                            currentLanguage,
                          ),
                          SizedBox(height: 8.h),
                          _buildLanguageOption(
                            context,
                            'ar',
                            'العربية',
                            currentLanguage,
                          ),
                        ],
                      );
                    },
                  )
                : null,
          ),
          _buildDivider(),
          ExpandableOptionItem(
            icon: Icons.person_outline,
            title: localized.profile,
            isExpanded: isProfileExpanded,
            onTap: onProfileTap,
          ),
          _buildDivider(),
          ExpandableOptionItem(
            icon: Icons.dark_mode_outlined,
            title: localized.dark_mode,
            isExpanded: isDarkModeExpanded,
            onTap: onDarkModeTap,
            expandedContent: isDarkModeExpanded
                ? BlocBuilder<MainAppBloc, MainAppState>(
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            state.isDarkMode
                                ? localized.dark_mode
                                : 'Light mode',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 12.sp,
                                  color: AppColors.grey848584,
                                ),
                          ),
                          AppSwitchWidget(
                            isActive: state.isDarkMode,
                            switchValueUpdated: (value) {
                              context
                                  .read<MainAppBloc>()
                                  .add(ToggleThemeEvent());
                            },
                          ),
                        ],
                      );
                    },
                  )
                : null,
          ),
          _buildDivider(),
          ExpandableOptionItem(
            icon: Icons.settings_outlined,
            title: localized.settings_and_confidentiality,
            isExpanded: isSettingsExpanded,
            onTap: onSettingsTap,
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.grey676767.withAlpha(50),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    String languageCode,
    String languageName,
    String currentLanguage,
  ) {
    final isSelected = currentLanguage == languageCode;
    return GestureDetector(
      onTap: () {
        context.read<MainAppBloc>().add(
              UpdateLanguageEvent(context, languageCode),
            );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor.withAlpha(30)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              languageName,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 12.sp,
                    color: isSelected
                        ? AppColors.primaryColor
                        : AppColors.grey848584,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                size: 16.sp,
                color: AppColors.primaryColor,
              ),
          ],
        ),
      ),
    );
  }
}

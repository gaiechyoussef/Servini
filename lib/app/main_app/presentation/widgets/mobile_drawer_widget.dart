import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/main_app/presentation/widgets/drawer_header_widget.dart';
import 'package:srp/app/main_app/presentation/widgets/expandable_options_widget.dart';
import 'package:srp/app/main_app/presentation/widgets/menu_grid_widget.dart';
import 'package:srp/app/main_app/presentation/widgets/user_profile_card.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/controllers/menu_app_bloc.dart';
import 'package:srp/generated/l10n.dart';

class MobileDrawer extends StatefulWidget {
  const MobileDrawer({Key? key}) : super(key: key);

  @override
  State<MobileDrawer> createState() => _MobileDrawerState();
}

class _MobileDrawerState extends State<MobileDrawer> {
  bool _showAllMenuItems = false;
  bool _isHelpExpanded = false;
  bool _isLanguageExpanded = false;
  bool _isProfileExpanded = false;
  bool _isDarkModeExpanded = false;
  bool _isSettingsExpanded = false;

  @override
  Widget build(BuildContext context) {
    final localized = Localized.of(context);

    return BlocBuilder<MenuAppBloc, MenuAppState>(
      builder: (context, state) {
        if (state is MenuAppLoaded) {
          final visibleMenuItems = _showAllMenuItems
              ? state.menuItems
              : state.menuItems.take(9).toList();

          return Drawer(
            width: MediaQuery.of(context).size.width,
            child: SafeArea(
              child: Column(
                children: [
                  const DrawerHeaderWidget(),
                  const UserProfileCard(
                    userName: 'Ahmed Khalifa',
                    userId: '0079990001863480238',
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          MenuGridWidget(
                            menuItems: visibleMenuItems,
                            selectedItem: state.selectedItem,
                          ),
                          if (state.menuItems.length > 9)
                            _buildSeeMoreButton(localized),
                          SizedBox(height: 24.h),
                          ExpandableOptionsWidget(
                            isHelpExpanded: _isHelpExpanded,
                            isLanguageExpanded: _isLanguageExpanded,
                            isProfileExpanded: _isProfileExpanded,
                            isDarkModeExpanded: _isDarkModeExpanded,
                            isSettingsExpanded: _isSettingsExpanded,
                            onHelpTap: () => setState(
                                () => _isHelpExpanded = !_isHelpExpanded),
                            onLanguageTap: () => setState(() =>
                                _isLanguageExpanded = !_isLanguageExpanded),
                            onProfileTap: () => setState(
                                () => _isProfileExpanded = !_isProfileExpanded),
                            onDarkModeTap: () => setState(() =>
                                _isDarkModeExpanded = !_isDarkModeExpanded),
                            onSettingsTap: () => setState(() =>
                                _isSettingsExpanded = !_isSettingsExpanded),
                          ),
                          SizedBox(height: 24.h),
                        ],
                      ),
                    ),
                  ),
                  _buildLogoutButton(localized),
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildSeeMoreButton(Localized localized) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _showAllMenuItems = !_showAllMenuItems;
          });
        },
        child: Text(
          _showAllMenuItems ? localized.see_less : localized.see_more,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.whiteColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(Localized localized) {
    return Container(
      margin: EdgeInsets.all(16.w),
      child: ElevatedButton(
        onPressed: () {
          //!tODO: Handle logout
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor.withAlpha(10),
          foregroundColor: AppColors.primaryColor,
          minimumSize: Size(double.infinity, 50.h),
          shape: const RoundedRectangleBorder(
            borderRadius: AppBorderRadius.normalBorderRadius,
            side: BorderSide(
              color: AppColors.primaryColor,
              width: 1,
            ),
          ),
          elevation: 0,
        ),
        child: Text(
          localized.log_out,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.red,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/controllers/menu_app_bloc.dart';
import 'package:srp/app/main_app/presentation/widgets/side_menu_item.dart';
import 'package:srp/generated/l10n.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({
    required this.onSelectedItemIndex,
    Key? key,
  }) : super(key: key);
  final Function(int selectedIndex) onSelectedItemIndex;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MenuAppBloc, MenuAppState>(
      builder: (context, state) {
        if (state is MenuAppLoaded) {
          final isCollapsed = state.isSideMenuCollapsed;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: isCollapsed ? 80.w : 260.w,
            height: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: context.read<MainAppBloc>().state.isDarkMode
                    ? AppColors.grey676767
                    : AppColors.blackE3E3E3,
                width: 1,
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r),
                topRight: Radius.circular(8.r),
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: state.menuItems.length,
                    itemBuilder: (context, index) {
                      final item = state.menuItems[index];
                      final isSelected = state.selectedItem == item.name;

                      return SideMenuItem(
                        title: item.name,
                        iconPath: item.iconPath,
                        isSelected: isSelected,
                        isCollapsed: isCollapsed,
                        onTap: () {
                          context.read<MenuAppBloc>().add(
                                SelectMenuItem(item.name),
                              );
                          onSelectedItemIndex.call(index);
                        },
                      );
                    },
                  ),
                ),
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.blackE3E3E3,
                ),
                _buildToggleButton(context, isCollapsed),
                _buildLogoSection(context, isCollapsed),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildToggleButton(BuildContext context, bool isCollapsed) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
      child: Row(
        mainAxisAlignment:
            isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.end,
        children: [
          IconButton(
            onPressed: () {
              context.read<MenuAppBloc>().add(const ToggleSideMenu());
            },
            icon: Icon(
              isCollapsed ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
              color: AppColors.blue64748B,
              size: 12.sp,
            ),
            tooltip: isCollapsed ? 'Expand menu' : 'Collapse menu',
          ),
        ],
      ),
    );
  }

  Widget _buildLogoSection(BuildContext context, bool isCollapsed) {
    final localized = Localized.of(context);

    return Container(
      padding: EdgeInsets.all(isCollapsed ? 12.w : 24.w),
      child: isCollapsed
          ? Center(
              child: SvgPicture.asset(
                AppImages.appIconWithFilledBagroundIconPath,
                width: 40.w,
                height: 40.h,
              ),
            )
          : Row(
              children: [
                SvgPicture.asset(
                  AppImages.appIconWithFilledBagroundIconPath,
                  width: 40.w,
                  height: 40.h,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SRP',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.primaryColor,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        localized.streamline_your_operation,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.primaryColor,
                              fontSize: 11.sp,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

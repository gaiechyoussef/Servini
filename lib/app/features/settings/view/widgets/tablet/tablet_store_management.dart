import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_store_basic_informations_tab.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_store_hours_tab.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_social_media_links_tab.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_store_profile_data_widget.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_store_shift_tab.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/tab_item_widget.dart';
import 'package:srp/generated/l10n.dart';

class TabletStoreManagement extends StatefulWidget {
  const TabletStoreManagement({super.key});

  @override
  State<TabletStoreManagement> createState() => _TabletStoreManagementState();
}

class _TabletStoreManagementState extends State<TabletStoreManagement>
    with TickerProviderStateMixin {
  late TabController storeTabController;
  @override
  void initState() {
    super.initState();
    storeTabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
  }

  @override
  void dispose() {
    super.dispose();
    storeTabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      AppImages.tabletBgImagePlaceHolder,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 40.h,
                right: 20.w,
                child: SizedBox(
                  width: 161.w,
                  height: 40.h,
                  child: OutlinedButton.icon(
                    iconAlignment: IconAlignment.end,
                    onPressed: () {},
                    label: Text(
                      Localized.of(context).change_cover,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.blackColor,
                          ),
                    ),
                    icon: SvgPicture.asset(
                      AppImages.cameraIconPath,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 100.h,
                left: 0,
                right: 0,
                bottom: 0,
                child: SingleChildScrollView(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const TabletStoreProfileDataWidget(),
                      Flexible(
                        child: Container(
                          margin: EdgeInsets.only(left: 16.w, right: 16.w),
                          decoration: BoxDecoration(
                            color: context.read<MainAppBloc>().state.isDarkMode
                                ? AppColors.blackColor
                                : AppColors.whiteColor,
                            borderRadius: AppBorderRadius.regularBorderRadius,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TabBar(
                                controller: storeTabController,
                                isScrollable: true,
                                tabs: [
                                  Tab(
                                    child: TabItemWidget(
                                      text: Localized.of(context).basic,
                                      index: 0,
                                      tabController: storeTabController,
                                    ),
                                  ),
                                  Tab(
                                    child: TabItemWidget(
                                      text: Localized.of(context).hours,
                                      index: 1,
                                      tabController: storeTabController,
                                    ),
                                  ),
                                  Tab(
                                    child: TabItemWidget(
                                      text: Localized.of(context).shift,
                                      index: 2,
                                      tabController: storeTabController,
                                    ),
                                  ),
                                  Tab(
                                    child: TabItemWidget(
                                      text: Localized.of(context).social_media,
                                      index: 3,
                                      tabController: storeTabController,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.6,
                                child: TabBarView(
                                  controller: storeTabController,
                                  children: const [
                                    TabletStoreBasicInformationsTab(),
                                    BusinessHoursTab(),
                                    TabletStoreShiftTab(),
                                    TabletSocialMediaLinksTab(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

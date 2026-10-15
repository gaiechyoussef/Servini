import 'dart:core';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/general_config_view.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_store_management.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/tablet_table_management.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/zone_management_view.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/tab_item_widget.dart';

class SettingsScreenView extends StatefulWidget {
  const SettingsScreenView({super.key});

  @override
  State<SettingsScreenView> createState() =>
      _SettingsScreenViewState();
}

class _SettingsScreenViewState
    extends State<SettingsScreenView> with TickerProviderStateMixin {
  late TabController tabController;
  late TabController zonesTabController;
  bool isStatusActive = true;

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );

    zonesTabController = TabController(
      initialIndex: 0,
      length: 6,
      vsync: this,
    );
    tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    zonesTabController.dispose();
    super.dispose();
  }

  bool selectionMode = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10.r),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: AppBorderRadius.regularBorderRadius,
                border: Border.all(
                  color: AppColors.blackE3E3E3,
                  width: 2,
                ),
              ),
              width: MediaQuery.of(context).size.width, 
              height: 60.h,
              child: TabBar(
                controller: tabController,
                isScrollable: true,
                tabs: [
                  Tab(
                    child: TabItemWidget(
                      text: 'Genral config',
                      index: 0,
                      tabController: tabController,
                    ),
                  ),
                  Tab(
                    child: TabItemWidget(
                      text: 'Carré management',
                      index: 1,
                      tabController: tabController,
                    ),
                  ),
                  Tab(
                    child: TabItemWidget(
                      text: 'Table management',
                      index: 2,
                      tabController: tabController,
                    ),
                  ),
                  Tab(
                    child: TabItemWidget(
                      text: 'Store',
                      index: 3,
                      tabController: tabController,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (tabController.index == 2)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: AppBorderRadius.normalBorderRadius,
                  border: Border.all(color: AppColors.blackE3E3E3, width: 2),
                ),
                width: MediaQuery.of(context).size.width,
                height: 60.h,
                child: TabBar(
                  controller: zonesTabController,
                  isScrollable: true,
                  tabs: [
                    Tab(
                      child: TabItemWidget(
                        text: 'Roof Top',
                        index: 0,
                        tabController: zonesTabController,
                      ),
                    ),
                    Tab(
                      child: TabItemWidget(
                        text: 'Garden',
                        index: 1,
                        tabController: zonesTabController,
                      ),
                    ),
                    Tab(
                      child: TabItemWidget(
                        text: 'Terrace',
                        index: 2,
                        tabController: zonesTabController,
                      ),
                    ),
                    Tab(
                      child: TabItemWidget(
                        text: 'VIP Carré',
                        index: 3,
                        tabController: zonesTabController,
                      ),
                    ),
                    Tab(
                      child: TabItemWidget(
                        text: 'Piscine',
                        index: 4,
                        tabController: zonesTabController,
                      ),
                    ),
                    Tab(
                      child: TabItemWidget(
                        text: 'Parasol',
                        index: 5,
                        tabController: zonesTabController,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Flexible(
            child: Padding(
              padding: EdgeInsets.all(10.r),
              child: TabBarView(
                controller: tabController,
                children: const [
                  /// First tab - General config
                  GeneralConfigView(),

                  /// Second tab - Carré management
                  ZoneManagementView(),

                  /// Third tab - Table management with zones
                  TabletTableManagement(),

                  /// Fourth tab - Store with full screen content
                  TabletStoreManagement(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/tab_item_widget.dart';
import 'package:srp/generated/l10n.dart';

class ReservationMainScreenSport extends StatefulWidget {
  const ReservationMainScreenSport({super.key});

  @override
  State<ReservationMainScreenSport> createState() =>
      _ReservationMainScreenSportState();
}

class _ReservationMainScreenSportState extends State<ReservationMainScreenSport>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, initialIndex: 0, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: AppPaddings.allOffsetSmallPadding,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: AppBorderRadius.normalBorderRadius,
                border: Border.all(color: AppColors.blackE3E3E3, width: 2),
              ),
              width: MediaQuery.of(context).size.width,
              height: 60.h,
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                labelPadding: EdgeInsets.symmetric(horizontal: 4.w),
                dividerColor: Colors.transparent,
                indicatorColor: AppColors.primaryColor,
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                tabs: [
                  Tab(
                    child: TabItemWidget(
                      text: Localized.of(context).reservations,
                      index: 0,
                      tabController: _tabController,
                    ),
                  ),
                  Tab(
                    child: TabItemWidget(
                      text: Localized.of(context).settings,
                      index: 1,
                      tabController: _tabController,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: AppPaddings.allOffsetSmallPadding,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: AppBorderRadius.normalBorderRadius,
                  border: Border.all(color: AppColors.blackE3E3E3, width: 2.r),
                ),
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    ReservationSportTabletWidget(),
                    ConfigureSportTabletWidget(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

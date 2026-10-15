import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/kds/view/tablet/kds_details_view.dart';
import 'package:srp/app/features/kds/view/tablet/tablet_kds_departments_list_view.dart';
import 'package:srp/config/border_radius/app_border_radius.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/tab_item_widget.dart';
import 'package:srp/generated/l10n.dart';

class KdsView extends StatefulWidget {
  const KdsView({super.key});

  @override
  State<KdsView> createState() => _KdsViewState();
}

class _KdsViewState extends State<KdsView> with TickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    super.initState();
    tabController = TabController(
      initialIndex: 0,
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    super.dispose();
    tabController.dispose();
  }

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
                      text: Localized.of(context).configuration,
                      index: 0,
                      tabController: tabController,
                    ),
                  ),
                  Tab(
                    child: TabItemWidget(
                      text: Localized.of(context).kds,
                      index: 1,
                      tabController: tabController,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Flexible(
            child: TabBarView(
              controller: tabController,
              children: [
                TabletKdsDepartmentsListView(tabController: tabController),
                const KdsDetailsView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

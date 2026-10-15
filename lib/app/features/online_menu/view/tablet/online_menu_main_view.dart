import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/online_menu/view/tablet/online_menu_details_view.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/generated/l10n.dart';

class OnlineMenuMainView extends StatelessWidget {
  const OnlineMenuMainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => _buildMainListView(context),
        );
      },
    );
  }

  Widget _buildMainListView(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w).copyWith(top: 25.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Localized.of(context).online_menu,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          12.h.verticalSpace,
          Expanded(
            child: DataTableWidget(
              tableActions: [
                Localized.of(context).active,
                Localized.of(context).menu_name,
                Localized.of(context).category,
                Localized.of(context).items,
                Localized.of(context).action,
              ],
              columnWidths: {
                0: FixedColumnWidth(62.w),
              },
              items: [
                _buildTableRow(
                  context,
                  isActive: true,
                  menuName: 'Dine In , Take away',
                  category: 'Pizza , Burger, Plats',
                  items: '200',
                ),
                _buildTableRow(
                  context,
                  isActive: false,
                  menuName: 'Delivery',
                  category: 'Pizza , Burger, Plats',
                  items: '24',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  TableRow _buildTableRow(
    BuildContext context, {
    required bool isActive,
    required String menuName,
    required String category,
    required String items,
  }) {
    return TableRow(
      children: [
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Center(
              child: AppSwitchWidget(
                isActive: isActive,
                switchValueUpdated: (value) {},
              ),
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Text(
              menuName,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Text(
              category,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: Text(
              items,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        TableCell(
          child: Padding(
            padding: EdgeInsets.all(12.r),
            child: TextButton.icon(
              icon: const Icon(
                Icons.update,
                color: AppColors.whiteColor,
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const OnlineMenuDetailsView(),
                  ),
                );
              },
              label: const Text('Modifier'),
            ),
          ),
        ),
      ],
    );
  }
}

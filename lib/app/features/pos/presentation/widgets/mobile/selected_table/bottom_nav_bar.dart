import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/mobile_catalogue_sheet.dart';
import 'package:srp/config/colors/app_colors.dart';

class BottomNavBar extends StatelessWidget {
  final String tableNumber;

  const BottomNavBar({
    super.key,
    required this.tableNumber,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<POSManagerBloc, POSManagerState>(
      builder: (context, state) {
        final currentIndex =
            state is POSManagerActive ? state.selectedTableScreenPageIndex : 0;

        return Container(
          height: 70.h,
          decoration: BoxDecoration(
            color: AppColors.black212121,
            border: Border(
              top: BorderSide(
                color: AppColors.grey848584,
                width: 1,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                icon: Icons.restaurant,
                label: 'Table',
                index: 0,
                currentIndex: currentIndex,
                onTap: () {
                  context
                      .read<POSManagerBloc>()
                      .add(const ChangeSelectedTableScreenPage(0));
                },
              ),
              _buildNavItem(
                context,
                icon: Icons.receipt,
                label: 'Ticket',
                index: 1,
                currentIndex: currentIndex,
                badge: 1,
                onTap: () {
                  context
                      .read<POSManagerBloc>()
                      .add(const ChangeSelectedTableScreenPage(1));
                },
              ),
              _buildCentralButton(context),
              _buildNavItem(
                context,
                icon: Icons.percent,
                label: 'Discount',
                index: 2,
                currentIndex: currentIndex,
                onTap: () {
                  context
                      .read<POSManagerBloc>()
                      .add(const ChangeSelectedTableScreenPage(2));
                },
              ),
              _buildNavItem(
                context,
                icon: Icons.attach_money,
                label: 'Tips',
                index: 3,
                currentIndex: currentIndex,
                onTap: () {
                  context
                      .read<POSManagerBloc>()
                      .add(const ChangeSelectedTableScreenPage(3));
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
    required int currentIndex,
    int? badge,
    required VoidCallback onTap,
  }) {
    final isSelected = index == currentIndex;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  icon,
                  color: isSelected
                      ? AppColors.primaryColor
                      : AppColors.whiteColor,
                  size: 24.sp,
                ),
                if (badge != null && badge > 0)
                  Positioned(
                    right: -6.w,
                    top: -6.h,
                    child: Container(
                      width: 16.w,
                      height: 16.w,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$badge',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.whiteColor,
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isSelected
                        ? AppColors.primaryColor
                        : AppColors.whiteColor,
                    fontSize: 11.sp,
                  ),
            ),
            if (isSelected)
              Container(
                margin: EdgeInsets.only(top: 2.h),
                width: 20.w,
                height: 2.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(1.r),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCentralButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 8.h,
            ),
            child: MobileCatalogueSheet(
              tableNumber: tableNumber,
            ),
          ),
        );
      },
      child: Container(
        width: 56.w,
        height: 56.w,
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.add,
          color: AppColors.whiteColor,
          size: 28.sp,
        ),
      ),
    );
  }
}

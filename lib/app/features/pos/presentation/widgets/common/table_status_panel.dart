import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';

enum PanelType { orders, assists }

class TableStatusPanel extends StatelessWidget {
  final String? selectedTable;
  final PanelType panelType;
  final Widget content;

  const TableStatusPanel({
    super.key,
    required this.selectedTable,
    required this.panelType,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350.w,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          12.h.verticalSpace,
          SizedBox(
            height: 28.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const ThemedSvg(AppImages.areaIconPos),
                Text(
                  'AREA: P1',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
                const ThemedSvg(AppImages.tableIconPos),
                Text(
                  'TABLE: ${selectedTable ?? '0'}',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
                const ThemedSvg(AppImages.orderNumberPos),
                Text(
                  panelType == PanelType.orders ? 'ORDER#20' : 'ASSIST#01',
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          SizedBox(height: 12.h),
          Expanded(child: content),
        ],
      ),
    );
  }
}


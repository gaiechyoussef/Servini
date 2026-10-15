import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';

class TransferModal extends StatefulWidget {
  final String fromTableId;
  final List<OrderItem> orders;
  final List<String> availableTables;
  final Function(String toTableId) onConfirm;

  const TransferModal({
    super.key,
    required this.fromTableId,
    required this.orders,
    required this.availableTables,
    required this.onConfirm,
  });

  @override
  State<TransferModal> createState() => _TransferModalState();
}

class _TransferModalState extends State<TransferModal> {
  String? selectedToTable;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600.h,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.grey595959,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
            ),
            child: Row(
              children: [
                ThemedSvg(
                  AppImages.transferPos,
                  width: 24.w,
                  height: 24.h,
                  color: AppColors.whiteColor,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Transfer Orders',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: AppColors.grey848584.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close,
                      color: AppColors.whiteColor,
                      size: 20.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: AppColors.grey595959,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: AppColors.blue0066FF,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'From Table: ${widget.fromTableId}',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.blue0066FF,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'Orders to transfer: ${widget.orders.length}',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.whiteColor,
                                  ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'Total: ${widget.orders.fold(0.0, (sum, order) => sum + order.totalPrice).toStringAsFixed(2)} DT',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Text(
                    'Select Destination Table:',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(height: 12.h),

                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 8.w,
                        mainAxisSpacing: 8.h,
                        childAspectRatio: 1.5,
                      ),
                      itemCount: widget.availableTables.length,
                      itemBuilder: (context, index) {
                        final tableId = widget.availableTables[index];
                        final isSelected = selectedToTable == tableId;
                        final isFromTable = tableId == widget.fromTableId;

                        return GestureDetector(
                          onTap: isFromTable
                              ? null
                              : () {
                                  setState(() {
                                    selectedToTable = tableId;
                                  });
                                },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isFromTable
                                  ? AppColors.grey848584.withOpacity(0.3)
                                  : isSelected
                                      ? AppColors.blue0066FF.withOpacity(0.2)
                                      : AppColors.grey595959,
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                color: isFromTable
                                    ? AppColors.grey848584
                                    : isSelected
                                        ? AppColors.blue0066FF
                                        : AppColors.grey848584,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (isFromTable) ...[
                                  Icon(
                                    Icons.block,
                                    color: AppColors.grey848584,
                                    size: 20.sp,
                                  ),
                                  SizedBox(height: 4.h),
                                ],
                                Text(
                                  tableId,
                                  style: TextStyle(
                                    color: isFromTable
                                        ? AppColors.grey848584
                                        : isSelected
                                            ? AppColors.blue0066FF
                                            : AppColors.whiteColor,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (isFromTable) ...[
                                  Text(
                                    'Current',
                                    style: TextStyle(
                                      color: AppColors.grey848584,
                                      fontSize: 10.sp,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.transparentColor,
                            side: BorderSide(
                              color: AppColors.grey848584,
                              width: 1.5.w,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: AppColors.grey848584,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: selectedToTable != null
                              ? () {
                                  widget.onConfirm(selectedToTable!);
                                  Navigator.pop(context);
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedToTable != null
                                ? AppColors.blue0066FF
                                : AppColors.grey848584,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                          ),
                          child: Text(
                            'Transfer',
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}








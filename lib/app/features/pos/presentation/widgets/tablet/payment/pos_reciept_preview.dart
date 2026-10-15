import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_state.dart';
import 'package:srp/app/features/pos/presentation/helpers/ticket_calculations_helper.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/dashed_separator.dart';

class POSReceiptPreview extends StatefulWidget {
  final Map<String, OrderItem> orderItems;
  final double? discountAmount;
  final double? tipAmount;
  final double? taxAmount;
  final String? tableNumber;
  final String? operatorName;
  final bool showSplitCheckboxes;
  final Map<String, bool> selectedPersons;
  final Function(String, bool)? onPersonSelectionChanged;
  final bool isQuickOrder;
  const POSReceiptPreview({
    super.key,
    required this.orderItems,
    this.discountAmount = 0.0,
    this.tipAmount = 0.0,
    this.taxAmount = 0.0,
    this.tableNumber,
    this.operatorName,
    this.showSplitCheckboxes = false,
    this.selectedPersons = const {},
    this.onPersonSelectionChanged,
    this.isQuickOrder = false,
  });

  @override
  State<POSReceiptPreview> createState() => _POSReceiptPreviewState();
}

class _POSReceiptPreviewState extends State<POSReceiptPreview> {
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    String receiptNumber;
    String? orderType;
    
    if (widget.isQuickOrder) {
      // Get order type from PaymentBloc state
      final paymentState = context.watch<PaymentBloc>().state;
      if (paymentState is PaymentSessionActive) {
        orderType = paymentState.session.orderType;
      } else if (paymentState is PaymentProcessing) {
        orderType = paymentState.session.orderType;
      }
      
      // Generate ticket number based on order type
      if (orderType != null) {
        receiptNumber = TicketCalculationsHelper.buildQuickOrderTicketNumber(
          orderType,
          now,
        );
      } else {
        // Default format if order type not selected yet
        receiptNumber = '#QUICK-${_formatDate(now)}-${_formatTime(now)}';
      }
    } else {
      receiptNumber =
          '#T${widget.tableNumber ?? '00'}-${_formatDate(now)}-${_formatTime(now)}';
    }
    
    final totalAmount = _calculateTotal();
    final subtotal = _calculateSubtotal();

    return Container(
      width: 320.w,
      decoration: BoxDecoration(
        color: AppColors.black212121,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    receiptNumber,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                Text(
                  widget.isQuickOrder && orderType != null
                      ? orderType.toUpperCase()
                      : 'Table ${widget.tableNumber ?? '00'}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Opérateur: ${widget.operatorName ?? 'Bacem'}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w400,
                        ),
                  ),
                ),
                Text(
                  '${_formatFullDate(now)}   ${_formatTime(now)}',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Text(
                  'Total Ticket',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 18.sp),
                ),
                const Spacer(),
                Text(
                  '${totalAmount.toStringAsFixed(2)} DT',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 18.sp),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Select All',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline),
                ),
                SizedBox(width: 8.w),
                Icon(
                  Icons.check_box_outline_blank,
                  color: AppColors.whiteColor,
                  size: 25.sp,
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Expanded(
              child: SingleChildScrollView(
                child: _buildOrderItemsList(context),
              ),
            ),
            const DashedSeparator(
              color: AppColors.whiteColor,
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Text(
                  '•',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                SizedBox(width: 8.w),
                Text(
                  'Payment',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.whiteColor,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            Column(
              children: [
                _buildTotalRow('Total items ${widget.orderItems.length}',
                    subtotal, context),
                _buildTotalDiscountRow(
                    'Discount items 02', -widget.discountAmount!, context),
                SizedBox(height: 8.h),
                _buildDiscountRow(context),
                _buildTotalDueRow(totalAmount, context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItemsList(BuildContext context) {
    final personGroups = _getPersonGroups();

    if (personGroups.isEmpty) {
      return Center(
        child: Text(
          'No items in this order',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor,
              ),
        ),
      );
    }

    return Column(
      children: [
        if (widget.showSplitCheckboxes && widget.selectedPersons.isEmpty) ...[
          Container(
            padding: EdgeInsets.all(16.w),
            margin: EdgeInsets.only(bottom: 16.h),
            decoration: BoxDecoration(
              color: AppColors.orangeFF9800.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: AppColors.orangeFF9800,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppColors.orangeFF9800,
                  size: 20.sp,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    'Please select at least one person for split payment',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.orangeFF9800,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ],
        ...personGroups.map((group) => _buildPersonGroup(context, group)),
      ],
    );
  }

  Widget _buildPersonGroup(BuildContext context, PersonGroup group) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 50.h,
          decoration: const BoxDecoration(
            color: AppColors.green4CAF50,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  '${group.personName} ( ${group.items.length} items )',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18.sp),
                ),
                const Spacer(),
                Text(
                  '${group.totalPrice.toStringAsFixed(3)} dt',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 18.sp),
                ),
                if (widget.showSplitCheckboxes) ...[
                  SizedBox(width: 16.w),
                  Checkbox(
                    value: widget.selectedPersons[group.personName] ?? false,
                    onChanged: (bool? value) {
                      widget.onPersonSelectionChanged
                          ?.call(group.personName, value ?? false);
                    },
                    activeColor: AppColors.blue0066FF,
                    checkColor: AppColors.whiteColor,
                  ),
                ],
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        ...group.items.map((item) => _buildItemRow(context, item)),
        SizedBox(height: 16.h),
      ],
    );
  }

  Widget _buildItemRow(BuildContext context, OrderItem item) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              flex: 2,
              child: Text(
                item.name,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w500,
                    ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              '${item.quantity} x ${item.price.toStringAsFixed(3)} dt',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w400,
                  ),
            ),
            SizedBox(width: 8.w),
            Text(
              '${item.totalPrice.toStringAsFixed(3)} dt',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w400,
                  ),
            ),
          ],
        ),
        if (item.extras.isNotEmpty)
          ...item.extras.map((extra) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 35.w, vertical: 4.h),
                child: Row(
                  children: [
                    Text(
                      '•',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    SizedBox(width: 5.w),
                    Expanded(
                      child: Text(
                        extra,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w400,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      '1.000 dt',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                  ],
                ),
              )),
        if (item != widget.orderItems.values.last)
          const Divider(color: AppColors.whiteColor),
      ],
    );
  }

  Widget _buildTotalRow(String label, double amount, BuildContext context,
      {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: isTotal ? FontWeight.w500 : FontWeight.normal,
                    fontSize: 12.sp,
                  ),
            ),
          ),
          SizedBox(width: 10.w),
          Text(
            'Sub Total',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12.sp,
                ),
          ),
          Spacer(),
          Text(
            '${amount.toStringAsFixed(3)} dt',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12.sp,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalDiscountRow(
      String label, double amount, BuildContext context,
      {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 12.sp,
                  ),
            ),
          ),
          SizedBox(width: 10.w),
          Text(
            'Total Tax',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12.sp,
                ),
          ),
          Spacer(),
          Text(
            '${(widget.taxAmount ?? 0.0).toStringAsFixed(3)} dt',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12.sp,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountRow(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          SizedBox(width: 130.w),
          Text(
            'Discount',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                ),
          ),
          Spacer(),
          Text(
            '${((widget.discountAmount ?? 0.0) / _calculateSubtotal() * 100).toStringAsFixed(0)}%',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalDueRow(double totalAmount, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          widget.showSplitCheckboxes && widget.selectedPersons.isNotEmpty
              ? 'Total Selected Persons'
              : 'Total Due',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w600,
              ),
        ),
        Text(
          '${totalAmount.toStringAsFixed(3)} dt',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}${date.month.toString().padLeft(2, '0')}${date.year}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _formatFullDate(DateTime date) {
    final weekdays = [
      'Lundi',
      'Mardi',
      'Mercredi',
      'Jeudi',
      'Vendredi',
      'Samedi',
      'Dimanche'
    ];
    final months = [
      'Janvier',
      'Février',
      'Mars',
      'Avril',
      'Mai',
      'Juin',
      'Juillet',
      'Août',
      'Septembre',
      'Octobre',
      'Novembre',
      'Décembre'
    ];

    return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]} ${date.year}';
  }

  double _calculateSubtotal() {
    return widget.orderItems.values
        .fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  double _calculateTotal() {
    double total = 0.0;

    if (widget.showSplitCheckboxes && widget.selectedPersons.isNotEmpty) {
      for (final group in _getPersonGroups()) {
        if (widget.selectedPersons[group.personName] == true) {
          total += group.totalPrice;
        }
      }
    } else {
      total = widget.orderItems.values
          .fold(0.0, (sum, item) => sum + item.totalPrice);
    }

    total += (widget.tipAmount ?? 0.0);
    total -= (widget.discountAmount ?? 0.0);
    total += (widget.taxAmount ?? 0.0);

    return total;
  }

  List<PersonGroup> _groupItemsByPerson() {
    final items = widget.orderItems.values.toList();
    final groups = <PersonGroup>[];

    if (items.isNotEmpty) {
      final firstGroupItems = items.take(2).toList();
      groups.add(PersonGroup(
        personName: 'Semi',
        items: firstGroupItems,
        totalPrice:
            firstGroupItems.fold(0.0, (sum, item) => sum + item.totalPrice),
      ));

      if (items.length > 2) {
        final secondGroupItems = items.skip(2).toList();
        groups.add(PersonGroup(
          personName: 'Salma',
          items: secondGroupItems,
          totalPrice:
              secondGroupItems.fold(0.0, (sum, item) => sum + item.totalPrice),
        ));
      }
    }

    return groups;
  }

  List<PersonGroup> _getPersonGroups() {
    Map<String, List<OrderItem>> personGroups = {};

    for (final item in widget.orderItems.values) {
      String personName = 'Person ${item.name.hashCode.abs() % 3 + 1}';

      if (!personGroups.containsKey(personName)) {
        personGroups[personName] = [];
      }
      personGroups[personName]!.add(item);
    }

    return personGroups.entries.map((entry) {
      return PersonGroup(
        personName: entry.key,
        items: entry.value,
        totalPrice: entry.value.fold(0.0, (sum, item) => sum + item.totalPrice),
      );
    }).toList();
  }
}

class PersonGroup {
  final String personName;
  final List<OrderItem> items;
  final double totalPrice;

  PersonGroup({
    required this.personName,
    required this.items,
    required this.totalPrice,
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/kds/domain/order_entity.dart';
import 'package:srp/app/features/kds/view/widgets/technical_sheet_modal.dart';
import 'package:srp/generated/l10n.dart';

class OrderCardWidget extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback? onReadyToServe;

  const OrderCardWidget({
    super.key,
    required this.order,
    this.onReadyToServe,
  });

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.ready:
        return Colors.red;
      case OrderStatus.inProgress:
        return Colors.orange;
      case OrderStatus.pending:
        return Colors.teal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(order.status);

    return Container(
      margin: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                topRight: Radius.circular(12.r),
              ),
            ),
            child: Row(
              children: [
                // Clock icon
                Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.table_restaurant_outlined,
                    size: 24.sp,
                    color: statusColor,
                  ),
                ),
                8.w.horizontalSpace,
                // Table name and status
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.tableName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        order.orderType,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                // Time elapsed
                Text(
                  order.timeElapsed,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Order details
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order info
                  Text(
                    '${Localized.of(context).order}: # ${order.orderNumber} / ${order.orderTime}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  2.h.verticalSpace,
                  Text(
                    '${order.totalItems} ${Localized.of(context).articles}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  2.h.verticalSpace,
                  GestureDetector(
                    onTap: order.technicalSheetsAvailable > 0
                        ? () => _showTechnicalSheet(context)
                        : null,
                    child: Text(
                      order.technicalSheetsAvailable > 0
                          ? '${order.technicalSheetsAvailable} ${order.technicalSheetsAvailable > 1 ? Localized.of(context).technical_sheets_plural : Localized.of(context).technical_sheet_singular}'
                          : Localized.of(context).no_technical_sheets_available,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: order.technicalSheetsAvailable > 0
                            ? Colors.blue
                            : Colors.grey.shade600,
                        decoration: order.technicalSheetsAvailable > 0
                            ? TextDecoration.underline
                            : null,
                      ),
                    ),
                  ),
                  8.h.verticalSpace,
                  ...order.items.map((item) => _buildOrderItem(item)),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: order.isTimerComplete ? onReadyToServe : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: order.isTimerComplete
                            ? statusColor
                            : Colors.grey.shade400,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: Text(
                        Localized.of(context).ready_to_serve,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showTechnicalSheet(BuildContext context) {
    // Sample data for the technical sheet modal
    final ingredients = [
      const Ingredient(
        name: 'Pâte à pizza',
        type: 'Pâte',
        grossQuantity: '250g',
        netQuantity: '250g',
        unit: 'Pièce',
      ),
      const Ingredient(
        name: 'Sauce tomate',
        type: 'Sauce',
        grossQuantity: '100g',
        netQuantity: '100g',
        unit: 'Portion',
      ),
      const Ingredient(
        name: 'Thon en boîte',
        type: 'Ingrédient',
        grossQuantity: '160g',
        netQuantity: '160g',
        unit: 'Boîte',
      ),
      const Ingredient(
        name: 'Mozzarella râpée',
        type: 'Fromage',
        grossQuantity: '150g',
        netQuantity: '150g',
        unit: 'Portion',
      ),
      const Ingredient(
        name: 'Oignons',
        type: 'Légume',
        grossQuantity: '50g',
        netQuantity: '50g',
        unit: 'Portion',
      ),
      const Ingredient(
        name: 'Olives noires',
        type: 'Garniture',
        grossQuantity: '30g',
        netQuantity: '30g',
        unit: 'Portion',
      ),
      const Ingredient(
        name: 'Huile d\'olive',
        type: 'Condiment',
        grossQuantity: '10g',
        netQuantity: '10g',
        unit: 'Cuillère',
      ),
      const Ingredient(
        name: 'Origan séché',
        type: 'Épice',
        grossQuantity: '1g',
        netQuantity: '1g',
        unit: 'Pincée',
      ),
      const Ingredient(
        name: 'Basilic frais',
        type: 'Épice',
        grossQuantity: '2g',
        netQuantity: '2g',
        unit: 'Feuilles',
      ),
    ];

    final preparationSteps = [
      'Préparer la pâte à pizza en mélangeant farine, levure et eau.',
      'Étaler la pâte sur une surface farinée.',
      'Étaler la sauce tomate sur la pâte.',
      'Ajouter le thon égoutté et émietté.',
      'Parsemer de mozzarella râpée.',
      'Ajouter les oignons émincés et les olives.',
      'Arroser d\'huile d\'olive et saupoudrer d\'origan.',
      'Enfourner à 220°C pendant 12-15 minutes.',
      'Sortir du four et garnir de basilic frais.',
    ];

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => TechnicalSheetModal(
        productName: 'Pizza Thon Tunisienne',
        productDescription:
            'La Pizza Thon est une pizza savoureuse avec du thon, de la sauce tomate, de la mozzarella, des oignons, des olives et des herbes aromatiques.',
        itemId: 'PZ001',
        subCategory: 'Pizza Salée',
        portions: '8 parts environ',
        allergens: 'gluten, produits laitiers',
        isLinkedToStock: false,
        productImage: 'assets/images/pizza_thon.png',
        ingredients: ingredients,
        customizations: const [],
        preparationSteps: preparationSteps,
      ),
    );
  }

  Widget _buildOrderItem(OrderItemEntity item) {
    return Container(
      margin: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          // Checkbox
          Container(
            width: 20.w,
            height: 20.h,
            decoration: BoxDecoration(
              color: item.isCompleted ? Colors.green : Colors.white,
              border: Border.all(
                color: item.isCompleted ? Colors.green : Colors.grey.shade400,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: item.isCompleted
                ? Icon(
                    Icons.check,
                    size: 12.sp,
                    color: Colors.white,
                  )
                : null,
          ),
          8.w.horizontalSpace,

          // Item details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'X${item.quantity}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    4.w.horizontalSpace,
                    Expanded(
                      child: Text(
                        item.name,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      item.preparationTime,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    if (item.hasInfo) ...[
                      4.w.horizontalSpace,
                      Icon(
                        Icons.info_outline,
                        size: 14.sp,
                        color: Colors.grey.shade600,
                      ),
                    ],
                  ],
                ),

                // Modifiers
                if (item.modifiers.isNotEmpty) ...[
                  2.h.verticalSpace,
                  Wrap(
                    spacing: 4.w,
                    children: item.modifiers.map((modifier) {
                      IconData? icon;
                      if (modifier.toLowerCase().contains('spicy')) {
                        icon = Icons.local_fire_department;
                      } else if (modifier.toLowerCase().contains('sauce') ||
                          modifier.toLowerCase().contains('sans')) {
                        icon = Icons.edit;
                      }

                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            Icon(
                              icon,
                              size: 12.sp,
                              color: Colors.red,
                            ),
                            2.w.horizontalSpace,
                          ],
                          Text(
                            modifier,
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

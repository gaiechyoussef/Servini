import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';

class TechnicalSheetModal extends StatelessWidget {
  final String productName;
  final String productDescription;
  final String itemId;
  final String subCategory;
  final String portions;
  final String allergens;
  final bool isLinkedToStock;
  final String productImage;
  final List<Ingredient> ingredients;
  final List<Customization> customizations;
  final List<String> preparationSteps;

  const TechnicalSheetModal({
    super.key,
    required this.productName,
    required this.productDescription,
    required this.itemId,
    required this.subCategory,
    required this.portions,
    required this.allergens,
    required this.isLinkedToStock,
    required this.productImage,
    required this.ingredients,
    required this.customizations,
    required this.preparationSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header with close button
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Fiche Technique',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      size: 24.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Information Section
                    _buildProductInfoSection(),

                    24.h.verticalSpace,

                    // Ingredients Section
                    _buildIngredientsSection(),

                    24.h.verticalSpace,

                    // Customizations Section
                    _buildCustomizationsSection(),

                    24.h.verticalSpace,

                    // Preparation Steps Section
                    _buildPreparationStepsSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductInfoSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  productName,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                8.h.verticalSpace,

                Text(
                  productDescription,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),

                16.h.verticalSpace,

                // Product Details
                _buildDetailRow('Item ID', itemId),
                _buildDetailRow('SubCategory', subCategory),
                _buildDetailRow('Portions', portions),
                _buildDetailRow('Allergènes', allergens),

                16.h.verticalSpace,

                // Stock Toggle
                Row(
                  children: [
                    Text(
                      'Liée au stock',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    12.w.horizontalSpace,
                    AppSwitchWidget(
                      isActive: isLinkedToStock,
                      switchValueUpdated: (value) {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          16.w.horizontalSpace,

          // Product Image
          Container(
            width: 120.w,
            height: 120.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300, width: 2),
            ),
            child: ClipOval(
              child: Image.asset(
                productImage,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade200,
                    child: Icon(
                      Icons.restaurant,
                      size: 40.sp,
                      color: Colors.grey.shade400,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          Text(
            '$label | ',
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ingrédients',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          16.h.verticalSpace,

          // Ingredients Table
          Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1.5),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(1.5),
              4: FlexColumnWidth(1),
            },
            children: [
              // Header
              TableRow(
                decoration: BoxDecoration(color: Colors.grey.shade100),
                children: [
                  _buildTableCell('Ingredient', true),
                  _buildTableCell('Type', true),
                  _buildTableCell('Quantité brute', true),
                  _buildTableCell('Quantité Nette', true),
                  _buildTableCell('Unité', true),
                ],
              ),
              // Data rows
              ...ingredients
                  .map((ingredient) => TableRow(
                        children: [
                          _buildTableCell(ingredient.name, false),
                          _buildTableCell(ingredient.type, false),
                          _buildTableCell(ingredient.grossQuantity, false),
                          _buildTableCell(ingredient.netQuantity, false),
                          _buildTableCell(ingredient.unit, false),
                        ],
                      ))
                  .toList(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableCell(String text, bool isHeader) {
    return Padding(
      padding: EdgeInsets.all(8.w),
      child: Text(
        text,
        style: TextStyle(
          fontSize: isHeader ? 12.sp : 11.sp,
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          color: isHeader ? Colors.black87 : Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget _buildCustomizationsSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Customisations :',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          16.h.verticalSpace,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ajouter du fromage supplémentaire :',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    8.h.verticalSpace,
                    Text(
                      'Fromage supplémentaire',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              16.w.horizontalSpace,

              // Middle Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choisir le type de pâte :',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    8.h.verticalSpace,
                    _buildCustomizationOption('Pâte fine'),
                    _buildCustomizationOption('Pâte épaisse'),
                    _buildCustomizationOption(
                        'Pâte sans gluten (Option disponible sur demande)'),
                  ],
                ),
              ),

              16.w.horizontalSpace,

              // Right Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ajouter des garnitures :',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    8.h.verticalSpace,
                    _buildCustomizationOption('Champignons'),
                    _buildCustomizationOption('Pepperoni'),
                    _buildCustomizationOption('Olives'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomizationOption(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.sp,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }

  Widget _buildPreparationStepsSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Etape de préparation',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          16.h.verticalSpace,
          ...preparationSteps.asMap().entries.map((entry) {
            int index = entry.key;
            String step = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Text(
                'Étape ${index + 1} : $step',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey.shade700,
                  height: 1.4,
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}

// Data models
class Ingredient {
  final String name;
  final String type;
  final String grossQuantity;
  final String netQuantity;
  final String unit;

  const Ingredient({
    required this.name,
    required this.type,
    required this.grossQuantity,
    required this.netQuantity,
    required this.unit,
  });
}

class Customization {
  final String category;
  final List<String> options;

  const Customization({
    required this.category,
    required this.options,
  });
}

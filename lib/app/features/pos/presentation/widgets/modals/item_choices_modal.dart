import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/core/widgets/custom_bottom_sheet.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';

class ItemChoicesModal extends StatefulWidget {
  final MenuItem menuItem;
  final POSCatalogue catalogue;
  final Function(MenuItem, List<SelectedChoice>) onConfirm;
  final VoidCallback onCancel;

  const ItemChoicesModal({
    super.key,
    required this.menuItem,
    required this.catalogue,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  State<ItemChoicesModal> createState() => _ItemChoicesModalState();
}

class _ItemChoicesModalState extends State<ItemChoicesModal> {
  final Map<String, bool> _selectedChoices = {};
  final Map<String, List<String>> _selectedOptions = {};
  double _totalPrice = 0.0;

  @override
  void initState() {
    super.initState();
    _totalPrice = widget.menuItem.price;
    _initializeDefaultSelections();
  }

  void _initializeDefaultSelections() {
    for (final optionId in widget.menuItem.optionIds) {
      _selectedOptions[optionId] = [];
    }
  }

  void _updateTotalPrice() {
    double total = widget.menuItem.price;

    for (final entry in _selectedChoices.entries) {
      if (entry.value && widget.catalogue.choices[entry.key]?.price != null) {
        total += widget.catalogue.choices[entry.key]!.price!;
      }
    }

    setState(() {
      _totalPrice = total;
    });
  }

  void _toggleChoice(String choiceId) {
    setState(() {
      _selectedChoices[choiceId] = !(_selectedChoices[choiceId] ?? false);
    });
    _updateTotalPrice();
  }

  List<SelectedChoice> _getSelectedChoices() {
    List<SelectedChoice> selectedChoices = [];

    for (final entry in _selectedChoices.entries) {
      if (entry.value) {
        final choice = widget.catalogue.choices[entry.key];
        if (choice != null) {
          selectedChoices.add(SelectedChoice(
            id: choice.id,
            name: choice.name,
            price: choice.price ?? 0.0,
            type: ChoiceType.choice,
          ));
        }
      }
    }

    return selectedChoices;
  }

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheet(
      title: widget.menuItem.name,
      height: MediaQuery.of(context).size.height * 0.7,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.menuItem.description != null) ...[
            Text(
              widget.menuItem.description!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.whiteColor.withOpacity(0.8),
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 16.h),
          ],

          if (widget.menuItem.optionIds.isNotEmpty) ...[
            Text(
              'Options',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.h),
            ...widget.menuItem.optionIds.map((optionId) => _buildOptionSection(optionId)),
            SizedBox(height: 24.h),
          ],

          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.grey595959,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${_totalPrice.toStringAsFixed(1)} DT',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 24.h),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.onCancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.redB42B30,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    final selectedChoices = _getSelectedChoices();
                    widget.onConfirm(widget.menuItem, selectedChoices);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green4CAF50,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    'Add to Order',
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOptionSection(String optionId) {
    final relatedChoices = widget.catalogue.choices.entries
        .where((entry) => entry.key.startsWith(optionId.replaceAll('-', '')))
        .toList();

    if (relatedChoices.isEmpty) {
      return Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.grey595959,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(
          'Option: $optionId',
          style: TextStyle(color: AppColors.whiteColor),
        ),
      );
    }

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Option: $optionId',
            style: TextStyle(
              color: AppColors.whiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 8.h),
          ...relatedChoices.map((choiceEntry) => _buildChoiceItem(choiceEntry.value)),
        ],
      ),
    );
  }

  Widget _buildChoiceItem(MenuChoice choice) {
    final isSelected = _selectedChoices[choice.id] ?? false;
    
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _toggleChoice(choice.id),
          borderRadius: BorderRadius.circular(8.r),
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.green4CAF50.withOpacity(0.2) : AppColors.grey595959,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: isSelected ? AppColors.green4CAF50 : Colors.transparent,
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Checkbox(
                  value: isSelected,
                  onChanged: (value) => _toggleChoice(choice.id),
                  activeColor: AppColors.green4CAF50,
                ),
                Expanded(
                  child: Text(
                    choice.name,
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
                if (choice.price != null && choice.price! > 0)
                  Text(
                    '+${choice.price!.toStringAsFixed(1)} DT',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SelectedChoice {
  final String id;
  final String name;
  final double price;
  final ChoiceType type;
  final String? optionId;

  SelectedChoice({
    required this.id,
    required this.name,
    required this.price,
    required this.type,
    this.optionId,
  });
}

enum ChoiceType {
  choice,
  option,
}
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/business_data.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/widgets/bottom_stepper.dart';
import 'package:srp/core/widgets/custom_grid_view.dart';
import 'package:srp/generated/l10n.dart';
import 'business_type_category_widget.dart';

class BusinessTypeSelectionScreen extends StatefulWidget {
  final Function(String, List<String>) onBusinessTypeSelected;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final int currentStep;
  final int totalSteps;

  const BusinessTypeSelectionScreen({
    super.key,
    required this.onBusinessTypeSelected,
    this.onNext,
    this.onPrevious,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  State<BusinessTypeSelectionScreen> createState() =>
      _BusinessTypeSelectionScreenState();
}

class _BusinessTypeSelectionScreenState
    extends State<BusinessTypeSelectionScreen> {
  String? _selectedBusinessType;
  final List<String> _selectedCategories = [];

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(AppImages.appIconWithFilledBagroundIconPath),
                  const SizedBox(width: 8),
                  Text(
                    Localized.of(context).app_title,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 24,
                          color: AppColors.primaryColor,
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

  Widget _buildBusinessTypeGrid() {
    final crossAxisCount = Responsive.isMobile(context) ? 2 : 5;
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = Responsive.isMobile(context) ? 48.w : 48.w;
    final childWidth =
        (screenWidth - horizontalPadding - (crossAxisCount - 1) * 12.w) /
            crossAxisCount;

    return CustomGridView(
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.h,
      childWidth: childWidth,
      childHeight: childWidth,
      children: BusinessData.businessTypes.map((businessType) {
        final isSelected = _selectedBusinessType == businessType['title'];
        return BusinessTypeCategoryWidget(
          borderWidth: 1.0,
          image: businessType['imagePath'],
          title: businessType['title'],
          isSelected: isSelected,
          onTap: () {
            setState(() {
              _selectedBusinessType = businessType['title'];
            });
          },
        );
      }).toList(),
    );
  }

  Widget _buildBusinessCategoryGrid() {
    final crossAxisCount = Responsive.isMobile(context) ? 2 : 5;
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = Responsive.isMobile(context) ? 48.w : 48.w;
    final childWidth =
        (screenWidth - horizontalPadding - (crossAxisCount - 1) * 12.w) /
            crossAxisCount;

    return CustomGridView(
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.h,
      childWidth: childWidth,
      childHeight: childWidth,
      children: BusinessData.businessCategories.map((category) {
        final isSelected = _selectedCategories.contains(category['title']);
        return BusinessTypeCategoryWidget(
          borderWidth: 1.0,
          image: category['imagePath'],
          title: category['title'],
          isSelected: isSelected,
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedCategories.remove(category['title']);
              } else {
                _selectedCategories.add(category['title']);
              }
            });
          },
        );
      }).toList(),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Localized.of(context).choose_your_business_type,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
          ),
          SizedBox(height: 5.h),
          _buildBusinessTypeGrid(),
          SizedBox(height: 10.h),
          Text(
            Localized.of(context).choose_business_category,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
          ),
          SizedBox(height: 4.h),
          Text(
            'You can select more than one option',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppColors.blue64748B,
                  fontSize: 16,
                ),
          ),
          SizedBox(height: 5.h),
          _buildBusinessCategoryGrid(),
          SizedBox(height: 40.h),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(child: _buildContent()),
          BottomStepper(
            currentStep: widget.currentStep,
            totalSteps: widget.totalSteps,
            onPrevious: widget.onPrevious,
            onNext: () {
              if (_selectedBusinessType != null &&
                  _selectedCategories.isNotEmpty) {
                widget.onBusinessTypeSelected(
                    _selectedBusinessType!, _selectedCategories);
                widget.onNext?.call();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        'Please select a business type and at least one category'),
                  ),
                );
              }
            },
            isNextEnabled:
                _selectedBusinessType != null && _selectedCategories.isNotEmpty,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/business_onboarding/presentation/widgets/business_type_category_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/business_data.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/widgets/bottom_stepper.dart';
import 'package:srp/core/widgets/custom_grid_view.dart';
import 'package:srp/generated/l10n.dart';

class BusinessFeaturesScreen extends StatefulWidget {
  final Function(List<String>) onFeaturesSelected;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final int currentStep;
  final int totalSteps;

  const BusinessFeaturesScreen({
    super.key,
    required this.onFeaturesSelected,
    this.onNext,
    this.onPrevious,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  State<BusinessFeaturesScreen> createState() => _BusinessFeaturesScreenState();
}

class _BusinessFeaturesScreenState extends State<BusinessFeaturesScreen> {
  final List<String> _selectedFeatures = [];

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

  Widget _buildFeaturesGrid() {
    final crossAxisCount = Responsive.isMobile(context) ? 2 : 4;
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = Responsive.isMobile(context) ? 48.w : 48.w;
    final childWidth =
        (screenWidth - horizontalPadding - (crossAxisCount - 1) * 10.w) /
            crossAxisCount;
    final childHeight = Responsive.isMobile(context)
        ? childWidth * 0.8
        : (screenWidth - 48.w - 30.w) / 6;

    return CustomGridView(
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      childWidth: childWidth,
      childHeight: childHeight,
      children: BusinessData().businessFeatures.map((feature) {
        final isSelected = _selectedFeatures.contains(feature['title']);
        return BusinessTypeCategoryWidget(
          borderWidth: 1.0,
          image: feature['imagePath'],
          title: feature['title'],
          isSelected: isSelected,
          showCheckmark: true,
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedFeatures.remove(feature['title']);
              } else {
                _selectedFeatures.add(feature['title']);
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
            Localized.of(context).check_business_features,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
          ),
          SizedBox(height: 30.h),
          _buildFeaturesGrid(),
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
              widget.onFeaturesSelected(_selectedFeatures);
              widget.onNext?.call();
            },
            isNextEnabled: true,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/app/features/business_onboarding/presentation/widgets/business_location_card.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/widgets/bottom_stepper.dart';
import 'package:srp/generated/l10n.dart';

class BusinessLocationSelectionScreen extends StatefulWidget {
  final Function(BusinessLocationType, bool?) onLocationSelected;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final int currentStep;
  final int totalSteps;

  const BusinessLocationSelectionScreen({
    super.key,
    required this.onLocationSelected,
    this.onNext,
    this.onPrevious,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  State<BusinessLocationSelectionScreen> createState() =>
      _BusinessLocationSelectionScreenState();
}

class _BusinessLocationSelectionScreenState
    extends State<BusinessLocationSelectionScreen> {
  BusinessLocationType? _selectedLocationType;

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

  Widget _buildLocationCards() {
    return Column(
      children: [
        BusinessLocationCard(
          width: Responsive.isMobile(context) ? 327.w : 285,
          height: Responsive.isMobile(context) ? 150.h : 200.h,
          borderWidth: 1.7,
          backgroundColor: AppColors.whiteF4F4F4,
          image: SvgPicture.asset(
            AppImages.singleLocation,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          title: Localized.of(context).single_location,
          isSelected: _selectedLocationType == BusinessLocationType.single,
          onTap: () {
            setState(() {
              _selectedLocationType = BusinessLocationType.single;
            });
            widget.onLocationSelected(_selectedLocationType!, null);
          },
        ),
        SizedBox(height: 20.h),
        BusinessLocationCard(
          width: Responsive.isMobile(context) ? 327.w : 285,
          height: Responsive.isMobile(context) ? 150.h : 200.h,
          borderWidth: 1.7,
          image: SvgPicture.asset(
            AppImages.multipleLocation,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          title: Localized.of(context).multiple_locations,
          isSelected: _selectedLocationType == BusinessLocationType.multiple,
          onTap: () {
            setState(() {
              _selectedLocationType = BusinessLocationType.multiple;
            });
            widget.onLocationSelected(_selectedLocationType!, null);
          },
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  Text(
                    Localized.of(context).business_locations_question,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: AppColors.black080D1C,
                          fontSize: 16,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 40.h),
                  _buildLocationCards(),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
          BottomStepper(
            currentStep: widget.currentStep,
            totalSteps: widget.totalSteps,
            onPrevious: widget.onPrevious,
            onNext: () {
              if (_selectedLocationType == BusinessLocationType.single) {
                widget.onNext?.call();
              }
            },
            isNextEnabled: _selectedLocationType == BusinessLocationType.single,
          ),
        ],
      ),
    );
  }

  Widget _buildTabletDesktopLayout() {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: Column(
              children: [
                _buildHeader(),
                Text(
                  Localized.of(context).business_locations_question,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AppColors.black080D1C,
                        fontSize: 16,
                      ),
                ),
                SizedBox(height: 120.h),
                _buildLocationCards(),
                const Spacer(),
                BottomStepper(
                  currentStep: widget.currentStep,
                  totalSteps: widget.totalSteps,
                  onPrevious: widget.onPrevious,
                  onNext: () {
                    if (_selectedLocationType == BusinessLocationType.single) {
                      widget.onNext?.call();
                    }
                  },
                  isNextEnabled:
                      _selectedLocationType == BusinessLocationType.single,
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppImages.selectionLocationImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Responsive(
      mobile: _buildMobileLayout(),
      tablet: _buildTabletDesktopLayout(),
      desktop: _buildTabletDesktopLayout(),
    );
  }
}

enum BusinessLocationType {
  single,
  multiple,
}

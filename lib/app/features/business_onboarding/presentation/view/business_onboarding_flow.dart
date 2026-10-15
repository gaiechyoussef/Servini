import 'package:flutter/material.dart';
import 'package:srp/app/features/business_onboarding/presentation/widgets/business_completion.dart';
import 'package:srp/app/features/business_onboarding/presentation/widgets/business_features_selection.dart';
import 'package:srp/app/features/business_onboarding/presentation/widgets/business_info_form.dart';
import 'package:srp/app/features/business_onboarding/presentation/widgets/business_location_selection.dart';
import 'package:srp/app/features/business_onboarding/presentation/widgets/business_type_selection.dart';
import 'package:srp/config/colors/app_colors.dart';

class BusinessOnboardingFlow extends StatefulWidget {
  const BusinessOnboardingFlow({super.key});

  @override
  State<BusinessOnboardingFlow> createState() => _BusinessOnboardingFlowState();
}

class _BusinessOnboardingFlowState extends State<BusinessOnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentStep = 1;
  final int _totalSteps = 5;

  BusinessLocationType? _locationType;
  bool? _sameName;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 1) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onLocationSelected(BusinessLocationType type, bool? sameName) {
    setState(() {
      _locationType = type;
      _sameName = sameName;
    });
  }

  void _onBusinessTypeSelected(String type, List<String> categories) {
    setState(() {});
  }

  void _onBusinessInfoSubmitted(Map<String, dynamic> info) {
    setState(() {});
  }

  void _onFeaturesSelected(List<String> features) {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentStep = index + 1;
          });
        },
        children: [
          // Step 1: Business Location Selection
          BusinessLocationSelectionScreen(
            onLocationSelected: _onLocationSelected,
            onNext: _nextStep,
            onPrevious: _previousStep,
            currentStep: _currentStep,
            totalSteps: _totalSteps,
          ),

          // Step 2: Business Type Selection
          BusinessTypeSelectionScreen(
            onBusinessTypeSelected: _onBusinessTypeSelected,
            onNext: _nextStep,
            onPrevious: _previousStep,
            currentStep: _currentStep,
            totalSteps: _totalSteps,
          ),
          // Step 3: Business Features Selection
          BusinessFeaturesScreen(
            onFeaturesSelected: _onFeaturesSelected,
            onNext: _nextStep,
            onPrevious: _previousStep,
            currentStep: _currentStep,
            totalSteps: _totalSteps,
          ),
          // Step4: Business Information Form
          BusinessInfoFormScreen(
            locationType: _locationType,
            sameName: _sameName,
            onBusinessInfoSubmitted: _onBusinessInfoSubmitted,
            onNext: _nextStep,
            onPrevious: _previousStep,
            currentStep: _currentStep,
            totalSteps: _totalSteps,
          ),

          // Step 5: Completion Screen
          BusinessCompletionScreen(
            currentStep: _currentStep,
            totalSteps: _totalSteps,
          ),
        ],
      ),
    );
  }
}

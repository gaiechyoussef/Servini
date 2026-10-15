import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/utils/business_data.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/widgets/bottom_stepper.dart';
import 'package:srp/core/widgets/file_picker_bottom_sheet.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/social_media_expension_tile.dart';
import 'package:srp/generated/l10n.dart';
import 'dart:io';

class BusinessInfoFormScreen extends StatefulWidget {
  final dynamic locationType;
  final bool? sameName;
  final Function(Map<String, dynamic>) onBusinessInfoSubmitted;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final int currentStep;
  final int totalSteps;

  const BusinessInfoFormScreen({
    super.key,
    this.locationType,
    this.sameName,
    required this.onBusinessInfoSubmitted,
    this.onNext,
    this.onPrevious,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  State<BusinessInfoFormScreen> createState() => _BusinessInfoFormScreenState();
}

class _BusinessInfoFormScreenState extends State<BusinessInfoFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _businessNameController = TextEditingController();
  final TextEditingController _businessContactController =
      TextEditingController();
  final TextEditingController _businessAddressController =
      TextEditingController();
  final TextEditingController _businessEmailController =
      TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _raisonSocialeController =
      TextEditingController();
  final TextEditingController _siegeSocialeController = TextEditingController();
  final TextEditingController _matriculeFiscaleController =
      TextEditingController();
  final TextEditingController _branchesCountController =
      TextEditingController();
  final TextEditingController _employeesCountController =
      TextEditingController();

  final FocusNode _businessNameFocus = FocusNode();
  final FocusNode _businessContactFocus = FocusNode();
  final FocusNode _businessAddressFocus = FocusNode();
  final FocusNode _businessEmailFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _raisonSocialeFocus = FocusNode();
  final FocusNode _siegeSocialeFocus = FocusNode();
  final FocusNode _matriculeFiscaleFocus = FocusNode();
  final FocusNode _branchesCountFocus = FocusNode();
  final FocusNode _employeesCountFocus = FocusNode();

  bool? _sameNameAndSocial;
  int _employeesCount = 1;

  File? _patentFile;
  File? _rneFile;

  @override
  void dispose() {
    _businessNameController.dispose();
    _businessContactController.dispose();
    _businessAddressController.dispose();
    _businessEmailController.dispose();
    _phoneController.dispose();
    _raisonSocialeController.dispose();
    _siegeSocialeController.dispose();
    _matriculeFiscaleController.dispose();
    _branchesCountController.dispose();
    _employeesCountController.dispose();

    _businessNameFocus.dispose();
    _businessContactFocus.dispose();
    _businessAddressFocus.dispose();
    _businessEmailFocus.dispose();
    _phoneFocus.dispose();
    _raisonSocialeFocus.dispose();
    _siegeSocialeFocus.dispose();
    _matriculeFiscaleFocus.dispose();
    _branchesCountFocus.dispose();
    _employeesCountFocus.dispose();
    super.dispose();
  }

  Future<void> _pickPatentFile() async {
    final file = await FilePickerService.pickFile(
      context: context,
      title: 'Select Patent File',
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );

    if (file != null) {
      setState(() {
        _patentFile = file;
      });
    }
  }

  Future<void> _pickRneFile() async {
    final file = await FilePickerService.pickFile(
      context: context,
      title: 'Select RNE File',
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );

    if (file != null) {
      setState(() {
        _rneFile = file;
      });
    }
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(24.w),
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
    );
  }

  Widget _buildMobileForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).tell_us_business_info,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: _businessNameController,
          focusNode: _businessNameFocus,
          label: 'What is your business name ?',
          hintText: 'Business name',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: _businessEmailController,
          focusNode: _businessEmailFocus,
          label: 'Business email',
          hintText: 'Business email',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: _businessContactController,
          focusNode: _businessContactFocus,
          label: 'Business contact',
          hintText: 'Business contact',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: TextEditingController(),
          focusNode: FocusNode(),
          label: 'Country',
          hintText: 'Please Select',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          suffixIcon: const Icon(Icons.arrow_drop_down),
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: _businessAddressController,
          focusNode: _businessAddressFocus,
          label: 'Business address',
          hintText: 'Business address',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: TextEditingController(),
          focusNode: FocusNode(),
          label: 'State',
          hintText: 'State',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          suffixIcon: const Icon(Icons.arrow_drop_down),
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: TextEditingController(
            text: _patentFile?.path.split('/').last ?? '',
          ),
          focusNode: FocusNode(),
          label: 'Patente',
          hintText: 'Importer votre patente',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          readOnly: true,
          prefixIcon: SizedBox(
            width: 78,
            height: 35,
            child: ElevatedButton(
              onPressed: _pickPatentFile,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppColors.greyDBDBDB,
                side: const BorderSide(
                  color: AppColors.black080D1C,
                  width: 1,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              child: Text(
                'Parcourir...',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: AppColors.black080D1C,
                      fontSize: 14,
                    ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: TextEditingController(
            text: _rneFile?.path.split('/').last ?? '',
          ),
          focusNode: FocusNode(),
          label: 'RNE',
          hintText: 'Importer le RNE',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          readOnly: true,
          prefixIcon: SizedBox(
            width: 78,
            height: 35,
            child: ElevatedButton(
              onPressed: _pickRneFile,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: AppColors.greyDBDBDB,
                side: const BorderSide(color: AppColors.black080D1C, width: 1),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              child: Text(
                'Parcourir...',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: AppColors.black080D1C,
                      fontSize: 14,
                    ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: _siegeSocialeController,
          focusNode: _siegeSocialeFocus,
          label: 'Siège Sociale',
          hintText: 'Siège Sociale',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: _matriculeFiscaleController,
          focusNode: _matriculeFiscaleFocus,
          label: 'Matricule Fiscale',
          hintText: 'Matricule Fiscale',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20.h),
        InputTextField(
          controller: _raisonSocialeController,
          focusNode: _raisonSocialeFocus,
          label: 'Raison Sociale',
          hintText: 'Raison Sociale',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: 20.h),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Nombre d\'employé(e)s',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: AppColors.black354665,
                  ),
            ),
            SizedBox(height: 4.h),
            Container(
              height: 56.h,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.greyD0D0D0),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (_employeesCount > 1) {
                          _employeesCount--;
                        }
                      });
                    },
                    icon: const Icon(Icons.remove),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        _employeesCount.toString(),
                        style:
                            Theme.of(context).textTheme.displayMedium?.copyWith(
                                  color: AppColors.blue64748B,
                                  fontSize: 20,
                                ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _employeesCount++;
                      });
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 20.h),
        SocialMediaExpansionTile(
            socialMediaLinks: BusinessData.socialMediaLinks),
      ],
    );
  }

  Widget _buildTabletDesktopForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Localized.of(context).tell_us_business_info,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
        ),
        SizedBox(height: 10.h),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  InputTextField(
                    controller: _raisonSocialeController,
                    focusNode: _raisonSocialeFocus,
                    label: 'Raison Sociale',
                    hintText: 'Raison Sociale',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: _businessContactController,
                    focusNode: _businessContactFocus,
                    label: 'Business contact',
                    hintText: 'Business contact',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: _businessAddressController,
                    focusNode: _businessAddressFocus,
                    label: 'Business address',
                    hintText: 'Business address',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: TextEditingController(
                      text: _patentFile?.path.split('/').last ?? '',
                    ),
                    focusNode: FocusNode(),
                    label: 'Patent',
                    hintText: 'Upload your Patent',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    readOnly: true,
                    prefixIcon: SizedBox(
                      width: 78,
                      height: 35,
                      child: ElevatedButton(
                        onPressed: _pickPatentFile,
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: AppColors.greyDBDBDB,
                          side: const BorderSide(
                              color: AppColors.black080D1C, width: 1),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                        ),
                        child: Text(
                          'browse...',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                color: AppColors.black080D1C,
                                fontSize: 14,
                              ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: _siegeSocialeController,
                    focusNode: _siegeSocialeFocus,
                    label: 'Siège Sociale',
                    hintText: 'Siège Sociale',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: _matriculeFiscaleController,
                    focusNode: _matriculeFiscaleFocus,
                    label: 'Matricule Fiscale',
                    hintText: 'Matricule Fiscale',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  SocialMediaExpansionTile(
                      socialMediaLinks: BusinessData.socialMediaLinks)
                ],
              ),
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: Column(
                children: [
                  InputTextField(
                    controller: _businessEmailController,
                    focusNode: _businessEmailFocus,
                    label: 'Business email',
                    hintText: 'Business email',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: TextEditingController(),
                    focusNode: FocusNode(),
                    label: 'Country',
                    hintText: 'Please Select',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    suffixIcon: const Icon(Icons.arrow_drop_down),
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: TextEditingController(),
                    focusNode: FocusNode(),
                    label: 'State',
                    hintText: 'State',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    suffixIcon: const Icon(Icons.arrow_drop_down),
                  ),
                  SizedBox(height: 20.h),
                  InputTextField(
                    controller: TextEditingController(
                      text: _rneFile?.path.split('/').last ?? '',
                    ),
                    focusNode: FocusNode(),
                    label: 'RNE',
                    hintText: 'Upload your RNE',
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    readOnly: true,
                    prefixIcon: SizedBox(
                      width: 78,
                      height: 35,
                      child: ElevatedButton(
                        onPressed: _pickRneFile,
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: AppColors.greyDBDBDB,
                          side: const BorderSide(
                              color: AppColors.black080D1C, width: 1),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                        ),
                        child: Text(
                          'browse...',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                color: AppColors.black080D1C,
                                fontSize: 14,
                              ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nombre d\'employé(e)s',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: AppColors.black354665,
                            ),
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        height: 56.h,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.greyD0D0D0),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  if (_employeesCount > 1) {
                                    _employeesCount--;
                                  }
                                });
                              },
                              icon: const Icon(Icons.remove),
                            ),
                            Expanded(
                              child: Center(
                                child: Text(
                                  _employeesCount.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                        color: AppColors.blue64748B,
                                        fontSize: 20,
                                      ),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  _employeesCount++;
                                });
                              },
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Form(
                key: _formKey,
                child: Responsive.isMobile(context)
                    ? _buildMobileForm()
                    : _buildTabletDesktopForm(),
              ),
            ),
          ),
          BottomStepper(
            currentStep: widget.currentStep,
            totalSteps: widget.totalSteps,
            onPrevious: widget.onPrevious,
            onNext: () {
              if (_formKey.currentState?.validate() ?? false) {
                final businessInfo = {
                  'businessName': _businessNameController.text,
                  'businessContact': _businessContactController.text,
                  'businessAddress': _businessAddressController.text,
                  'businessEmail': _businessEmailController.text,
                  'phone': _phoneController.text,
                  'raisonSociale': _raisonSocialeController.text,
                  'siegeSociale': _siegeSocialeController.text,
                  'matriculeFiscale': _matriculeFiscaleController.text,
                  'branchesCount': _branchesCountController.text,
                  'employeesCount': _employeesCount,
                  'sameNameAndSocial': _sameNameAndSocial,
                  'patentFile': _patentFile?.path,
                  'rneFile': _rneFile?.path,
                };
                widget.onBusinessInfoSubmitted(businessInfo);
                widget.onNext?.call();
              }
            },
            isNextEnabled: true,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/hr/presentation/widgets/mobile/mobile_hr_action_widget.dart';
import 'package:srp/app/features/hr/presentation/view/tablet/tablet_hr_staff_profile_view.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/app_switch_widget.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class MobileHrMainView extends StatefulWidget {
  const MobileHrMainView({super.key});

  @override
  State<MobileHrMainView> createState() => _MobileHrMainViewState();
}

class _MobileHrMainViewState extends State<MobileHrMainView> {
  List<String> availableItems = [
    Localized.current.statistic,
    Localized.current.staff_profiles,
    Localized.current.roles,
    Localized.current.staff_preserence,
    Localized.current.shift,
    Localized.current.settings,
  ];
  void _handleCardTap(String title) {
    final localized = Localized.of(context);

    if (title.toLowerCase() == localized.statistic.toLowerCase()) {
      // Navigate to Accounts screen
      // context.push('/accounts');
    } else if (title.toLowerCase() == localized.staff_profiles.toLowerCase()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const StaffProfilesView(),
        ),
      );
    } else if (title.toLowerCase() == localized.roles.toLowerCase()) {
      // Navigate to Roles screen
      // context.push('/roles');
    } else if (title.toLowerCase() ==
        localized.staff_preserence.toLowerCase()) {
      // Navigate to Staff Appearance screen
      // context.push('/staff-appearance');
    } else if (title.toLowerCase() == localized.shift.toLowerCase()) {
      // Navigate to Archive accounts screen
      // context.push('/archive-accounts');
    } else if (title.toLowerCase() == localized.settings.toLowerCase()) {
      // Navigate to Archive accounts screen
      // context.push('/archive-accounts');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: SvgPicture.asset(
                          AppImages.arrowBackIconPath,
                          width: 16.w,
                          height: 14.h,
                          colorFilter: const ColorFilter.mode(
                            AppColors.whiteColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      Text(
                        Localized.of(context).hr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.notifications_outlined,
                              color: Colors.white,
                            ),
                            onPressed: () {},
                          ),
                          Positioned(
                            right: 12,
                            top: 12,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
              InputTextField(
                controller: TextEditingController(),
                focusNode: FocusNode(),
                keyboardType: TextInputType.text,
                hintText: Localized.of(context).search,
                label: emptyString,
                prefixIcon: SvgPicture.asset(
                  AppImages.searchIconPath,
                  colorFilter: const ColorFilter.mode(
                    AppColors.grey8C8C8C,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              16.h.verticalSpace,
              GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 5.h,
                  mainAxisSpacing: 4.w,
                  childAspectRatio: 1.5,
                ),
                itemCount: availableItems.length,
                itemBuilder: (context, index) {
                  final currentItem = availableItems[index];
                  return MobileHrActionWidget(
                    title: currentItem,
                    onTap: () => _handleCardTap(
                      currentItem,
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

class EditProfileModalSheet extends StatefulWidget {
  final String? phoneNumber;
  final String? email;
  final String? department;
  final String? shift;
  final bool isActive;

  const EditProfileModalSheet({
    Key? key,
    this.phoneNumber,
    this.email,
    this.department,
    this.shift,
    this.isActive = true,
  }) : super(key: key);

  @override
  State<EditProfileModalSheet> createState() => _EditProfileModalSheetState();
}

class _EditProfileModalSheetState extends State<EditProfileModalSheet> {
  late TextEditingController phoneController;
  late TextEditingController emailController;
  String? selectedDepartment;
  String? selectedShift;
  late bool isAccountActive;

  final List<String> departments = [
    'Cuisinier',
    'Serveur',
    'Waiter',
    'Rom service',
    'Receptionist',
  ];

  final List<String> shifts = [
    'Shift 1 (08:00-15:00)',
    'Shift 2 (14:00-20:00)',
    'Shift 3 (20:00-02:00)',
  ];

  @override
  void initState() {
    super.initState();
    phoneController =
        TextEditingController(text: widget.phoneNumber ?? '00 000 000');
    emailController =
        TextEditingController(text: widget.email ?? 'email@gmail.com');

    // Only set if the department exists in the list, otherwise use first item
    selectedDepartment = departments.contains(widget.department)
        ? widget.department
        : departments.first;

    // Only set if the shift exists in the list, otherwise use first item
    selectedShift = shifts.contains(widget.shift) ? widget.shift : shifts.first;

    isAccountActive = widget.isActive;
  }

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1a1a1a),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[700],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Modifier profile',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Phone Number
              const Text(
                'Phone number',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: phoneController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: '00 000 000',
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  filled: true,
                  fillColor: const Color(0xFF2a2a2a),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: Color(0xFFFF5722), width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Email Address
              const Text(
                'Email Address',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailController,
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'email@gmail.com',
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  filled: true,
                  fillColor: const Color(0xFF2a2a2a),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: Color(0xFFFF5722), width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Department / Subdepartment
              const Text(
                'Department / Subdepartment',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2a2a2a),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonFormField<String>(
                  initialValue: selectedDepartment,
                  dropdownColor: const Color(0xFF2a2a2a),
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xFFFF5722), width: 2),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                  icon:
                      const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  items: departments.map((String dept) {
                    return DropdownMenuItem<String>(
                      value: dept,
                      child: Text(dept),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedDepartment = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Shift
              const Text(
                'Shift',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF2a2a2a),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonFormField<String>(
                  initialValue: selectedShift,
                  dropdownColor: const Color(0xFF2a2a2a),
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xFFFF5722), width: 2),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                  icon:
                      const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                  items: shifts.map((String shift) {
                    return DropdownMenuItem<String>(
                      value: shift,
                      child: Text(shift),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedShift = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Active Account Toggle
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2a2a2a),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Active account',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    AppSwitchWidget(
                      isActive: isAccountActive,
                      switchValueUpdated: (value) {
                        setState(() {
                          isAccountActive = value;
                        });
                      },
                    )
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: const Color(0xFF2a2a2a),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Handle save logic
                        final result = {
                          'phone': phoneController.text,
                          'email': emailController.text,
                          'department': selectedDepartment,
                          'shift': selectedShift,
                          'isActive': isAccountActive,
                        };
                        Navigator.pop(context, result);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: const Color(0xFFFF5722),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Save',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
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
    );
  }
}

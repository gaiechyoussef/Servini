import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_pin_entry_drawer.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/employee_profile_card.dart';
import 'package:srp/app/features/pos/presentation/widgets/common/pos_qr_code_widget.dart';
import 'package:srp/generated/l10n.dart';

class POSSplashScreen extends StatefulWidget {
  final VoidCallback? onPinSuccess;

  const POSSplashScreen({
    super.key,
    this.onPinSuccess,
  });

  @override
  State<POSSplashScreen> createState() => _POSSplashScreenState();
}

class _POSSplashScreenState extends State<POSSplashScreen> {
  bool _showPinEntry = false;
  bool _isLoading = false;

  void _showPinDrawer() {
    setState(() {
      _showPinEntry = true;
    });
  }

  void _onPinSuccess() {
    setState(() {
      _isLoading = true;
    });

    // Simulate loading
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        widget.onPinSuccess?.call();
      }
    });
  }

  void _onPinCancel() {
    setState(() {
      _showPinEntry = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black080D1C,
      body: Stack(
        children: [
          _buildMainContent(),

          // PIN Entry Drawer
          if (_showPinEntry)
            POSPinEntryDrawer(
              onSuccess: _onPinSuccess,
              onCancel: _onPinCancel,
            ),

          // Loading overlay
          if (_isLoading)
            Container(
              color: AppColors.black080D1C.withOpacity(0.8),
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryColor,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.posBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.black080D1C.withOpacity(0.7),
              AppColors.black080D1C.withOpacity(0.9),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              children: [
                _buildTopBar(),
                SizedBox(height: 149.h),
                Expanded(
                  child: Row(
                    children: [
                      _buildQuickAccessButtons(),

                      Expanded(
                        child: _buildCenterSection(),
                      ),

                      _buildRightSection(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                color: AppColors.whiteColor,
                size: 14.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                'Notifications',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                'Wed, 07 May 2025',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(width: 16.w),
              Icon(
                Icons.access_time,
                color: AppColors.whiteColor,
                size: 14.sp,
              ),
              SizedBox(width: 4.w),
              Text(
                '07:59 AM',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(width: 16.w),
              Icon(
                Icons.wb_sunny,
                color: AppColors.whiteColor,
                size: 14.sp,
              ),
              SizedBox(width: 4.w),
              Text(
                'Sunny Day',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
          Row(
            children: [
              Icon(
                Icons.calendar_today,
                color: AppColors.whiteColor,
                size: 14.sp,
              ),
              SizedBox(width: 8.w),
              Text(
                'Notes',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.whiteColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessButtons() {
    return Container(
      width: 350.w,
      child: Column(
        children: [
          _buildQuickAccessButton('T1', AppColors.green00CC99, 0),
          SizedBox(height: 12.h),
          _buildQuickAccessButton('T2', AppColors.blue0066FF, 1),
          SizedBox(height: 12.h),
          _buildQuickAccessButton('T3', AppColors.yellowF2C94C, 2),
          SizedBox(height: 12.h),
          _buildQuickAccessButton('T4', AppColors.redDE1B1B, 3),
          SizedBox(height: 12.h),
          const Spacer(),
          SizedBox(
            child: Row(
              children: [
                SvgPicture.asset(
                  AppImages.appIconWithFilledBagroundIconPath,
                  width: 40.w,
                  height: 50.h,
                ),
                SizedBox(
                  width: 10.w,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SRP',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.primaryColor,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        Localized.of(context).streamline_your_operation,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.primaryColor,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
        ],
      ),
    );
  }

  Widget _buildQuickAccessButton(String label, Color color, int index) {
    return GestureDetector(
      onTap: _showPinDrawer,
      child: Container(
        width: double.infinity,
        height: 90.h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Center(
          child: Text(
            '$label <20',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w900,
                fontSize: 50.sp,
                fontFamily: 'Poppins'),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterSection() {
    return Column(
      children: [
        Container(
          height: 441.h,
          width: 441.w,
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(32.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.blackColor.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            image: const DecorationImage(
              image: AssetImage(AppImages.sampleBusiness),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            EmployeeProfileCard(
              name: 'Ahmad Sellemi',
              imagePath: AppImages.employee1,
              onTap: _showPinDrawer,
            ),
            EmployeeProfileCard(
              name: 'Wassim Amri',
              imagePath: AppImages.employee2,
              onTap: _showPinDrawer,
            ),
            EmployeeProfileCard(
              name: 'Mouna kassab',
              imagePath: AppImages.employee3,
              onTap: _showPinDrawer,
            ),
          ],
        ),
        SizedBox(width: 12.w),
      ],
    );
  }

  Widget _buildRightSection() {
    return Container(
      width: 300.w,
      child: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                _buildNotificationCard(
                  'Payment for order could not be proceed if the client pay by card. 9:00 AM',
                  AppColors.redE14D5A,
                  Icons.close,
                ),
                SizedBox(height: 12.h),
                _buildNotificationCard(
                  'Sandiwchs Order will not delivered today. 7:30 AM 1H30min',
                  AppColors.yellowF9A825,
                  Icons.warning,
                ),
                SizedBox(height: 12.h),
                _buildNotificationCard(
                  'Check table number: T0-01 8:00 AM 1 hour',
                  AppColors.green0BC2AA,
                  Icons.check,
                ),
                SizedBox(height: 12.h),
                _buildNotificationCard(
                  'The garden area is closed today. 7:00 AM 2 hours',
                  AppColors.blue0066FF,
                  Icons.info,
                ),
              ],
            ),
          ),

          SizedBox(height: 24.h),

          POSQRCodeWidget(
            onTap: _showPinDrawer,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(String message, Color color, IconData icon) {
    return Container(
      height: 90.h,
      decoration: BoxDecoration(
        color: AppColors.black282828,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Container(
            width: 10.w,
            decoration: BoxDecoration(color: color),
          ),
          SizedBox(width: 6.w),
          Icon(
            icon,
            color: color,
            size: 20.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.whiteColor,
                  ),
            ),
          ),
          SizedBox(width: 6.w),
        ],
      ),
    );
  }
}

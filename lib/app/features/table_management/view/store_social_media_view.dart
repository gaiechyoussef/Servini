import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';

class SocialMediaLinksWidget extends StatefulWidget {
  const SocialMediaLinksWidget({Key? key}) : super(key: key);

  @override
  State<SocialMediaLinksWidget> createState() => _SocialMediaLinksWidgetState();
}

class _SocialMediaLinksWidgetState extends State<SocialMediaLinksWidget> {
  final TextEditingController _facebookController = TextEditingController();
  final TextEditingController _instagramController = TextEditingController();
  final TextEditingController _youtubeController = TextEditingController();
  final TextEditingController _tiktokController = TextEditingController();

  @override
  void dispose() {
    _facebookController.dispose();
    _instagramController.dispose();
    _youtubeController.dispose();
    _tiktokController.dispose();
    super.dispose();
  }

  Widget _buildSocialMediaField({
    required String iconPath,
    required String hintText,
    required TextEditingController controller,
    required Color iconBackgroundColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          // Social media icon with background
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.greyEFF4F5,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: SvgPicture.asset(
                AppImages.gridIconPath,
                width: 24,
                height: 24,
              ),
            ),
          ),
          4.w.horizontalSpace,
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFFE9ECEF),
                  width: 1,
                ),
              ),
              child: TextField(
                controller: controller,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF495057),
                ),
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6C757D),
                  ),
                  enabledBorder: InputBorder.none,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  prefixIcon: Container(
                    width: 24.w,
                    height: 24.h,
                    padding: const EdgeInsets.all(
                        12), // Add padding to center the icon
                    child: SvgPicture.asset(
                      iconPath,
                      fit: BoxFit.contain,
                    ),
                  ),
                  suffixIcon: Container(
                    width: 24.w,
                    height: 24.h,
                    padding: const EdgeInsets.all(
                        12), // Add padding to center the icon
                    child: SvgPicture.asset(
                      AppImages.editIconPath,
                      fit: BoxFit.contain,
                    ),
                  ),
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
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Edit button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(), // Empty space for alignment
              TextButton(
                onPressed: () {
                  // Handle edit mode toggle
                },
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Edit',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFFF6B35),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Facebook field
          _buildSocialMediaField(
            iconPath: AppImages.facebookIconPath,
            hintText: 'Copy here your facebook link',
            controller: _facebookController,
            iconBackgroundColor: const Color(0xFF1877F2),
          ),

          // Instagram field
          _buildSocialMediaField(
            iconPath: AppImages.instagramIconPath,
            hintText: 'Copy here your instagram link',
            controller: _instagramController,
            iconBackgroundColor: const Color(0xFFE4405F),
          ),

          // YouTube field
          _buildSocialMediaField(
            iconPath: AppImages.youtubeIconPath,
            hintText: 'Copy here your youtube link',
            controller: _youtubeController,
            iconBackgroundColor: const Color(0xFFFF0000),
          ),

          // TikTok field
          _buildSocialMediaField(
            iconPath: AppImages.tiktokIconPath, // Add this to your AppImages
            hintText: 'Copy here your tiktok link',
            controller: _tiktokController,
            iconBackgroundColor: const Color(0xFF000000),
          ),

          // Save button
          Align(
            alignment: Alignment.topRight,
            child: SizedBox(
              width: 343.w,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  // Handle save action
                  print('Facebook: ${_facebookController.text}');
                  print('Instagram: ${_instagramController.text}');
                  print('YouTube: ${_youtubeController.text}');
                  print('TikTok: ${_tiktokController.text}');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B35),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                  shadowColor: Colors.transparent,
                ),
                child: const Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Usage example
class SocialMediaLinksPage extends StatelessWidget {
  const SocialMediaLinksPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: const SocialMediaLinksWidget(),
            ),
          ),
        ),
      ),
    );
  }
}

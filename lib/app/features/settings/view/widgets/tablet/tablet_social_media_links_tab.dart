import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/app/features/settings/view/bloc/social_media/store_social_media_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/social_media/store_social_media_event.dart';
import 'package:srp/app/features/settings/view/bloc/social_media/store_social_media_state.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class TabletSocialMediaLinksTab extends StatelessWidget {
  const TabletSocialMediaLinksTab({Key? key}) : super(key: key);

  Widget _buildSocialMediaField({
    required String hintText,
    required String iconPath,
    required TextEditingController controller,
    required FocusNode focusNode,
    required bool isLoading,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 26.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 18.h),
            child: Container(
              width: 48.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: AppColors.greyEFF4F5,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppImages.gridIconPath,
                  width: 24.w,
                  height: 24.h,
                ),
              ),
            ),
          ),
          8.w.horizontalSpace,
          Expanded(
            child: InputTextField(
              controller: controller,
              focusNode: focusNode,
              hintText: hintText,
              keyboardType: TextInputType.url,
              label: emptyString,
              enabled: !isLoading,
              prefixIcon: Padding(
                padding: EdgeInsets.all(12.w),
                child: iconPath == AppImages.facebookIconPath ||
                        iconPath == AppImages.instagramIcon ||
                        iconPath == AppImages.youtubeIcon
                    ? SvgPicture.asset(iconPath)
                    : ThemedSvg(
                        iconPath,
                        width: 24.w,
                        height: 24.h,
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
    return BlocProvider(
      create: (context) =>
          sl<SocialMediaLinksBloc>()..add(const FetchSocialMediaLinksEvent()),
      child: BlocConsumer<SocialMediaLinksBloc, SocialMediaLinksState>(
        listener: (context, state) {
          if (state is SocialMediaLinksLoaded && state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
          }
          if (state is SocialMediaLinksLoaded && state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: Colors.green,
              ),
            );
            // Refresh data after successful update
            context
                .read<SocialMediaLinksBloc>()
                .add(const FetchSocialMediaLinksEvent());
          }
        },
        builder: (context, state) {
          final bloc = context.read<SocialMediaLinksBloc>();

          if (state is SocialMediaLinksLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SocialMediaLinksError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${state.message}',
                    style: const TextStyle(color: Colors.red),
                  ),
                  16.h.verticalSpace,
                  ElevatedButton(
                    onPressed: () => context
                        .read<SocialMediaLinksBloc>()
                        .add(const FetchSocialMediaLinksEvent()),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final isLoading =
              state is SocialMediaLinksLoaded ? state.isLoading : false;

          return Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(16.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSocialMediaField(
                      hintText: 'Copy here your facebook link',
                      iconPath: AppImages.facebookIconPath,
                      controller: bloc.facebookController,
                      focusNode: bloc.facebookFocusNode,
                      isLoading: isLoading,
                    ),
                    16.h.verticalSpace,
                    _buildSocialMediaField(
                      hintText: 'Copy here your instagram link',
                      iconPath: AppImages.instagramIcon,
                      controller: bloc.instagramController,
                      focusNode: bloc.instagramFocusNode,
                      isLoading: isLoading,
                    ),
                    16.h.verticalSpace,
                    _buildSocialMediaField(
                      hintText: 'Copy here your youtube link',
                      iconPath: AppImages.youtubeIconPath,
                      controller: bloc.youtubeController,
                      focusNode: bloc.youtubeFocusNode,
                      isLoading: isLoading,
                    ),
                    16.h.verticalSpace,
                    _buildSocialMediaField(
                      hintText: 'Copy here your twitter link',
                      iconPath: AppImages.tiktokIconPath,
                      controller: bloc.twitterController,
                      focusNode: bloc.twitterFocusNode,
                      isLoading: isLoading,
                    ),
                    24.h.verticalSpace,
                    // Save button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 26.w),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: SizedBox(
                          width: 343.w,
                          height: 48.h,
                          child: ElevatedButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    context.read<SocialMediaLinksBloc>().add(
                                          const UpdateSocialMediaLinksEvent(),
                                        );
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF6B35),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              elevation: 0,
                              shadowColor: Colors.transparent,
                            ),
                            child: Text(
                              Localized.of(context).save,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (isLoading)
                Container(
                  color: Colors.black.withValues(alpha: .3),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

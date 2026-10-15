import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:srp/app/features/catalog/domain/catalog_entity.dart';
import 'package:srp/app/features/hr/presentation/widgets/mobile/mobile_hr_action_widget.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';
import 'package:srp/core/widgets/input_text_field.dart';
import 'package:srp/generated/l10n.dart';

class MobileCatalogSettingsView extends StatefulWidget {
  const MobileCatalogSettingsView({
    required this.selectedCatalog,
    super.key,
  });
  final CatalogEntity selectedCatalog;
  @override
  State<MobileCatalogSettingsView> createState() =>
      _MobileCatalogSettingsViewState();
}

class _MobileCatalogSettingsViewState extends State<MobileCatalogSettingsView> {
  List<String> availableItems = [
    Localized.current.category,
    Localized.current.items,
    Localized.current.extra,
    Localized.current.choices,
    Localized.current.settings,
  ];
  void _handleCardTap(String title) {
    final localized = Localized.of(context);

    if (title.toLowerCase() == localized.category.toLowerCase()) {
      context.push(
        AppRouter.mobileSelectedCatalogDetailsView,
        extra: widget.selectedCatalog,
      );
    } else if (title.toLowerCase() == localized.items.toLowerCase()) {
      context.push(AppRouter.mobileItemDetailsViewScreenPath);
    } else if (title.toLowerCase() == localized.extra.toLowerCase()) {
      context.push(AppRouter.mobileItemDetailsViewScreenPath);
    } else if (title.toLowerCase() == localized.choices.toLowerCase()) {
      context.push(AppRouter.mobileItemDetailsViewScreenPath);
    } else if (title.toLowerCase() == localized.settings.toLowerCase()) {
      context.push(AppRouter.mobileItemDetailsViewScreenPath);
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
                      8.w.horizontalSpace,
                      Text(
                        Localized.of(context).catalog,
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

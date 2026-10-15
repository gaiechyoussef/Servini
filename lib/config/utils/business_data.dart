import 'package:flutter/material.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/widgets/social_media_expension_tile.dart';
import 'package:srp/generated/l10n.dart';

class BusinessData {
  static final List<Map<String, dynamic>> businessTypes = [
    {
      'title': Localized().food_and_beverage,
      'imagePath': Image.asset(AppImages.foodAndBav),
    },
    {
      'title': Localized().retail,
      'imagePath': Image.asset(AppImages.retail),
    },
    {
      'title': Localized().beauty_and_wellness,
      'imagePath': Image.asset(AppImages.beauty),
    },
    {
      'title': Localized().sports,
      'imagePath': Image.asset(AppImages.sport),
    },
    {
      'title': Localized().products,
      'imagePath': Image.asset(AppImages.product),
    },
  ];

  static final List<Map<String, dynamic>> businessCategories = [
    {
      'title': Localized().bar_club_lounge,
      'imagePath': Image.asset(AppImages.bar),
    },
    {
      'title': Localized().bakery,
      'imagePath': Image.asset(AppImages.bakery),
    },
    {
      'title': Localized().coffee_tea_shop,
      'imagePath': Image.asset(AppImages.coffee),
    },
    {
      'title': Localized().food_truck,
      'imagePath': Image.asset(AppImages.foodTruck),
    },
    {
      'title': Localized().grocery_store,
      'imagePath': Image.asset(AppImages.grocery),
    },
    {
      'title': Localized().fast_food,
      'imagePath': Image.asset(AppImages.fastFood),
    },
    {
      'title': Localized().other,
      'imagePath': Image.asset(AppImages.other),
    },
  ];

  final List<Map<String, dynamic>> businessFeatures = [
    {
      'title': 'Point of sale',
      'imagePath': Image.asset(AppImages.other),
    },
    {
      'title': 'KDS',
      'imagePath': Image.asset(AppImages.other),
    },
    {
      'title': 'Online ordering',
      'imagePath': Image.asset(AppImages.other),
    },
    {
      'title': 'Booking',
      'imagePath': Image.asset(AppImages.other),
    },
    {
      'title': 'CRM',
      'imagePath': Image.asset(AppImages.other),
    },
    {
      'title': 'SRM',
      'imagePath': Image.asset(AppImages.other),
    },
    {
      'title': 'RH',
      'imagePath': Image.asset(AppImages.other),
    },
    {
      'title': 'Stock',
      'imagePath': Image.asset(AppImages.other),
    },
  ];

 static final   List<SocialMediaLink> socialMediaLinks = [
    SocialMediaLink(
      platform: 'Facebook',
      icon: AppImages.facebookIconPath,
      placeholder: 'Copy here your facebook link',
    ),
    SocialMediaLink(
      platform: 'YouTube',
      icon: AppImages.youtubeIcon,
      placeholder: 'Copy here your Youtube link',
    ),
    SocialMediaLink(
      platform: 'Instagram',
      icon: AppImages.instagramIcon,
      placeholder: 'Copy here your instagram link',
    ),
    SocialMediaLink(
      platform: 'TikTok',
      icon: AppImages.tiktokIcon,
      placeholder: 'Copy here your tiktok link',
    ),
  ];
}

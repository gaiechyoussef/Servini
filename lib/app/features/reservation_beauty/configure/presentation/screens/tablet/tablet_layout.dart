import 'package:flutter/material.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class ConfigureBeautyTabletWidget extends StatefulWidget {
  const ConfigureBeautyTabletWidget({super.key});

  @override
  State<ConfigureBeautyTabletWidget> createState() =>
      _ConfigureBeautyTabletWidgetState();
}

class _ConfigureBeautyTabletWidgetState
    extends State<ConfigureBeautyTabletWidget> {
  int _currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPaddings.allOffsetRegularPadding,
      child: Scaffold(
        backgroundColor: AppColors.transparentColor,
        body: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BeautyConfigSidebar(
                currentIndex: _currentPageIndex,
                onPageSelected: (index) =>
                    setState(() => _currentPageIndex = index),
              ),
              const VerticalDivider(
                color: AppColors.greyD0D0D0,
                thickness: 1,
                width: 1,
              ),
              Expanded(
                child: _buildCurrentPage(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentPage() {
    switch (_currentPageIndex) {
      case 0:
        return const GeneralSettingsBeautyTablet();
      case 1:
        return const ClientPreferencesNotificationsBeautyTablet();
      default:
        return const GeneralSettingsBeautyTablet();
    }
  }
}

import 'package:flutter/material.dart';
import 'package:srp/app/features/reservation_beauty/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ConfigureBeautyMobileWidget extends StatefulWidget {
  const ConfigureBeautyMobileWidget({super.key});

  @override
  State<ConfigureBeautyMobileWidget> createState() =>
      _ConfigureBeautyMobileWidgetState();
}

class _ConfigureBeautyMobileWidgetState
    extends State<ConfigureBeautyMobileWidget> {
  int _currentPageIndex = 0;
  bool _showSidebar = true;

  void _handlePageSelected(int index) {
    setState(() {
      _currentPageIndex = index;
      _showSidebar = false;
    });
  }

  void _handleBackToSidebar() {
    setState(() {
      _showSidebar = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
        leading: IconButton(
          icon: const ThemedSvg(AppImages.backIconPath),
          onPressed: () {
            if (_showSidebar) {
              Navigator.of(context).pop();
            } else {
              _handleBackToSidebar();
            }
          },
        ),
        title: Text(
          _showSidebar
              ? Localized.of(context).configuration
              : _getPageTitle(context),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: _showSidebar ? _buildMobileSidebar() : _buildCurrentPage(),
    );
  }

  String _getPageTitle(BuildContext context) {
    final titles = [
      Localized.of(context).general_settings,
      'Client Preferences & Notifications',
    ];
    return titles[_currentPageIndex];
  }

  Widget _buildCurrentPage() {
    switch (_currentPageIndex) {
      case 0:
        return GeneralSettingsBeautyMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 1:
        return ClientPreferencesNotificationsBeautyMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      default:
        return GeneralSettingsBeautyMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
    }
  }

  Widget _buildMobileSidebar() {
    return Padding(
      padding: AppPaddings.allOffsetLargePadding,
      child: BeautyMobileSidebar(
        currentPageIndex: _currentPageIndex,
        onPageSelected: _handlePageSelected,
      ),
    );
  }
}



import 'package:flutter/material.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ConfigureMobileWidget extends StatefulWidget {
  const ConfigureMobileWidget({
    Key? key,
  }) : super(key: key);

  @override
  State<ConfigureMobileWidget> createState() => _ConfigureLayoutState();
}

class _ConfigureLayoutState extends State<ConfigureMobileWidget> {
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
      Localized.of(context).table_capacity_management,
      Localized.of(context).time_scheduling_rules,
      Localized.of(context).cancellation_no_show_policies,
      Localized.of(context).notifications_integration,
      Localized.of(context).advanced_features,
    ];
    return titles[_currentPageIndex];
  }

  Widget _buildCurrentPage() {
    switch (_currentPageIndex) {
      case 0:
        return GeneralSettingsMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 1:
        return TableCapacityManagementMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 2:
        return TimeSchedulingRulesMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 3:
        return CancellationNoShowPoliciesMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 4:
        return NotificationsIntegrationMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 5:
        return AdvancedFeatureMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      default:
        return GeneralSettingsMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
    }
  }

  Widget _buildMobileSidebar() {
    return Padding(
      padding: AppPaddings.allOffsetLargePadding,
      child: MobileReservationSidebar(
        currentPageIndex: _currentPageIndex,
        onPageSelected: _handlePageSelected,
      ),
    );
  }
}

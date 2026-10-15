import 'package:flutter/material.dart';
import 'package:srp/app/features/reservation_sport/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class ConfigureSportMobileWidget extends StatefulWidget {
  const ConfigureSportMobileWidget({super.key});

  @override
  State<ConfigureSportMobileWidget> createState() =>
      _ConfigureSportMobileWidgetState();
}

class _ConfigureSportMobileWidgetState
    extends State<ConfigureSportMobileWidget> {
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
      Localized.of(context).sport_rules_slots_title,
      Localized.of(context).sport_delay_policy_title,
      Localized.of(context).sport_notifications_reminders_title,
    ];
    return titles[_currentPageIndex];
  }

  Widget _buildCurrentPage() {
    switch (_currentPageIndex) {
      case 0:
        return RulesSlotsSportMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 1:
        return DelayPolicySportMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      case 2:
        return NotificationsRemindersSportMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
      default:
        return RulesSlotsSportMobilePage(
          onBackToSidebar: _handleBackToSidebar,
        );
    }
  }

  Widget _buildMobileSidebar() {
    return Padding(
      padding: AppPaddings.allOffsetLargePadding,
      child: SportMobileSidebar(
        currentPageIndex: _currentPageIndex,
        onPageSelected: _handlePageSelected,
      ),
    );
  }
}



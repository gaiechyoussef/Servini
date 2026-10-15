import 'package:flutter/material.dart';
import 'package:srp/app/features/reservations_restaurant/configure/configure_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/paddings/app_paddings.dart';

class ConfigureTabletWidget extends StatefulWidget {
  const ConfigureTabletWidget({
    Key? key,
  }) : super(key: key);

  @override
  State<ConfigureTabletWidget> createState() => _ConfigureLayoutState();
}

class _ConfigureLayoutState extends State<ConfigureTabletWidget> {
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
              _buildSidebar(),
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
        return const GeneralSettingsPage();
      case 1:
        return const TableCapacityManagement();
      case 2:
        return const TimeSchedullingRules();
      case 3:
        return const CancellationNoshowPolicies();
      case 4:
        return const NotificationsIntegration();
      case 5:
        return const AdvancedFeature();
      default:
        return const GeneralSettingsPage();
    }
  }

  Widget _buildSidebar() {
    return ReservationSidebar(
      currentPageIndex: _currentPageIndex,
      onPageSelected: (index) {
        setState(() {
          _currentPageIndex = index;
        });
      },
    );
  }
}

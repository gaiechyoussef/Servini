import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:logger/logger.dart';
import 'package:srp/app/features/catalog/view/tablet/tablet_catalog_main_view.dart';
import 'package:srp/app/features/hr/presentation/view/tablet/tablet_hr_view.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/view/main_reservation_screen.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/screens/mobile/mobile_layout.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/screens/mobile/mobile_layout.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/presentation/view/main_reservation_screen.dart';
import 'package:srp/app/features/reservation_sport/reservation/presentation/screens/mobile/mobile_layout.dart';
import 'package:srp/app/features/reservation_sport/reservation/presentation/view/main_reservation_screen.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/settings/view/settings_screen.dart';
import 'package:srp/app/features/pos/presentation/view/tablet/pos_manager_view.dart';
import 'package:srp/app/features/stock/view/tablet/tablet_stock_view.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/config/enums/snack_bar_type.dart';
import 'package:srp/config/utils/snack_bar_utils.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/controllers/menu_app_bloc.dart';
import 'package:srp/app/features/kds/view/tablet/kds_view.dart';
import 'package:srp/app/features/online_menu/view/tablet/online_menu_main_view.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/transaction/presentation/screens/transaction_page_view.dart';
import 'package:srp/app/features/reports/presentation/view/reports_view.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';
import 'package:srp/core/widgets/date_picker_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart' as di;

void initEasyLoading() {
  EasyLoading.instance
    ..indicatorType = EasyLoadingIndicatorType.circle
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 40.0
    ..progressColor = Colors.transparent
    ..backgroundColor = Colors.transparent
    ..boxShadow = <BoxShadow>[]
    ..textColor = Colors.white
    ..indicatorColor = AppColors.primaryColor
    ..textColor = Colors.white
    ..userInteractions = false
    ..maskType = EasyLoadingMaskType.black;
}

void showErrorSnackBar(BuildContext context, String? message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message ?? Localized.of(context).uknown_error_occured),
      backgroundColor: AppColors.redE14D5A,
    ),
  );
}

Future<void> setupApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesManager.initSharedPreferences();
  await di.init();
  initEasyLoading();
}

String getTextBeforeEmail(BuildContext context, String emailAddress) {
  final fullText = Localized.of(context).reset_password_code_instruction(
    emailAddress,
  );
  final emailIndex = fullText.indexOf(emailAddress);
  return emailIndex > 0 ? fullText.substring(0, emailIndex) : '';
}

String getTextAfterEmail(BuildContext context, String emailAddress) {
  final fullText = Localized.of(context).reset_password_code_instruction(
    emailAddress,
  );
  final emailIndex = fullText.indexOf(emailAddress);
  final emailEndIndex = emailIndex + emailAddress.length;
  return emailEndIndex < fullText.length
      ? fullText.substring(emailEndIndex)
      : '';
}

String formatTime(TimeOfDay time) {
  String minute = time.minute.toString().padLeft(2, '0');
  String period = time.period == DayPeriod.am ? 'AM' : 'PM';
  int displayHour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
  return '$displayHour:$minute $period';
}

GlobalKey getFieldKey({
  required String fieldKey,
  required Map<String, GlobalKey<State<StatefulWidget>>> timeFieldKeys,
}) {
  if (!timeFieldKeys.containsKey(fieldKey)) {
    timeFieldKeys[fieldKey] = GlobalKey(debugLabel: fieldKey);
  }
  return timeFieldKeys[fieldKey]!;
}

Widget menuScreenBySelecteedIndex({required int index}) {
  switch (index) {
    case 0:
      return const ReportsView();
    case 1:
      // Trigger POS mode when POS is selected
      return BlocListener<MenuAppBloc, MenuAppState>(
        listener: (context, state) {
          if (state is MenuAppLoaded && state.selectedItem == 'POS') {
            context.read<MenuAppBloc>().add(const EnterPOSMode());
          }
        },
        child: const POSManager(),
      );
    case 2:
      return const KdsView();
    case 3:
      return const Center(
        child: Text('Comming soon'),
      );
    case 4:
      return const TransactionPageView();
    case 5:
      return const TabletStockView();
    case 6:
      return const TabletCatalogMainView();
    case 7:
      return const OnlineMenuMainView();
    case 8:
      return const ReservationMainScreen();
    // case 9:
    //   return const Responsive(
    //     mobile: MobileLayoutSportWidget(),
    //     tablet: ReservationMainScreenSport(),
    //     desktop: ReservationMainScreenSport(),
    //   );
    // case 10:
    //   return const ReservationMainScrennEsthetique();
    case 9:
      return const Center(
        child: Text('Comming soon'),
      );

    case 10:
      return const Center(
        child: Text('Comming soon'),
      );
    case 11:
      return const Center(
        child: Text('Comming soon'),
      );
    case 12:
      return const Center(
        child: Text('Comming soon'),
      );

    case 13:
      return const TabletHrView();

    case 14:
      return const Center(
        child: Text('Comming soon'),
      );
    case 15:
      return const Center(
        child: Text('Comming soon'),
      );
    case 16:
      return const SettingsScreenView();
    case 17:
      return const Center(
        child: Text('Comming soon'),
      );
    default:
      return const Center(
        child: Text('Comming soon'),
      );
  }
}

Widget menuScreenByMenuItemName({required String menuItemName}) {
  switch (menuItemName) {
    case 'Dashboard':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'POS':
      return const POSManager();
    case 'KDS':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Orders':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Transactions':
      return const TransactionPageView();
    case 'Stock':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Catalogues':
      return const TabletCatalogMainView();
    case 'Online Menu':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Reservations':
      return const Center(
        child: ReservationMobileWidget(),
      );
    // case 'Reservation Sport':
    //   return const Responsive(
    //     mobile: MobileLayoutSportWidget(),
    //     tablet: ReservationMainScreenSport(),
    //     desktop: ReservationMainScreenSport(),
    //   );
    // case 'Reservation Beauty':
    //   return const MobileLayoutEstWidget();
    case 'CRM':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'SRM':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Shift':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Reports':
      return const ReportsView();
    case 'HR':
      return const TabletHrView();
    case 'Accounting':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Notifications':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Settings':
      return const Center(
        child: Text('Comming soon'),
      );
    case 'Support':
      return const Center(
        child: Text('Comming soon'),
      );

    default:
      return const Center(
        child: Text('Comming soon'),
      );
  }
}

Color getRandomChipColor() {
  final random = Random();
  final chipColors = [
    Colors.blue[700]!,
    Colors.indigo[700]!,
    Colors.purple[700]!,
    Colors.deepPurple[700]!,
    Colors.pink[700]!,
    Colors.red[700]!,
    Colors.deepOrange[700]!,
    Colors.orange[700]!,
    Colors.teal[700]!,
    Colors.cyan[700]!,
    Colors.green[700]!,
    Colors.lightGreen[700]!,
    Colors.brown[700]!,
    Colors.blueGrey[700]!,
    const Color(0xFF1976D2),
    const Color(0xFF388E3C),
    const Color(0xFFD32F2F),
    const Color(0xFF7B1FA2),
    const Color(0xFF0097A7),
    const Color(0xFFF57C00),
  ];

  return chipColors[random.nextInt(chipColors.length)];
}

Future<void> setupUserSharedPreferencesUponSuccessfulLogin(
    {required String accessToken,
    required String refreshToken,
    required String organizationId,
    required String storeId}) async {
  await SharedPreferencesManager.addString(tokenKey, accessToken);
  await SharedPreferencesManager.addString(
    refreshTokenKey,
    refreshToken,
  );
  await SharedPreferencesManager.addString(
    organizationIdKey,
    organizationId,
  );
  await SharedPreferencesManager.addString(
    storeIdKey,
    storeId,
  );
}

void showUnexpectedErrorOccurredSnackBar() {
  showSnackBar(
    message: Localized.current.uknown_error_occured,
    type: SnackBarType.error,
  );
}

void showCustomDatePicker(
    {required BuildContext context,
    required dynamic Function(DateTime) onDateSelected}) {
  final now = DateTime.now();
  final firstDate = DateTime(now.year - 100);
  final lastDate = DateTime(now.year - 13);

  showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Localized.of(context).signup_choose_dob,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          // Calendar
          Expanded(
            child: BirthDateCalendar(
              onDateSelected: onDateSelected,
              firstDate: firstDate,
              lastDate: lastDate,
            ),
          ),
        ],
      ),
    ),
  );
}

var logger = Logger(
  printer: PrettyPrinter(
    methodCount: 2,
    errorMethodCount: 5,
    lineLength: 80,
    colors: true,
    printEmojis: true,
  ),
);

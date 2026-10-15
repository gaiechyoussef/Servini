import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_bloc.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';
import 'package:srp/generated/l10n.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
const String token = "TOKEN";
const String refreshToken = "REFRESH_TOKEN";

const String tokenKey = "TOKEN";
const String refreshTokenKey = "REFRESH_TOKEN";
const String organizationIdKey = 'ORGANIZATION_ID';
const String fcmToken = "FCM_TOKEN";
const String userId = "USER_ID";
const String storeIdKey = "STORE_ID";
const String isFirstTime = "IS_FIRST_TIME";
const String fontFamily = 'Poppins';
const String selectedLanguage = 'en';
const String emptyString = '';
const String placeHolder = '-';
const String selectedTheme = 'isDarkMode';
bool get isAr =>
    navigatorKey.currentState?.context.read<MainAppBloc>().state.appLocale ==
    const Locale('ar');
String generalErrorMessage = Localized.current.uknown_error_occured;

class AppState {
  static bool get isLoggedIn =>
      SharedPreferencesManager.getString(tokenKey)?.isNotEmpty ?? false;
}

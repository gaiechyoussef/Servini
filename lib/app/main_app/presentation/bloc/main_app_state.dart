import 'package:flutter/material.dart';

abstract class MainAppState {
  final Locale? appLocale;
  final bool isDarkMode;
  final bool isConnected;

  const MainAppState({
    this.appLocale,
    this.isDarkMode = false,
    this.isConnected = true,
  });
}

class MainAppInitial extends MainAppState {
  const MainAppInitial()
      : super(appLocale: null, isDarkMode: false, isConnected: true);
}

class MainAppLocaleUpdated extends MainAppState {
  const MainAppLocaleUpdated(
    Locale? locale, {
    required bool isDarkMode,
    bool isConnected = true,
  }) : super(
            appLocale: locale,
            isDarkMode: isDarkMode,
            isConnected: isConnected);
}

class MainAppLanguageUpdateSuccess extends MainAppState {
  const MainAppLanguageUpdateSuccess(
    Locale? locale, {
    required bool isDarkMode,
    bool isConnected = true,
  }) : super(
            appLocale: locale,
            isDarkMode: isDarkMode,
            isConnected: isConnected);
}

class MainAppLanguageUpdateFailure extends MainAppState {
  const MainAppLanguageUpdateFailure(
    Locale? locale, {
    required bool isDarkMode,
    bool isConnected = true,
  }) : super(
            appLocale: locale,
            isDarkMode: isDarkMode,
            isConnected: isConnected);
}

class MainAppThemeUpdated extends MainAppState {
  const MainAppThemeUpdated(
    Locale? locale, {
    required bool isDarkMode,
    bool isConnected = true,
  }) : super(
            appLocale: locale,
            isDarkMode: isDarkMode,
            isConnected: isConnected);
}

class MainAppConnectivityChanged extends MainAppState {
  const MainAppConnectivityChanged(
    Locale? locale, {
    required bool isDarkMode,
    required bool isConnected,
  }) : super(
            appLocale: locale,
            isDarkMode: isDarkMode,
            isConnected: isConnected);
}

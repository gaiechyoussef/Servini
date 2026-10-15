import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_event.dart';
import 'package:srp/app/main_app/presentation/bloc/main_app_state.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';

class MainAppBloc extends Bloc<MainAppEvent, MainAppState> {
  final InternetConnectionChecker _connectionChecker;
  StreamSubscription<InternetConnectionStatus>? _connectivitySubscription;

  MainAppBloc({InternetConnectionChecker? connectionChecker})
      : _connectionChecker = connectionChecker ?? InternetConnectionChecker(),
        super(const MainAppInitial()) {
    on<UpdateLanguageEvent>(_onUpdateLanguage);
    on<UpdateLocaleOnlyEvent>(_onUpdateLocaleOnly);
    on<GetLocaleFromSharedPrefEvent>(_onGetLocaleFromSharedPref);
    on<InitAppLocalEvent>(_onInitAppLocal);
    on<ToggleThemeEvent>(_onToggleTheme);
    on<ConnectivityChangedEvent>(_onConnectivityChanged);
    on<StartConnectivityCheckEvent>(_onStartConnectivityCheck);
  }

  Future<void> _onUpdateLanguage(
    UpdateLanguageEvent event,
    Emitter<MainAppState> emit,
  ) async {
    final newLocale = Locale(event.languageKey, '');
    Intl.systemLocale = event.languageKey;
    Intl.defaultLocale = event.languageKey;

    try {
      await _addLocaleToSharedPref(event.languageKey);
      emit(MainAppLanguageUpdateSuccess(
        newLocale,
        isDarkMode: state.isDarkMode,
        isConnected: state.isConnected,
      ));
    } on Exception catch (_) {
      emit(MainAppLanguageUpdateFailure(
        state.appLocale,
        isDarkMode: state.isDarkMode,
        isConnected: state.isConnected,
      ));
    }
  }

  void _onUpdateLocaleOnly(
    UpdateLocaleOnlyEvent event,
    Emitter<MainAppState> emit,
  ) {
    final newLocale = Locale(event.languageCode, '');
    Intl.systemLocale = newLocale.languageCode;
    emit(MainAppLocaleUpdated(
      newLocale,
      isDarkMode: state.isDarkMode,
      isConnected: state.isConnected,
    ));
  }

  void _onGetLocaleFromSharedPref(
    GetLocaleFromSharedPrefEvent event,
    Emitter<MainAppState> emit,
  ) {
    final String? locale = SharedPreferencesManager.getString(selectedLanguage);
    final newLocale = Locale(locale ?? 'en', '');
    emit(MainAppLocaleUpdated(
      newLocale,
      isDarkMode: state.isDarkMode,
      isConnected: state.isConnected,
    ));
  }

  Future<void> _onInitAppLocal(
    InitAppLocalEvent event,
    Emitter<MainAppState> emit,
  ) async {
    final String language =
        SharedPreferencesManager.getString(selectedLanguage) ?? 'en';
    final bool isDarkMode =
        SharedPreferencesManager.getBool(selectedTheme) ?? false;
    final newLocale = Locale(language, '');
    Intl.systemLocale = language;
    Intl.defaultLocale = language;

    try {
      await _addLocaleToSharedPref(language);
      emit(MainAppLanguageUpdateSuccess(
        newLocale,
        isDarkMode: isDarkMode,
        isConnected: state.isConnected,
      ));
    } on Exception catch (_) {
      emit(MainAppLanguageUpdateFailure(
        newLocale,
        isDarkMode: isDarkMode,
        isConnected: state.isConnected,
      ));
    }
  }

  Future<void> _onToggleTheme(
    ToggleThemeEvent event,
    Emitter<MainAppState> emit,
  ) async {
    final newThemeMode = !state.isDarkMode;
    SharedPreferencesManager.addBoolean(selectedTheme, newThemeMode);

    emit(MainAppThemeUpdated(
      state.appLocale,
      isDarkMode: newThemeMode,
      isConnected: state.isConnected,
    ));
  }

  void _onConnectivityChanged(
    ConnectivityChangedEvent event,
    Emitter<MainAppState> emit,
  ) {
    emit(MainAppConnectivityChanged(
      state.appLocale,
      isDarkMode: state.isDarkMode,
      isConnected: event.isConnected,
    ));
  }

  void _onStartConnectivityCheck(
    StartConnectivityCheckEvent event,
    Emitter<MainAppState> emit,
  ) {
    // Check initial connectivity
    _connectionChecker.hasConnection.then((isConnected) {
      add(ConnectivityChangedEvent(isConnected));
    });

    // Listen to connectivity changes
    _connectivitySubscription?.cancel();
    _connectivitySubscription = _connectionChecker.onStatusChange.listen(
      (InternetConnectionStatus status) {
        final isConnected = status == InternetConnectionStatus.connected;
        add(ConnectivityChangedEvent(isConnected));
      },
    );
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }

  Future<void> _addLocaleToSharedPref(String? languageCode) async {
    SharedPreferencesManager.addString(selectedLanguage, languageCode ?? 'en');
  }
}

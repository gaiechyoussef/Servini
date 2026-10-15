import 'package:flutter/material.dart';

abstract class MainAppEvent {}

class UpdateLanguageEvent extends MainAppEvent {
  final BuildContext context;
  final String languageKey;

  UpdateLanguageEvent(this.context, this.languageKey);
}

class UpdateLocaleOnlyEvent extends MainAppEvent {
  final String languageCode;

  UpdateLocaleOnlyEvent(this.languageCode);
}

class GetLocaleFromSharedPrefEvent extends MainAppEvent {}

class InitAppLocalEvent extends MainAppEvent {
  final BuildContext context;

  InitAppLocalEvent(this.context);
}

class ToggleThemeEvent extends MainAppEvent {}

class ConnectivityChangedEvent extends MainAppEvent {
  final bool isConnected;

  ConnectivityChangedEvent(this.isConnected);
}

class StartConnectivityCheckEvent extends MainAppEvent {}

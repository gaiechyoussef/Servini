part of 'menu_app_bloc.dart';

abstract class MenuAppEvent extends Equatable {
  const MenuAppEvent();

  @override
  List<Object> get props => [];
}

class ToggleMobileMenu extends MenuAppEvent {
  const ToggleMobileMenu();
}

class CloseMobileMenu extends MenuAppEvent {
  const CloseMobileMenu();
}

class SelectMenuItem extends MenuAppEvent {
  final String selectedItem;

  const SelectMenuItem(this.selectedItem);

  @override
  List<Object> get props => [selectedItem];
}

class InitializeMenu extends MenuAppEvent {
  const InitializeMenu();
}

class ToggleSideMenu extends MenuAppEvent {
  const ToggleSideMenu();
}

// New events for POS mode
class EnterPOSMode extends MenuAppEvent {
  const EnterPOSMode();
}

class ExitPOSMode extends MenuAppEvent {
  const ExitPOSMode();
}

// New event for POS splash screen
class ShowPOSSplash extends MenuAppEvent {
  const ShowPOSSplash();
}

class HidePOSSplash extends MenuAppEvent {
  const HidePOSSplash();
}

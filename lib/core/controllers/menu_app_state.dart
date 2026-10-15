part of 'menu_app_bloc.dart';

abstract class MenuAppState extends Equatable {
  const MenuAppState();

  @override
  List<Object> get props => [];
}

class MenuAppInitial extends MenuAppState {
  const MenuAppInitial();
}

class MenuAppLoaded extends MenuAppState {
  final String selectedItem;
  final bool isMobileMenuOpen;
  final bool isSideMenuCollapsed;
  final bool isPOSMode;
  final bool isPOSSplashVisible;
  final List<MenuItemData> menuItems;
  
  const MenuAppLoaded({
    required this.selectedItem,
    this.isMobileMenuOpen = false,
    this.isSideMenuCollapsed = false,
    this.isPOSMode = false,
    this.isPOSSplashVisible = false,
    required this.menuItems,
  });
  
  MenuAppLoaded copyWith({
    String? selectedItem,
    bool? isMobileMenuOpen,
    bool? isSideMenuCollapsed,
    bool? isPOSMode,
    bool? isPOSSplashVisible,
    List<MenuItemData>? menuItems,
  }) {
    return MenuAppLoaded(
      selectedItem: selectedItem ?? this.selectedItem,
      isMobileMenuOpen: isMobileMenuOpen ?? this.isMobileMenuOpen,
      isSideMenuCollapsed: isSideMenuCollapsed ?? this.isSideMenuCollapsed,
      isPOSMode: isPOSMode ?? this.isPOSMode,
      isPOSSplashVisible: isPOSSplashVisible ?? this.isPOSSplashVisible,
      menuItems: menuItems ?? this.menuItems,
    );
  }
  
  @override
  List<Object> get props => [selectedItem, isMobileMenuOpen, isSideMenuCollapsed, isPOSMode, isPOSSplashVisible, menuItems];
}

class MenuItemData {
  final String name;
  final String iconPath;
  final String route;
  
  const MenuItemData({
    required this.name,
    required this.iconPath,
    required this.route,
  });
}

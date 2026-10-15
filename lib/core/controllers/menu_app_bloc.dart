import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/core/routes/routes.dart';

part 'menu_app_event.dart';
part 'menu_app_state.dart';

class MenuAppBloc extends Bloc<MenuAppEvent, MenuAppState> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  MenuAppBloc() : super(const MenuAppInitial()) {
    on<InitializeMenu>(_onInitializeMenu);
    on<ToggleMobileMenu>(_onToggleMobileMenu);
    on<CloseMobileMenu>(_onCloseMobileMenu);
    on<SelectMenuItem>(_onSelectMenuItem);
    on<ToggleSideMenu>(_onToggleSideMenu);
    on<EnterPOSMode>(_onEnterPOSMode);
    on<ExitPOSMode>(_onExitPOSMode);
    on<ShowPOSSplash>(_onShowPOSSplash);
    on<HidePOSSplash>(_onHidePOSSplash);
  }

  GlobalKey<ScaffoldState> get scaffoldKey => _scaffoldKey;

  void _onInitializeMenu(InitializeMenu event, Emitter<MenuAppState> emit) {
    final menuItems = [
      const MenuItemData(
        name: 'Dashboard',
        iconPath: AppImages.dashboardIconPath,
        route: '/dashboard',
      ),
      const MenuItemData(
        name: 'POS',
        iconPath: AppImages.posIconPath,
        route: AppRouter.posScreenPath,
      ),
      const MenuItemData(
        name: 'KDS',
        iconPath: AppImages.kdsIconPath,
        route: '/kds',
      ),
      const MenuItemData(
        name: 'Orders',
        iconPath: AppImages.ordersIconPath,
        route: '/orders',
      ),
      const MenuItemData(
        name: 'Transactions',
        iconPath: AppImages.transactionsIconPath,
        route: '/transactions',
      ),
      const MenuItemData(
        name: 'Stock',
        iconPath: AppImages.stockIconPath,
        route: '/stock',
      ),
      const MenuItemData(
        name: 'Catalogues',
        iconPath: AppImages.cataloguesIconPath,
        route: '/catalogues',
      ),
      const MenuItemData(
        name: 'Online Menu',
        iconPath: AppImages.onlineMenuIconPath,
        route: '/online-menu',
      ),
      const MenuItemData(
        name: 'Reservations',
        iconPath: AppImages.reservationIconPath,
        route: '/reservations',
      ),
      // const MenuItemData(
      //   name: 'Reservation Sport',
      //   iconPath: AppImages.reservationIconPath,
      //   route: '/sport',
      // ),
      // const MenuItemData(
      //   name: 'Reservation Beauty',
      //   iconPath: AppImages.reservationIconPath,
      //   route: '/beauty',
      // ),
      const MenuItemData(
        name: 'CRM',
        iconPath: AppImages.crmIconPath,
        route: '/crm',
      ),
      const MenuItemData(
        name: 'SRM',
        iconPath: AppImages.srmIconPath,
        route: '/srm',
      ),
      const MenuItemData(
        name: 'Shift',
        iconPath: AppImages.appIconImagePath,
        route: '/shift',
      ),
      const MenuItemData(
        name: 'Reports',
        iconPath: AppImages.reportsIconPath,
        route: '/reports',
      ),
      const MenuItemData(
        name: 'HR',
        iconPath: AppImages.hrIconPath,
        route: AppRouter.mobileHrMainScreenPath,
      ),
      const MenuItemData(
        name: 'Accounting',
        iconPath: AppImages.appIconImagePath,
        route: '/accounting',
      ),
      const MenuItemData(
        name: 'Notifications',
        iconPath: AppImages.notificationsIconPath,
        route: '/notifications',
      ),
      const MenuItemData(
        name: 'Settings',
        iconPath: AppImages.settingsIconPath,
        route: '/settings',
      ),
      const MenuItemData(
        name: 'Support',
        iconPath: AppImages.appIconImagePath,
        route: '/support',
      ),
    ];

    emit(MenuAppLoaded(
      selectedItem: 'Dashboard',
      isMobileMenuOpen: false,
      isSideMenuCollapsed: false,
      isPOSMode: false,
      isPOSSplashVisible: false,
      menuItems: menuItems,
    ));
  }

  void _onToggleMobileMenu(ToggleMobileMenu event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;
      if (!_scaffoldKey.currentState!.isDrawerOpen) {
        _scaffoldKey.currentState!.openDrawer();
        emit(currentState.copyWith(isMobileMenuOpen: true));
      } else {
        _scaffoldKey.currentState!.closeDrawer();
        emit(currentState.copyWith(isMobileMenuOpen: false));
      }
    }
  }

  void _onCloseMobileMenu(CloseMobileMenu event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;
      if (_scaffoldKey.currentState!.isDrawerOpen) {
        _scaffoldKey.currentState!.closeDrawer();
        emit(currentState.copyWith(isMobileMenuOpen: false));
      }
    }
  }

  void _onSelectMenuItem(SelectMenuItem event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;

      if (event.selectedItem == 'POS') {
        emit(currentState.copyWith(
          selectedItem: event.selectedItem,
          isMobileMenuOpen: false,
          isPOSMode: true,
          isPOSSplashVisible: false,
          isSideMenuCollapsed: true,
        ));
      } else {
        emit(currentState.copyWith(
          selectedItem: event.selectedItem,
          isMobileMenuOpen: false,
          isPOSMode: false,
          isPOSSplashVisible: false,
        ));
      }
    }
  }

  void _onToggleSideMenu(ToggleSideMenu event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;
      emit(currentState.copyWith(
        isSideMenuCollapsed: !currentState.isSideMenuCollapsed,
      ));
    }
  }

  void _onEnterPOSMode(EnterPOSMode event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;
      emit(currentState.copyWith(
        isPOSMode: true,
        isSideMenuCollapsed: true,
      ));
    }
  }

  void _onExitPOSMode(ExitPOSMode event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;
      emit(currentState.copyWith(
        isPOSMode: false,
        isSideMenuCollapsed: false,
        isPOSSplashVisible: false,
      ));
    }
  }

  void _onShowPOSSplash(ShowPOSSplash event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;
      emit(currentState.copyWith(
        isPOSSplashVisible: true,
        isPOSMode: true,
        isSideMenuCollapsed: true,
      ));
    }
  }

  void _onHidePOSSplash(HidePOSSplash event, Emitter<MenuAppState> emit) {
    if (state is MenuAppLoaded) {
      final currentState = state as MenuAppLoaded;
      emit(currentState.copyWith(
        isPOSSplashVisible: false,
        isPOSMode: true, // Keep POS mode but hide splash
      ));
    }
  }
}

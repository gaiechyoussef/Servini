import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/config/utils/responsive.dart';
import 'package:srp/core/controllers/menu_app_bloc.dart';
import 'package:srp/app/main_app/presentation/widgets/app_bar_widget.dart';
import 'package:srp/app/main_app/presentation/widgets/mobile_drawer_widget.dart';
import 'package:srp/app/main_app/presentation/widgets/side_menu.dart';

class MainLayout extends StatefulWidget {
  Widget? child;

  MainLayout({
    Key? key,
    this.child,
  }) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MenuAppBloc()..add(const InitializeMenu()),
      child: BlocBuilder<MenuAppBloc, MenuAppState>(
        builder: (context, state) {
          if (state is MenuAppLoaded) {
            final isMobile = Responsive.isMobile(context);

            Widget? currentChild = widget.child;

            if (isMobile && state.selectedItem.isNotEmpty) {
              currentChild =
                  menuScreenByMenuItemName(menuItemName: state.selectedItem);
            }

            return Responsive(
              mobile: Scaffold(
                key: context.read<MenuAppBloc>().scaffoldKey,
                appBar: const AppBarWidget(isMobile: true),
                drawer: const MobileDrawer(),
                body: currentChild,
              ),
              tablet: Scaffold(
                backgroundColor: AppColors.whiteColor,
                appBar: const AppBarWidget(isMobile: false),
                body: Row(
                  children: [
                    SideMenu(
                      onSelectedItemIndex: (int tappedItemIndex) {
                        setState(() {
                          widget.child = menuScreenBySelecteedIndex(
                              index: tappedItemIndex);
                        });
                      },
                    ),
                    Expanded(
                      child: widget.child ?? Container(),
                    ),
                  ],
                ),
              ),
              desktop: Scaffold(
                appBar: const AppBarWidget(isMobile: false),
                body: Row(
                  children: [
                    SideMenu(
                      onSelectedItemIndex: (int tappedItemIndex) {
                        setState(() {
                          widget.child = menuScreenBySelecteedIndex(
                              index: tappedItemIndex);
                        });
                      },
                    ),
                    Expanded(
                      child: widget.child ?? Container(),
                    ),
                  ],
                ),
              ),
            );
          }

          return Container();
        },
      ),
    );
  }
}

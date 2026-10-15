import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/data/model/pos_catalogue.dart';
import 'package:srp/app/features/pos/data/sample_catalogue_menu.dart';
import 'package:srp/app/features/pos/presentation/blocs/assist/assist_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/order/order_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart';
import 'package:srp/app/features/pos/presentation/blocs/table/table_bloc.dart';
import 'package:srp/app/features/pos/presentation/widgets/containers/pos_left_navigation_container.dart';
import 'package:srp/app/features/pos/presentation/widgets/containers/pos_main_content_container.dart';
import 'package:srp/app/features/pos/presentation/widgets/containers/pos_payment_container.dart';
import 'package:srp/app/features/pos/presentation/view/mobile/pos_mobile_main_view.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/utils/responsive.dart';

class PointOfSaleView extends StatefulWidget {
  final VoidCallback? onNavigateToBalance;

  const PointOfSaleView({super.key, this.onNavigateToBalance});

  @override
  State<PointOfSaleView> createState() => _PointOfSaleViewState();
}

class _PointOfSaleViewState extends State<PointOfSaleView> {
  late PageController _pageController;

  POSCatalogue? _catalogue;
  String? _selectedCategory;
  List<MenuItem> _currentMenuItems = [];
  String? _selectedMenuItem;

  late final PaymentBloc _paymentBloc;
  late final TableBloc _tableBloc;
  late final OrderBloc _orderBloc;
  late final AssistBloc _assistBloc;
  late final POSManagerBloc _posManagerBloc;

  @override
  void initState() {
    super.initState();
    _paymentBloc = PaymentBloc();
    _tableBloc = TableBloc();
    _orderBloc = OrderBloc();
    _assistBloc = AssistBloc();
    _posManagerBloc = POSManagerBloc(
      paymentBloc: _paymentBloc,
      tableBloc: _tableBloc,
      orderBloc: _orderBloc,
      assistBloc: _assistBloc,
    );

    _pageController = PageController(initialPage: 0);
    _loadMenuData();
    _posManagerBloc.add(const InitializePOS());
  }

  @override
  void dispose() {
    _pageController.dispose();
    _paymentBloc.close();
    _tableBloc.close();
    _orderBloc.close();
    _assistBloc.close();
    _posManagerBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Responsive(
      mobile: PosMobileMainView(
        onNavigateToBalance: widget.onNavigateToBalance,
      ),
      tablet: _buildTabletView(),
      desktop: _buildTabletView(),
    );
  }

  Widget _buildTabletView() {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _paymentBloc),
        BlocProvider.value(value: _tableBloc),
        BlocProvider.value(value: _orderBloc),
        BlocProvider.value(value: _assistBloc),
        BlocProvider.value(value: _posManagerBloc),
      ],
      child: BlocListener<POSManagerBloc, POSManagerState>(
        listener: (context, state) {
          if (state is POSManagerActive) {
            _pageController.animateToPage(
              state.currentPage,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.black0E0E0E,
          body: BlocBuilder<POSManagerBloc, POSManagerState>(
            builder: (context, managerState) {
              if (managerState is! POSManagerActive) {
                return const Center(child: CircularProgressIndicator());
              }

              return Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        POSLeftNavigationContainer(
                          onNavigateToBalance: widget.onNavigateToBalance,
                        ),
                        Expanded(
                          child: PageView(
                            controller: _pageController,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              POSMainContentContainer(
                                catalogue: _catalogue,
                                selectedCategory: _selectedCategory,
                                currentMenuItems: _currentMenuItems,
                                selectedMenuItem: _selectedMenuItem,
                                onNavigateToBalance: widget.onNavigateToBalance,
                                onMenuItemSelected: (itemId) {},
                              ),
                              const POSPaymentContainer(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _loadMenuData() {
    try {
      _catalogue = bnrCat;
      if (_catalogue != null && _catalogue!.categories.isNotEmpty) {
        _selectedCategory = _catalogue!.categories.keys.first;
        _loadMenuItemsForCategory(_selectedCategory!);
      }
      _orderBloc.add(LoadCatalogueMenu());
    } catch (e) {
      print('Error loading menu data: $e');
    }
  }

  void _loadMenuItemsForCategory(String categoryId) {
    final orderState = _orderBloc.state;
    if (orderState is OrderActive && orderState.catalogue != null) {
      _orderBloc.add(SelectCategory(categoryId));
    } else {
      if (_catalogue == null) return;
      final category = _catalogue!.categories[categoryId];
      if (category == null) return;
      final items = category.getItems(_catalogue!.items);
      setState(() {
        _selectedCategory = categoryId;
        _currentMenuItems = items;
      });
    }
  }
}

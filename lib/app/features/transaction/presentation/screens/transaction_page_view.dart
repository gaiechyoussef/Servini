import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_bloc.dart';
import 'package:srp/app/features/transaction/presentation/bloc/transaction_list/transaction_list_event.dart';
import 'package:srp/app/features/transaction/presentation/screens/mobile/mobile_transaction_list_screen.dart';
import 'package:srp/app/features/transaction/presentation/screens/transaction_details_screen.dart';
import 'package:srp/app/features/transaction/presentation/screens/transaction_list_screen.dart';
import 'package:srp/config/utils/responsive.dart';

class TransactionPageView extends StatefulWidget {
  const TransactionPageView({super.key});

  @override
  State<TransactionPageView> createState() => _TransactionPageViewState();
}

class _TransactionPageViewState extends State<TransactionPageView> {
  final PageController _pageController = PageController();
  String? _selectedTransactionId;

  void _navigateToDetails(String transactionId) {
    setState(() {
      _selectedTransactionId = transactionId;
    });
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateBackToList() {
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          TransactionListBloc()..add(const LoadTransactionsEvent()),
      child: Responsive(
        mobile: MobileTransactionListScreen(),
        tablet: PageView.builder(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 2,
          itemBuilder: (context, index) {
            if (index == 0) {
              return TransactionListScreen(
                onTransactionSelected: _navigateToDetails,
              );
            } else {
              if (_selectedTransactionId != null) {
                return TransactionDetailsScreen(
                  key: ValueKey(_selectedTransactionId),
                  transactionId: _selectedTransactionId!,
                  onBack: _navigateBackToList,
                );
              } else {
                return const SizedBox.shrink();
              }
            }
          },
        ),
        desktop: PageView.builder(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 2,
          itemBuilder: (context, index) {
            if (index == 0) {
              return TransactionListScreen(
                onTransactionSelected: _navigateToDetails,
              );
            } else {
              if (_selectedTransactionId != null) {
                return TransactionDetailsScreen(
                  key: ValueKey(_selectedTransactionId),
                  transactionId: _selectedTransactionId!,
                  onBack: _navigateBackToList,
                );
              } else {
                return const SizedBox.shrink();
              }
            }
          },
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/pos/domain/entities/order.dart' as domain;
import 'package:srp/app/features/pos/domain/entities/order_item.dart';
import 'package:srp/app/features/pos/domain/entities/payment_session.dart';
import 'package:srp/app/features/pos/domain/entities/pos_item.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_event.dart';
import 'package:srp/app/features/pos/presentation/blocs/payment/payment_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_bloc.dart';
import 'package:srp/app/features/pos/presentation/blocs/pos_manager/pos_manager_state.dart'
    show POSManagerActive;
import 'package:srp/app/features/pos/presentation/helpers/ticket_calculations_helper.dart';
import 'package:srp/app/features/pos/presentation/services/esc_pos_ticket_printer.dart';
import 'package:srp/app/features/pos/presentation/widgets/mobile/selected_table/ticket_network_printer_sheet.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/payment_methods_content.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/discount_types_content.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/refund_content.dart';
import 'package:srp/app/features/pos/presentation/widgets/tablet/payment/quick_order_content.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/discount_amount_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/discount_on_item_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/discount_percentage_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/order_type_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/tips_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/debiteur_modal.dart';
import 'package:srp/app/features/pos/presentation/widgets/modals/offre_modal.dart';
import 'package:srp/config/colors/app_colors.dart';

enum RightPanelMode { paymentMethods, discountTypes, refund, quickOrder }

class PaymentContent extends StatefulWidget {
  final bool isRefundMode;
  final bool isQuickOrderMode;
  final Function(String)? onOrderTypeSelected;
  final String? tableNumber;
  final Map<String, OrderItem> orderItems;

  const PaymentContent({
    super.key,
    this.isRefundMode = false,
    this.isQuickOrderMode = false,
    this.onOrderTypeSelected,
    this.tableNumber,
    required this.orderItems,
  });

  @override
  State<PaymentContent> createState() => _PaymentContentState();
}

class _PaymentContentState extends State<PaymentContent> {
  bool _showDiscountTypes = false;

  RightPanelMode get _currentRightPanelMode {
    // If showing discount types, return that mode
    if (_showDiscountTypes) {
      return RightPanelMode.discountTypes;
    }
    // Otherwise, determine mode based on widget properties
    if (widget.isRefundMode) {
      return RightPanelMode.refund;
    }
    if (widget.isQuickOrderMode) {
      return RightPanelMode.quickOrder;
    }
    return RightPanelMode.paymentMethods;
  }

  @override
  Widget build(BuildContext context) {
    // Determine the correct mode based on widget properties
    final currentMode = _currentRightPanelMode;

    return BlocBuilder<PaymentBloc, PaymentState>(
      builder: (context, state) {
        print('DEBUG: PaymentContent state: $state');
        print('DEBUG: isQuickOrderMode: ${widget.isQuickOrderMode}');
        print('DEBUG: isRefundMode: ${widget.isRefundMode}');
        print('DEBUG: Current right panel mode: $currentMode');

        PaymentSession? session;

        if (state is PaymentSessionActive) {
          session = state.session;
          print('DEBUG: PaymentContent - Active session: ${session.id}');
        } else if (state is PaymentProcessing) {
          session = state.session;
          print('DEBUG: PaymentContent - Processing session: ${session.id}');
        } else if (state is PaymentInitial) {
          // Initialize payment session even if orderItems is empty (for regular orders)
          // The session will be updated when items are added
          WidgetsBinding.instance.addPostFrameCallback((_) {
            // Only initialize if not already initialized by the bloc
            final currentState = context.read<PaymentBloc>().state;
            if (currentState is PaymentInitial) {
              context.read<PaymentBloc>().add(InitializePaymentSession(
                    tableNumber: widget.tableNumber,
                    orderItems: widget.orderItems,
                    isRefundMode: widget.isRefundMode,
                  ));
            }
          });

          // Create temp session for display (even if empty)
          session = PaymentSession(
            id: 'temp_session_${DateTime.now().millisecondsSinceEpoch}',
            tableNumber: widget.tableNumber,
            orderItems: widget.orderItems,
            createdAt: DateTime.now(),
            paymentType: PaymentType.cash,
            paymentMethod: PaymentMethod.all,
            splitMode: SplitMode.none,
            selectedPersons: {},
            discountAmount: 0.0,
            tipAmount: 0.0,
            taxAmount: 0.0,
            status: PaymentStatus.pending,
            customerId: null,
            offerId: null,
            itemDiscounts: {},
            discountType: null,
          );
          print(
              'DEBUG: PaymentContent - Created temp session for $currentMode with ${widget.orderItems.length} items');
        }

        if (session == null) {
          print('DEBUG: PaymentContent - No session available');
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.blue0066FF,
            ),
          );
        }

        print(
            'DEBUG: PaymentContent - Rendering UI with session: ${session.id}');
        return Scaffold(
          backgroundColor: AppColors.black212121,
          body: Column(
            children: [
              if (currentMode == RightPanelMode.paymentMethods) ...[
                PaymentMethodsContent(
                  selectedPaymentType:
                      _getPaymentTypeString(session.paymentType),
                  selectedPaymentMethod:
                      _getPaymentMethodString(session.paymentMethod),
                  selectedSplitOption: _getSplitOptionString(session.splitMode),
                  splitMode: session.splitMode,
                  selectedPersons: session.selectedPersons,
                  tipAmount: session.tipAmount,
                  totalAmount: session.total,
                  onPaymentTypeChanged: (type) {
                    final paymentType = _getPaymentTypeFromString(type);
                    context
                        .read<PaymentBloc>()
                        .add(SelectPaymentType(paymentType));
                  },
                  onPaymentMethodChanged: (method) {
                    final paymentMethod = _getPaymentMethodFromString(method);
                    context
                        .read<PaymentBloc>()
                        .add(SelectPaymentMethod(paymentMethod));
                  },
                  onSplitOptionChanged: (option) {
                    final splitMode = option == "Per person"
                        ? SplitMode.perPerson
                        : SplitMode.perArticle;
                    context.read<PaymentBloc>().add(SelectSplitMode(splitMode));
                  },
                  onSplitModeChanged: (mode) {
                    context.read<PaymentBloc>().add(SelectSplitMode(mode));
                  },
                  onPersonSelectionChanged: (persons) {
                    context
                        .read<PaymentBloc>()
                        .add(UpdatePersonSelection(persons));
                  },
                  onDiscountTypes: () {
                    setState(() {
                      _showDiscountTypes = true;
                    });
                  },
                  onOffreModal: () => _showOffreModal(context),
                  onDebiteurModal: () => _showDebiteurModal(context),
                  onTipsModal: () => _showTipsDialog(context),
                  onPaymentComplete: () {
                    context.read<PaymentBloc>().add(ProcessPayment());
                  },
                ),
              ] else if (currentMode == RightPanelMode.discountTypes) ...[
                DiscountTypesContent(
                  onDiscountTypeSelected: (type) {
                    _showDiscountModal(context, type);
                  },
                  onBack: () {
                    setState(() {
                      _showDiscountTypes = false;
                    });
                  },
                  onApplyDiscount: () {
                    setState(() {
                      _showDiscountTypes = false;
                    });
                  },
                ),
              ] else if (currentMode == RightPanelMode.refund) ...[
                RefundContent(
                  refundItems: session.orderItems.values.toList(),
                  refundReason: '',
                  onPaymentTypeChanged: (type) {
                    print(
                        'DEBUG: PaymentContent - Refund payment type changed: $type');
                    final paymentType = _getPaymentTypeFromString(type);
                    print(
                        'DEBUG: PaymentContent - Converted to PaymentType: $paymentType');
                    context
                        .read<PaymentBloc>()
                        .add(SelectPaymentType(paymentType));
                  },
                  onCompleteRefund: () {
                    // Print refund ticket before processing payment
                    final paymentState = context.read<PaymentBloc>().state;
                    PaymentSession? currentSession;

                    if (paymentState is PaymentSessionActive) {
                      currentSession = paymentState.session;
                    } else if (paymentState is PaymentProcessing) {
                      currentSession = paymentState.session;
                    }

                    if (currentSession != null) {
                      // Get refund reason from manager state
                      final managerState = context.read<POSManagerBloc>().state;
                      String refundReason = '';
                      if (managerState is POSManagerActive) {
                        refundReason = managerState.refundReason;
                      }

                      _printRefundTicket(context, currentSession, refundReason);
                    }

                    // Process payment after printing
                    context.read<PaymentBloc>().add(ProcessPayment());
                  },
                ),
              ] else if (currentMode == RightPanelMode.quickOrder) ...[
                QuickOrderContent(
                  onPaymentTypeChanged: (type) {
                    print(
                        'DEBUG: PaymentContent - Quick order payment type changed: $type');
                    final paymentType = _getPaymentTypeFromString(type);
                    print(
                        'DEBUG: PaymentContent - Converted to PaymentType: $paymentType');
                    context
                        .read<PaymentBloc>()
                        .add(SelectPaymentType(paymentType));
                  },
                  onOrderTypeModal: () => _showOrderTypeModal(context),
                  onTipsModal: () => _showTipsDialog(context),
                  onDiscountTypes: () {
                    setState(() {
                      _showDiscountTypes = true;
                    });
                  },
                  onPaymentComplete: () {
                    // This is called after order type is selected and payment should be processed
                    context.read<PaymentBloc>().add(ProcessPayment());
                  },
                  onOffreModal: () => _showOffreModal(context),
                  onDebiteurModal: () => _showDebiteurModal(context),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  String _getPaymentTypeString(PaymentType type) {
    switch (type) {
      case PaymentType.cash:
        return 'Cash';
      case PaymentType.tpe:
        return 'TPE';
      case PaymentType.offre:
        return 'Offre';
      case PaymentType.debiteur:
        return 'Débiteur';
      case PaymentType.bonAchat:
        return "Bon d'achat";
      case PaymentType.pointsFidelite:
        return "Points fidélité";
    }
  }

  PaymentType _getPaymentTypeFromString(String type) {
    switch (type) {
      case 'Cash':
        return PaymentType.cash;
      case 'TPE':
        return PaymentType.tpe;
      case 'Offre':
        return PaymentType.offre;
      case 'Débiteur':
        return PaymentType.debiteur;
      case "Bon d'achat":
        return PaymentType.bonAchat;
      case "Points fidélité":
        return PaymentType.pointsFidelite;
      default:
        return PaymentType.cash;
    }
  }

  String _getPaymentMethodString(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.all:
        return 'All';
      case PaymentMethod.split:
        return 'Split';
    }
  }

  PaymentMethod _getPaymentMethodFromString(String method) {
    switch (method) {
      case 'All':
        return PaymentMethod.all;
      case 'Split':
        return PaymentMethod.split;
      default:
        return PaymentMethod.all;
    }
  }

  String? _getSplitOptionString(SplitMode mode) {
    switch (mode) {
      case SplitMode.none:
        return null;
      case SplitMode.perPerson:
        return 'Per person';
      case SplitMode.perArticle:
        return 'Per article';
    }
  }

  void _showDebiteurModal(BuildContext context) {
    final paymentBloc = context.read<PaymentBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: paymentBloc,
        child: DebiteurModal(
          onDebiteurSelected: (debiteurId) {
            paymentBloc.add(SelectCustomer(debiteurId));
          },
        ),
      ),
    );
  }

  void _showOffreModal(BuildContext context) {
    final paymentBloc = context.read<PaymentBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: paymentBloc,
        child: OffreModal(
          onOffreSelected: (offreId) {
            paymentBloc.add(SelectOffer(offreId));
          },
        ),
      ),
    );
  }

  void _showTipsDialog(BuildContext context) {
    final paymentBloc = context.read<PaymentBloc>();
    final currentState = paymentBloc.state;
    PaymentSession? currentSession;

    if (currentState is PaymentSessionActive) {
      currentSession = currentState.session;
    } else if (currentState is PaymentProcessing) {
      currentSession = currentState.session;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: paymentBloc,
        child: TipsModal(
          currentTipAmount: currentSession?.tipAmount ?? 0.0,
          onTipAdded: (amount) {
            paymentBloc.add(AddTip(amount));
          },
        ),
      ),
    );
  }

  void _showDiscountAmountModal(BuildContext context, PaymentSession session) {
    final paymentBloc = context.read<PaymentBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: paymentBloc,
        child: DiscountAmountModal(
          currentAmount: session.discountAmount,
          onAmountSelected: (amount) {
            paymentBloc.add(AddDiscount(
              discountType: DiscountType.amount,
              discountAmount: amount,
            ));
          },
        ),
      ),
    );
  }

  void _showDiscountPercentageModal(
      BuildContext context, PaymentSession session) {
    final paymentBloc = context.read<PaymentBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: paymentBloc,
        child: DiscountPercentageModal(
          currentPercentage: session.discountAmount,
          onPercentageSelected: (percentage) {
            paymentBloc.add(AddDiscount(
              discountType: DiscountType.percentage,
              discountAmount: percentage,
            ));
          },
        ),
      ),
    );
  }

  void _showDiscountOnItemModal(BuildContext context, PaymentSession session) {
    final paymentBloc = context.read<PaymentBloc>();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => BlocProvider.value(
        value: paymentBloc,
        child: DiscountOnItemModal(
          orderItems: session.orderItems,
          currentDiscounts: session.itemDiscounts,
          onDiscountsUpdated: (discounts) {
            paymentBloc.add(AddDiscount(
              discountType: DiscountType.onItem,
              discountAmount: 0.0,
              itemDiscounts: discounts,
            ));
          },
        ),
      ),
    );
  }

  void _showOrderTypeModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (modalContext) => OrderTypeModal(
        onOrderTypeSelected: (orderType) {
          Navigator.pop(modalContext);
          // Store order type in payment session
          context.read<PaymentBloc>().add(SetOrderType(orderType));
          // Call the callback for any additional handling
          widget.onOrderTypeSelected?.call(orderType);
          // Process payment and print ticket directly after order type is selected
          if (widget.isQuickOrderMode) {
            // Get current payment session
            final paymentState = context.read<PaymentBloc>().state;
            PaymentSession? session;

            if (paymentState is PaymentSessionActive) {
              session = paymentState.session;
            } else if (paymentState is PaymentProcessing) {
              session = paymentState.session;
            }

            if (session != null) {
              // Create updated session with order type
              final updatedSession = session.copyWith(orderType: orderType);

              // Print ticket directly
              _printQuickOrderTicket(context, updatedSession, orderType);

              // Process payment after printing
              context.read<PaymentBloc>().add(ProcessPayment());
            }
          }
        },
      ),
    );
  }

  void _printQuickOrderTicket(
      BuildContext context, PaymentSession session, String orderType) {
    // Generate ticket number based on order type
    final now = DateTime.now();
    final receiptId = TicketCalculationsHelper.buildQuickOrderTicketNumber(
      orderType,
      now,
    );

    // Convert order items to orders for printing
    final orders = session.orderItems.values.map((item) {
      // Convert OrderItem to POSItem
      final posItem = POSItem(
        id: item.id,
        name: item.name,
        price: item.price,
        quantity: item.quantity,
        extras: item.extras,
        notes: item.notes,
      );
      return domain.Order(
        id: item.id,
        tableNumber: 'QUICK-ORDER',
        items: [posItem],
        status: domain.OrderStatus.paid,
        subtotal: item.totalPrice,
        tax: session.taxAmount,
        discount: session.totalDiscount,
        total: session.total,
        createdAt: now,
      );
    }).toList();

    // Calculate totals
    final subtotal = session.subtotal;
    final taxTotal = session.taxAmount;
    final discountTotal = session.totalDiscount;
    final totalDue = session.total;
    final totalItems = TicketCalculationsHelper.calculateTotalItems(orders);

    // Get payment method string
    String paymentMethod = 'Espèces';
    switch (session.paymentType) {
      case PaymentType.cash:
        paymentMethod = 'Espèces';
        break;
      case PaymentType.tpe:
        paymentMethod = 'TPE';
        break;
      case PaymentType.offre:
        paymentMethod = 'Offre';
        break;
      case PaymentType.debiteur:
        paymentMethod = 'Débiteur';
        break;
      case PaymentType.bonAchat:
        paymentMethod = "Bon d'achat";
        break;
      case PaymentType.pointsFidelite:
        paymentMethod = 'Points fidélité';
        break;
    }

    // Show print dialog
    TicketNetworkPrinterSheet.show(
      context: context,
      tableNumber: 'QUICK-ORDER',
      orders: orders,
      subtotal: subtotal,
      taxTotal: taxTotal,
      discountTotal: discountTotal,
      totalDue: totalDue,
      totalItems: totalItems,
      receiptId: receiptId,
      timestamp: now,
      paymentMethod: paymentMethod,
    );
  }

  void _printRefundTicket(
      BuildContext context, PaymentSession session, String refundReason) {
    if (session.tableNumber == null) return;

    // Generate refund ticket number
    final now = DateTime.now();
    final receiptId = TicketCalculationsHelper.buildRefundTicketNumber(
      session.tableNumber!,
      now,
    );

    // Convert refund items to orders for printing
    final refundOrders = session.orderItems.values.map((item) {
      final posItem = POSItem(
        id: item.id,
        name: item.name,
        price: item.price,
        quantity: item.quantity,
        extras: item.extras,
        notes: item.notes,
      );
      return domain.Order(
        id: item.id,
        tableNumber: session.tableNumber!,
        items: [posItem],
        status: domain.OrderStatus.cancelled,
        subtotal: item.totalPrice,
        tax: session.taxAmount,
        discount: session.totalDiscount,
        total: session.total,
        createdAt: now,
      );
    }).toList();

    // Calculate totals
    final subtotal = session.subtotal;
    final taxTotal = session.taxAmount;
    final discountTotal = session.totalDiscount;
    final totalRefunded = session.total;
    final totalItems =
        TicketCalculationsHelper.calculateTotalItems(refundOrders);

    // Get refund method string
    String refundMethod = 'Espèces';
    switch (session.paymentType) {
      case PaymentType.cash:
        refundMethod = 'Espèces';
        break;
      case PaymentType.bonAchat:
        refundMethod = "Bon d'achat";
        break;
      case PaymentType.pointsFidelite:
        refundMethod = 'Points fidélité';
        break;
      default:
        refundMethod = 'Espèces';
    }

    // Generate original ticket reference (simplified - in real app, get from original order)
    final tableNum =
        session.tableNumber!.replaceAll(RegExp(r'^T?0*'), '').padLeft(2, '0');
    final originalTicketRef =
        'T-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-POS1-DI-T$tableNum-001';

    // Create refund ticket payload
    final refundPayload = EscPosRefundTicketPayload(
      receiptId: receiptId,
      timestamp: now,
      operatorName: 'Bacem',
      cashierName: 'Maha A.',
      cashRegister: 'N°2',
      tableNumber: session.tableNumber!,
      refundMethod: refundMethod,
      originalTicketReference: originalTicketRef,
      refundOrders: refundOrders,
      subtotal: subtotal,
      taxTotal: taxTotal,
      discountTotal: discountTotal,
      totalRefunded: totalRefunded,
      totalItems: totalItems,
    );

    // Show print dialog for refund ticket
    _showRefundPrintDialog(context, refundPayload);
  }

  void _showRefundPrintDialog(
      BuildContext context, EscPosRefundTicketPayload payload) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => _RefundNetworkPrinterSheet(
        rootContext: context,
        service: EscPosTicketPrinter.instance,
        payload: payload,
      ),
    );
  }

  void _showDiscountModal(BuildContext context, DiscountType type) {
    final currentState = context.read<PaymentBloc>().state;
    PaymentSession? currentSession;

    if (currentState is PaymentSessionActive) {
      currentSession = currentState.session;
    } else if (currentState is PaymentProcessing) {
      currentSession = currentState.session;
    }

    if (currentSession == null) return;

    switch (type) {
      case DiscountType.amount:
        _showDiscountAmountModal(context, currentSession);
        break;
      case DiscountType.percentage:
        _showDiscountPercentageModal(context, currentSession);
        break;
      case DiscountType.onItem:
        _showDiscountOnItemModal(context, currentSession);
        break;
    }
  }
}

class _RefundNetworkPrinterSheet extends StatefulWidget {
  const _RefundNetworkPrinterSheet({
    required this.rootContext,
    required this.service,
    required this.payload,
  });

  final BuildContext rootContext;
  final EscPosTicketPrinter service;
  final EscPosRefundTicketPayload payload;

  @override
  State<_RefundNetworkPrinterSheet> createState() =>
      _RefundNetworkPrinterSheetState();
}

class _RefundNetworkPrinterSheetState
    extends State<_RefundNetworkPrinterSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _ipController;
  late final TextEditingController _portController;
  bool _isPrinting = false;

  @override
  void initState() {
    super.initState();
    _ipController = TextEditingController(text: widget.service.lastIp);
    _portController =
        TextEditingController(text: widget.service.lastPort.toString());
  }

  @override
  void dispose() {
    _ipController.dispose();
    _portController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: Container(
          height: 400.h,
          decoration: BoxDecoration(
            color: AppColors.black0E0E0E,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Print Refund Ticket',
                        style: textTheme.titleLarge?.copyWith(
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close,
                            color: AppColors.whiteColor),
                      ),
                    ],
                  ),
                ),
                Divider(color: AppColors.whiteColor.withOpacity(0.1)),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Refund Ticket ${widget.payload.receiptId} • Table ${widget.payload.tableNumber}',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.whiteColor.withOpacity(0.7),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        TextFormField(
                          controller: _ipController,
                          decoration: InputDecoration(
                            labelText: 'Printer IP Address',
                            labelStyle: textTheme.bodyMedium?.copyWith(
                              color: AppColors.whiteColor.withOpacity(0.7),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColors.whiteColor.withOpacity(0.3),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: AppColors.blue0066FF),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: AppColors.redB42B30),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: AppColors.redB42B30),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          style: textTheme.bodyMedium
                              ?.copyWith(color: AppColors.whiteColor),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter an IP address';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),
                        TextFormField(
                          controller: _portController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Printer Port',
                            labelStyle: textTheme.bodyMedium?.copyWith(
                              color: AppColors.whiteColor.withOpacity(0.7),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColors.whiteColor.withOpacity(0.3),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: AppColors.blue0066FF),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: AppColors.redB42B30),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: AppColors.redB42B30),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          style: textTheme.bodyMedium
                              ?.copyWith(color: AppColors.whiteColor),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a port number';
                            }
                            if (int.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: ElevatedButton(
                    onPressed: _isPrinting ? null : _printRefundTicket,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue0066FF,
                      minimumSize: Size(double.infinity, 50.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: _isPrinting
                        ? const CircularProgressIndicator(
                            color: AppColors.whiteColor,
                          )
                        : Text(
                            'Print',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _printRefundTicket() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isPrinting = true;
    });

    final ip = _ipController.text;
    final port = int.parse(_portController.text);

    final result = await widget.service.printRefundTicket(
      host: ip,
      port: port,
      payload: widget.payload,
    );

    if (!mounted) return;

    setState(() {
      _isPrinting = false;
    });

    if (result.isSuccess) {
      ScaffoldMessenger.of(widget.rootContext).showSnackBar(
        SnackBar(
          content: Text(result.message),
          backgroundColor: AppColors.green4CAF50,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.message),
          backgroundColor: AppColors.redB42B30,
        ),
      );
    }
  }
}

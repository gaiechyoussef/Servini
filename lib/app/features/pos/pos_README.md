# POS Feature – Architecture, Workflow, and State Management

## What this module does

A responsive POS system for waiters to:

- Select and manage tables
- Create and confirm orders (normal + quick order)
- Process payments and refunds
- Handle assist requests
- Transfer tables/customers
- Manage balances and registers

Built with BLoC state management and a container/helper layering that cleanly separates UI, business logic, and state. The feature supports both **mobile** and **tablet** layouts with responsive design patterns.

---

## Directory structure

```
lib/app/features/pos/
├── data/
│   ├── model/
│   │   └── pos_catalogue.dart          # Menu/catalogue model
│   ├── sample_catalogue_menu.dart      # Sample menu data (bnrCat)
│   └── services/                       # Data services
├── domain/
│   ├── entities/                       # Core POS entities
│   │   ├── table.dart                  # PosTable, TableStatus
│   │   ├── order.dart                  # Order + OrderStatus
│   │   ├── order_item.dart             # OrderItem
│   │   ├── payment_session.dart        # PaymentSession + totals
│   │   ├── balance_session.dart        # BalanceSession
│   │   ├── cash_register.dart          # CashRegister
│   │   ├── transaction.dart            # Transaction
│   │   └── assist_request.dart         # AssistRequest
│   └── usecases/                       # Business logic use cases
├── pos_README.md                       # This file
└── presentation/
    ├── blocs/                          # BLoC state management
    │   ├── pos_manager/                # Orchestrates flow, page, mode
    │   ├── table/                      # Tables, select, transfer, assist
    │   ├── order/                      # Catalogue, selection, items
    │   ├── payment/                    # Payment session + processing
    │   ├── balance/                    # Balance + transactions
    │   └── assist/                     # Assist requests
    ├── helpers/                        # Stateless business actions
    │   ├── pos_actions_helper.dart     # Modal flows, table operations
    │   └── pos_table_status_helper.dart # Table status utilities
    ├── view/                           # Main view screens
    │   ├── pos_manager_view.dart       # Entry point, handles auth & navigation
    │   ├── pos_main_view.dart          # Main POS view (responsive)
    │   ├── balance_view.dart           # Balance management screen
    │   ├── pos_splash_view.dart        # PIN entry splash (tablet only)
    │   ├── mobile/                     # Mobile-specific views
    │   │   ├── pos_mobile_main_view.dart
    │   │   ├── pos_mobile_table_overview.dart
    │   │   └── pos_mobile_selected_table_screen.dart
    │   └── tablet/                     # Tablet-specific views (future)
    ├── services/                       # Presentation services
    │   └── esc_pos_ticket_printer.dart # Receipt printing
    └── widgets/                        # Reusable UI components
        ├── containers/                 # Container pattern (BLoC-aware)
        │   ├── pos_left_navigation_container.dart
        │   ├── pos_main_content_container.dart
        │   └── pos_payment_container.dart
        ├── common/                     # Shared POS widgets
        │   ├── employee_profile_card.dart
        │   ├── order_item_card.dart
        │   ├── order_status_expansion_tile.dart
        │   ├── pos_content_grid.dart
        │   ├── pos_item_card.dart
        │   ├── pos_left_navigation.dart
        │   ├── pos_order_status_panel.dart
        │   ├── pos_panel_content.dart
        │   ├── pos_pin_entry_drawer.dart
        │   ├── pos_qr_code_widget.dart
        │   ├── pos_quick_actions.dart
        │   ├── pos_tables_grid.dart
        │   └── table_status_panel.dart
        ├── mobile/                     # Mobile-specific widgets
        │   ├── order_status/
        │   │   ├── order_selection_toolbar.dart
        │   │   └── order_status_header.dart
        │   ├── selected_table/
        │   │   ├── assist_page.dart
        │   │   ├── bottom_nav_bar.dart
        │   │   ├── discount_page.dart
        │   │   ├── floating_assist_button.dart
        │   │   ├── mobile_catalogue_sheet.dart
        │   │   ├── table_orders_page.dart
        │   │   ├── ticket_page.dart
        │   │   └── tips_page.dart
        │   ├── order_status_expansion_tile_mobile.dart
        │   ├── pos_mobile_filter_bottom_sheet.dart
        │   └── ... (other mobile widgets)
        ├── modals/                     # Bottom sheets & dialogs
        │   ├── debiteur_modal.dart
        │   ├── discount_amount_modal.dart
        │   ├── discount_on_item_modal.dart
        │   ├── discount_percentage_modal.dart
        │   ├── item_choices_modal.dart
        │   ├── offre_modal.dart
        │   ├── order_type_modal.dart
        │   ├── refund_modal.dart
        │   ├── return_modal.dart
        │   ├── tips_modal.dart
        │   ├── transfer_modal.dart
        │   ├── transfert_mobile_modal.dart
        │   ├── transfert_modal.dart
        │   └── withdraw_modal.dart
        └── tablet/                     # Tablet-specific widgets
            ├── balance/
            │   ├── balance_action_buttons.dart
            │   ├── balance_header.dart
            │   ├── balance_main_display.dart
            │   ├── balance_stats_cards.dart
            │   ├── balance_transaction_table.dart
            │   ├── bank_transfer_modal.dart
            │   └── charge_modal.dart
            ├── order/
            │   ├── pos_category_selector.dart
            │   ├── pos_menu_item_card.dart
            │   └── pos_menu_items_grid.dart
            └── payment/
                ├── discount_type_card.dart
                ├── discount_types_content.dart
                ├── payment_content.dart
                ├── payment_methods_content.dart
                ├── payment_option.dart
                ├── pos_payment_view.dart
                ├── pos_reciept_preview.dart
                ├── quick_order_content.dart
                ├── quick_order_payment_option.dart
                ├── refund_content.dart
                └── refund_method_option.dart
```

---

## High-level architecture

### Core Components

- **POSManagerBloc**: The "conductor" that controls the global POS mode/page and delegates to feature BLoCs.
- **Feature BLoCs**: Table, Order, Payment, Balance, Assist – each focused on a single domain.
- **Container widgets**: Minimal UI controllers that read BLoC state and forward callbacks to BLoC/helper.
- **POSActionsHelper**: Stateless operations that need context (open modals, compute table orders, etc.).

### Separation of Concerns

- **UI rendering**: `widgets/` + `containers/`
- **View screens**: `view/` (mobile/tablet specific in subdirectories)
- **Flow logic and modal wiring**: `helpers/`
- **Business/state**: `blocs/` + `domain/entities/`

---

## Responsive Design Pattern

The POS feature follows the ERP's standard responsive pattern:

### Entry Point: `POSManagerView`

- Handles authentication (PIN entry on tablet, auto-auth on mobile)
- Manages navigation between POS and Balance screens
- Uses `Responsive` widget to switch between mobile/tablet layouts

### Main View: `PointOfSaleView` (pos_main_view.dart)

- Uses `Responsive` widget to render:
  - **Mobile**: `PosMobileMainView` (from `view/mobile/`)
  - **Tablet/Desktop**: Tablet layout (built-in)

### Mobile Layout Flow

1. **PosMobileMainView**: Main entry point for mobile
   - Manages BLoC initialization
   - Handles PageView navigation between table overview and selected table

2. **PosMobileTableOverview**: Table selection screen
   - Displays tables grid with filters
   - Handles table selection and quick actions

3. **PosMobileSelectedTableScreen**: Detailed table view
   - Bottom navigation with multiple pages (orders, ticket, tips, discount, assist)
   - Full table management interface

### Tablet Layout Flow

1. **Tablet Main View**: Split-screen layout
   - Left: Navigation sidebar (`POSLeftNavigationContainer`)
   - Center: Content area (tables grid or order catalogue)
   - Right: Order status panel (`POSOrderStatusPanel`)

2. **Payment View**: Full-screen payment processing
   - Left: Receipt preview
   - Right: Payment options and methods

---

## UI/UX workflow

### Tablet Layout

The POS UI has two main pages inside a PageView:

- **Page 0**: Main overview (tables grid or order catalogue + right order panel)
- **Page 1**: Payment screen (receipt preview + payment content)

Navigation between pages is driven by `POSManagerBloc.currentPage`:

- mode 'select'/'order' → page 0
- mode 'payment'/'refund' → page 1

Left navigation always visible (mode buttons, badges).

### Mobile Layout

- **Screen 1**: Table overview with filters and quick actions
- **Screen 2**: Selected table detail with bottom navigation
  - Orders page
  - Ticket page
  - Tips page
  - Discount page
  - Assist page

---

## Orchestration – how transitions work

### Mode Changes

- `POSManagerBloc.ChangeMode(mode)`
  - Updates `mode` and derives `currentPage`:
    - 'order' → 0
    - 'payment' or 'refund' → 1
    - else → 0

### Payment Flow

- `POSManagerBloc.InitializePaymentFlow(...)`
  - Builds and dispatches a `PaymentBloc.InitializePaymentSession`
- On `PaymentBloc.PaymentCompleted`
  - `POSManagerBloc.CompletePayment` resets payment + order and sets `mode: 'select', currentPage: 0`

### Order Completion

- On `CompleteOrder`
  - Order created and cleared; `mode` returns to 'select'

The main view (`pos_main_view.dart`) listens to `POSManagerActive.currentPage` to drive the PageView.

---

## Containers (BLoC-aware UI)

### POSLeftNavigationContainer

- **Reads**: TableBloc, OrderBloc, POSManagerBloc
- **Shows**: Mode buttons, assist badge, enables payment button based on table orders
- **Emits**: `ChangeMode(...)` on user actions

### POSMainContentContainer

- **Reads**: POSManagerBloc (mode), TableBloc (selection), OrderBloc (catalogue/items)
- **Renders**:
  - `POSContentGrid` (left): tables OR order catalogue depending on mode
  - `POSOrderStatusPanel` (right): current order items, confirm/cancel actions
- **Emits**:
  - Order events: `SelectCategory`, `SelectMenuItem`, `Add/Remove/UpdateItem`, `Confirm`
  - POSManager events: `SelectTableForOrder`, `InitializePaymentFlow`, `ChangeMode`
- **Uses helpers for**: assist, transfer, return (refund), refresh, quick order

### POSPaymentContainer

- **Reads**: POSManagerBloc, PaymentBloc, TableBloc, OrderBloc
- **Listens**: `PaymentCompleted/Failed/Cancelled` → dispatch next orchestration step
- **Renders**: `POSPaymentView` (receipt + payment/refund/quick order content)

---

## POSActionsHelper – core interactions

Stateless, context-dependent actions. Always provide BLoCs to bottom sheets via `BlocProvider.value`/`MultiBlocProvider`.

### Table operations

- `getTableOrders(context, tableNumber)`: builds UI-ready OrderItem list (with isPaid inferred from Order.status)
- `handleAssistRequest(context, tableNumber)`
- `handleTransfer(context)`: opens TransfertModal; dispatch `TableBloc.Transfer...`
- `handleReturn(context)`: opens RefundModal; paid items → payment refund flow, else success popup
- `handleRefresh(context)`

### Order operations

- `handleQuickOrder(context)`:
  - `ChangeMode('order')`, `SelectTable('QUICK-ORDER')`
  - `InitializeOrderSession('QUICK-ORDER')`, `LoadCatalogueMenu()`
- `selectMenuItem(context, itemId, catalogueFallback, itemsFallback)`
  - If item has choices, open `ItemChoicesModal`; else `AddItemToOrder(...)`
- `showChoicesBottomSheet(context, item, catalogue)`

### Context rules

- Get required blocs before opening bottom sheets
- Pass them down with `Provider.value`
- Use the modal's context (modalContext) to `Navigator.pop` and to ensure provider scope works

---

## Feature BLoCs – responsibilities and states

### TableBloc

- Init tables (statuses: empty, occupied, reserved, ready, served, paid, needsAttention)
- Select/Deselect table
- Transfer table/customers
- Request/Clear assist
- Update orders for a table
- **State**: `TableActive { tables, selectedTable }`

### OrderBloc

- `InitializeOrderSession(tableNumber or 'QUICK-ORDER')`
- `LoadCatalogueMenu` from sample data
- `SelectCategory`, `SelectMenuItem`
- `Add/Remove/Update` items
- `Confirm/Cancel/Clear` order
- **State**: `OrderActive { tableNumber, items, catalogue, selectedCategory, currentMenuItems, selectedMenuItem }`

### PaymentBloc

- `InitializePaymentSession(tableNumber?, orderItems, isRefundMode?, refundItems?, refundReason?)`
- `SelectPaymentType/Method`, `SelectSplitMode`, `UpdatePersonSelection`
- `AddTip`, `AddDiscount`, `SelectCustomer` (débiteur), `SelectOffer` (offre)
- `ProcessPayment / Cancel / Reset`
- **States**: `PaymentSessionActive` → `PaymentProcessing` → `PaymentCompleted/Failed`

### BalanceBloc

- `BalanceSessionActive`: registers, transactions, filters, date range
- `ProcessCharge/BankTransfer/Withdraw` with animated buttons
- Emits `BalanceTransactionCompleted/Failed`

### AssistBloc

- `InitializeAssistRequests`, `CreateAssistRequest`, `CompleteAssistRequest`
- **State**: `AssistActive { requests, hasPendingRequests }`

### POSManagerBloc (Coordinator)

- `InitializePOS`: bootstraps all blocs
- `ChangeMode`: sets mode + page
- `SelectTableForOrder`: selects/deselects and preps order flow
- `InitializePaymentFlow`: kicks off payment
- `CompletePayment`: reset + return to main
- `CompleteOrder / CancelOrderFlow`

---

## UI/UX flows (happy paths)

### Normal order (with table)

1. Select table → Order
2. Choose category → item → (choices modal) → added to right panel
3. Confirm order → success toast → return to select mode

### Quick order (no table)

1. Quick Order button → catalogue loaded
2. Select items → Confirm quick order → `InitializePaymentFlow('QUICK-ORDER')` → go to payment

### Payment

1. Payment button on table with orders → session initialized
2. Choose payment type/method/split/tips/discounts
3. Pay → button shows spinner → `PaymentCompleted` → `CompletePayment` → PageView returns to main

### Refund

1. Return on selected table → RefundModal
2. Select items + reason
3. If any paid → go to payment in refund mode; else show success popup

### Transfer

1. Transfer on selected table with orders → TransfertModal
2. Transfer table or selected customers → update tables

### Assist

1. Assist request → badge appears → list displays in right panel
2. Done → request completed → badge clears when none pending

---

## Key implementation notes

### Payment completion navigation

- `POSPaymentContainer` listens for `PaymentCompleted` and dispatches `CompletePayment`
- `POSManagerBloc.CompletePayment` sets `mode = 'select'` AND `currentPage = 0` to navigate back

### Quick order catalogue

- Always dispatch `LoadCatalogueMenu()` right after `InitializeOrderSession('QUICK-ORDER')` to avoid race conditions

### Provider scope for modals

- Wrap bottom sheets with `BlocProvider.value`/`MultiBlocProvider`
- Use modalContext for `Navigator.pop` and bloc writes

### Responsive pattern

- Use `Responsive` widget from `config/utils/responsive.dart`
- Mobile views in `view/mobile/`, tablet widgets in `widgets/tablet/`
- Keep view logic separate from widget components

---

## Data and totals

### PaymentSession.total

- subtotal (sum of OrderItem.totalPrice)
- - tipAmount + taxAmount
- - totalDiscount
- DiscountType: amount, percentage, onItem

### OrderItem.totalPrice

- price × quantity + cost of extras (sample: 1 per extra)

---

## Tech stack

**Data flow:**
```
User Action → Widget (Container) → Event → Bloc → State → Widget rebuild
```

**State Management:** BLoC pattern with flutter_bloc

**Responsive Design:** Custom `Responsive` widget based on screen size

---

## Developer guidelines

### Adding a new feature

1. **Domain layer**: Add entities in `domain/entities/`
2. **BLoC layer**: Create new BLoC in `presentation/blocs/` with event/state files
3. **View layer**: 
   - Add view in `view/` (or `view/mobile/`/`view/tablet/` if platform-specific)
   - Use `Responsive` widget for cross-platform views
4. **Widget layer**: Add reusable widgets in `widgets/common/` or platform-specific folders
5. **Container layer**: Create container if BLoC-aware UI composition needed

### Naming conventions

- **Views**: `*_view.dart` (e.g., `pos_main_view.dart`)
- **Widgets**: Descriptive names (e.g., `pos_item_card.dart`)
- **Containers**: `*_container.dart` (e.g., `pos_payment_container.dart`)
- **BLoCs**: `*_bloc.dart`, `*_event.dart`, `*_state.dart`

### Mobile vs Tablet

- **Mobile**: Full-screen views with bottom navigation or page transitions
- **Tablet**: Split-screen layouts with sidebars and panels
- **Common**: Use `Responsive` widget to switch between layouts
- **Widgets**: Platform-specific widgets in `widgets/mobile/` or `widgets/tablet/`

### BLoC patterns

- Keep feature additions inside the corresponding BLoC
- Use containers for BLoC-aware composition; keep "dumb" widgets in `common/`
- Add new bottom sheets via helper; always provide the blocs into the modal builder
- Page navigation must always mirror `POSManagerActive.currentPage`

### Import organization

- Group imports: Flutter → packages → local (features → core → config)
- Use relative imports only within the same feature
- Prefer absolute imports for cross-feature references

---

## Maintenance tips

- Keep feature additions inside the corresponding BLoC
- Use containers for BLoC-aware composition; keep "dumb" widgets in `common/`
- Add new bottom sheets via helper; always provide the blocs into the modal builder
- Page navigation must always mirror `POSManagerActive.currentPage`
- Follow the responsive pattern: views in `view/`, widgets in `widgets/`
- Mobile views go in `view/mobile/`, tablet widgets in `widgets/tablet/`

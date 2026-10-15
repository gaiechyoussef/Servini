import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:srp/app/features/settings/view/widgets/tablet/payment_methods/widgets/widgets.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_state.dart';
import 'package:srp/app/features/settings/view/bloc/general_config/general_config_event.dart';
import 'package:srp/config/enums/loader_type_enum.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/principal_functions.dart';
import 'package:srp/core/widgets/base_widget.dart';
import 'package:srp/core/widgets/data_table_widget.dart';
import 'package:srp/generated/l10n.dart';
import 'package:srp/injection_container.dart';

class PaymentMethodsSection extends StatefulWidget {
  const PaymentMethodsSection({super.key});

  @override
  State<PaymentMethodsSection> createState() => _PaymentMethodsSectionState();
}

class _PaymentMethodsSectionState extends State<PaymentMethodsSection> {
  GeneralConfigBloc? _blocReference;

  @override
  Widget build(BuildContext context) {
    return BaseWidget<GeneralConfigBloc, GeneralConfigState>(
      bloc: sl<GeneralConfigBloc>(),
      showLoader: false,
      loaderType: LoaderType.circular,
      loaderColor: AppColors.black0A0A0A,
      overlayColor: Colors.black.withValues(alpha: .3),
      listener: _handleStateChanges,
      listenWhen: _shouldListen,
      buildWhen: (previous, current) =>
          previous.paymentMethods != current.paymentMethods ||
          previous.isAddingPaymentMethod != current.isAddingPaymentMethod ||
          previous.isEditingPaymentMethod != current.isEditingPaymentMethod ||
          previous.editingPaymentMethodIndex !=
              current.editingPaymentMethodIndex ||
          previous.newPaymentMethodIsActive !=
              current.newPaymentMethodIsActive ||
          previous.editPaymentMethodIsActive !=
              current.editPaymentMethodIsActive,
      child: _buildPaymentMethodsContent(),
    );
  }

  void _handleStateChanges(BuildContext context, GeneralConfigState state) {
    if (state.errorMessage != null) {
      showErrorSnackBar(context, state.errorMessage);
    }
  }

  bool _shouldListen(GeneralConfigState previous, GeneralConfigState current) {
    return previous.errorMessage != current.errorMessage ||
        (previous.errorMessage != null && current.errorMessage == null);
  }

  Widget _buildPaymentMethodsContent() {
    return BlocBuilder<GeneralConfigBloc, GeneralConfigState>(
      builder: (context, state) {
        _blocReference = context.read<GeneralConfigBloc>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  Localized.of(context).payment_methods,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                ),
                const Spacer(),
                SizedBox(
                  width: 250.w,
                  child: ElevatedButton(
                    onPressed: () => context
                        .read<GeneralConfigBloc>()
                        .add(SaveGeneralConfig()),
                    child: Text(Localized.of(context).save),
                  ),
                ),
              ],
            ),
            20.h.verticalSpace,
            _buildPaymentMethodsTable(state),
          ],
        );
      },
    );
  }

  Widget _buildPaymentMethodsTable(GeneralConfigState state) {
    return DataTableWidget(
      tableActions: _getTableHeaders(),
      columnWidths: _getColumnWidths(),
      items: _buildTableRows(state),
      footer: _buildTableFooter(state),
    );
  }

  List<String> _getTableHeaders() {
    return [
      Localized.of(context).mode_name,
      Localized.of(context).visual_icon,
      Localized.of(context).active,
      Localized.of(context).action,
    ];
  }

  Map<int, TableColumnWidth> _getColumnWidths() {
    return const {
      0: FlexColumnWidth(2),
      1: FlexColumnWidth(1),
      2: FlexColumnWidth(1),
      3: FlexColumnWidth(1),
    };
  }

  List<TableRow> _buildTableRows(GeneralConfigState state) {
    final rows = <TableRow>[
      ...state.paymentMethods.asMap().entries.map(
            (entry) => _buildPaymentMethodRow(
              paymentMethod: entry.value,
              index: entry.key,
              state: state,
            ),
          ),
    ];

    if (state.isAddingPaymentMethod) {
      rows.add(_buildAddPaymentMethodRow(state));
    }

    return rows;
  }

  TableRow _buildPaymentMethodRow({
    required dynamic paymentMethod,
    required int index,
    required GeneralConfigState state,
  }) {
    final isEditing = state.isEditingPaymentMethod &&
        state.editingPaymentMethodIndex == index;

    return TableRow(
      children: [
        PaymentMethodNameCellWidget(
          paymentMethod: paymentMethod,
          isEditing: isEditing,
          controller: _blocReference?.editPaymentMethodNameController,
        ),
        PaymentMethodIconCellWidget(
          icon: paymentMethod.icon,
        ),
        PaymentMethodActiveCell(
          isActive: isEditing
              ? state.editPaymentMethodIsActive
              : paymentMethod.isActive,
          isEditing: isEditing,
          onChanged: (value) => _handleActiveCellChange(
            value: value,
            index: index,
            isEditing: isEditing,
          ),
        ),
        PaymentMethodActionCellWidget(
          isEditing: isEditing,
          onEdit: () => _startEditing(paymentMethod, index),
          onSave: () => _saveEdit(paymentMethod, index, state),
          onCancel: _cancelEditing,
        ),
      ],
    );
  }

  void _handleActiveCellChange({
    required bool value,
    required int index,
    required bool isEditing,
  }) {
    if (isEditing) {
      _blocReference?.add(ToggleEditPaymentMethodActive(isActive: value));
    } else {
      _blocReference?.add(
        TogglePaymentMethod(index: index, isActive: value),
      );
    }
  }

  void _startEditing(dynamic paymentMethod, int index) {
    _blocReference?.add(
      StartEditingPaymentMethod(
        index: index,
        paymentMethod: paymentMethod,
      ),
    );
  }

  void _saveEdit(dynamic paymentMethod, int index, GeneralConfigState state) {
    final name = _blocReference?.editPaymentMethodNameController.text.trim();

    if (name == null || name.isEmpty) {
      showErrorSnackBar(
        context,
        Localized.of(context).payment_method_name_cannot_be_empty,
      );
      return;
    }

    _blocReference?.add(
      UpdatePaymentMethod(
        id: paymentMethod.id!,
        index: index,
        name: name,
        icon: paymentMethod.icon,
        isActive: state.editPaymentMethodIsActive,
      ),
    );
  }

  void _cancelEditing() {
    _blocReference?.add(CancelEditingPaymentMethod());
  }

  TableRow _buildAddPaymentMethodRow(GeneralConfigState state) {
    return TableRow(
      children: [
        PaymentMethodNameCellWidget(
          isEditing: true,
          controller: _blocReference?.newPaymentMethodNameController,
          hintText: Localized.of(context).mode_name,
        ),
        const PaymentMethodIconCellWidget(
          icon: AppImages.defaultPaymentMethodIconPath,
          isFullPath: true,
        ),
        PaymentMethodActiveCell(
          isActive: state.newPaymentMethodIsActive,
          isEditing: true,
          onChanged: (value) => _blocReference?.add(
            ToggleNewPaymentMethodActive(isActive: value),
          ),
        ),
        PaymentMethodActionCellWidget(
          isEditing: true,
          onSave: _handleAddPaymentMethod,
          onCancel: _handleCancelAddPaymentMethod,
        ),
      ],
    );
  }

  void _handleAddPaymentMethod() {
    final name = _blocReference?.newPaymentMethodNameController.text.trim();

    if (name == null || name.isEmpty) {
      showErrorSnackBar(
        context,
        Localized.of(context).payment_method_name_cannot_be_empty,
      );
      return;
    }

    _blocReference?.add(
      SavePaymentMethodDirectly(
        name: name,
        icon: 'ic_default_payment_method.svg',
        isActive: _blocReference!.state.newPaymentMethodIsActive,
      ),
    );

    _blocReference?.add(CancelAddingPaymentMethod());
  }

  void _handleCancelAddPaymentMethod() {
    _blocReference?.add(CancelAddingPaymentMethod());
  }

  Widget? _buildTableFooter(GeneralConfigState state) {
    if (state.isAddingPaymentMethod) return const SizedBox.shrink();

    return AddPaymentMethodFooterWidget(
      onTap: () => _blocReference?.add(StartAddingPaymentMethod()),
    );
  }
}

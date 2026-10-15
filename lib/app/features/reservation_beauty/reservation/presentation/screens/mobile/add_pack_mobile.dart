import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AddPackMobileEst extends StatefulWidget {
  const AddPackMobileEst({super.key});

  @override
  State<AddPackMobileEst> createState() => _AddPackMobileEstState();
}

class _AddPackMobileEstState extends State<AddPackMobileEst> {
  @override
  Widget build(BuildContext context) {
    final addBookBloc = context.read<AddBookBloc>();
    final List<String> paymentMethods = [
      Localized.of(context).cash_payment,
      Localized.of(context).tpe,
      Localized.of(context).bank_transfer,
    ];

    Future<void> handleDateTap() async {
      await CustomDatePickerDialog.show(
        context: context,
        onDateSelected: (date) {
          setState(() {
            addBookBloc.dateController.text =
                DateFormat('dd/MM/yyyy').format(date);
          });
        },
        initialDate: addBookBloc.dateController.text.isNotEmpty
            ? DateFormat('dd/MM/yyyy').parse(addBookBloc.dateController.text)
            : DateTime.now(),
      );
    }

    Future<void> handleTimeTap() async {
      final picked = await showTimePickerWidget(context);
      if (picked != null && mounted) {
        setState(() {
          addBookBloc.timeController.text = addBookBloc.formatTimeOfDay(picked);
        });
      }
    }

    void handlePackChanged(String? newValue) {
      setState(() {
        addBookBloc.selectedPack = newValue;
      });
    }

    void handleTypeServiceChanged(String? newValue) {
      setState(() {
        addBookBloc.selectedTypeService =
            newValue ?? addBookBloc.selectedTypeService;
      });
    }

    void handleExtraChanged(String? newValue) {
      setState(() {
        addBookBloc.selectedExtra = newValue ?? addBookBloc.selectedExtra;
      });
    }

    void handlePaymentMethodChanged(String method) {
      setState(() {
        addBookBloc.selectedPaymentMethod = method;
      });
    }

    return BlocListener<AddBookBloc, AddBookState>(
      listenWhen: (previous, current) =>
          previous.shouldShowSuccessDialog != current.shouldShowSuccessDialog ||
          previous.shouldCloseAddFlow != current.shouldCloseAddFlow,
      listener: (context, state) {
        if (state.shouldShowSuccessDialog) {
          showSuccessDialog(context);
        } else if (state.shouldCloseAddFlow && Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.transparentColor,
          elevation: 0,
          leading: IconButton(
            icon: const ThemedSvg(AppImages.backIconPath),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            Localized.of(context).add_book_for_pack,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        body: Padding(
          padding: AppPaddings.allOffsetMediumPadding,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: AddPackFormMobileEst(
                    addBookBloc: addBookBloc,
                    paymentMethods: paymentMethods,
                    selectedPack: addBookBloc.selectedPack,
                    selectedTypeService: addBookBloc.selectedTypeService,
                    selectedExtra: addBookBloc.selectedExtra,
                    selectedPaymentMethod: addBookBloc.selectedPaymentMethod,
                    onPackChanged: handlePackChanged,
                    onTypeServiceChanged: handleTypeServiceChanged,
                    onExtraChanged: handleExtraChanged,
                    onPaymentMethodChanged: handlePaymentMethodChanged,
                    onDateTap: handleDateTap,
                    onTimeTap: handleTimeTap,
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: AppPaddings.allOffsetMediumPadding,
                        side: const BorderSide(color: AppColors.orangeFF4B26),
                      ),
                      onPressed: () {
                        context.read<AddBookBloc>().add(const CancelAddBook());
                      },
                      child: Text(
                        Localized.of(context).cancel,
                        style: const TextStyle(color: AppColors.orangeFF4B26),
                      ),
                    ),
                  ),
                  16.w.horizontalSpace,
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.orangeFF4B26,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        context.read<AddBookBloc>().add(const ConfirmAddBook());
                      },
                      child: Text(Localized.of(context).confirm),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

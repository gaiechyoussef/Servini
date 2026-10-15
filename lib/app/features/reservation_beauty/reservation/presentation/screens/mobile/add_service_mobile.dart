import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:srp/app/features/reservation_beauty/reservation/presentation/reservation_beauty_exports.dart';

import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AddServiceMobileEst extends StatefulWidget {
  const AddServiceMobileEst({
    super.key,
  });

  @override
  State<AddServiceMobileEst> createState() => _AddServiceMobileEstState();
}

class _AddServiceMobileEstState extends State<AddServiceMobileEst> {
  late final AddBookBloc addBookBloc;

  @override
  void initState() {
    super.initState();
    addBookBloc = context.read<AddBookBloc>();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> paymentMethods = [
      Localized.of(context).cash_payment,
      Localized.of(context).tpe,
      Localized.of(context).bank_transfer,
    ];

    void handleServiceNumberChanged(String? newValue) {
      final desiredCount = int.tryParse(
              newValue ?? addBookBloc.selectedBeautyServiceNumber ?? '1') ??
          1;
      setState(() {
        addBookBloc.selectedBeautyServiceNumber = newValue;
        addBookBloc.adjustBeautyServiceCount(desiredCount);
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
            Localized.of(context).add_book,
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
                  child: AddServiceFormMobileEst(
                    addBookBloc: addBookBloc,
                    paymentMethods: paymentMethods,
                    selectedPaymentMethod: addBookBloc.selectedPaymentMethod,
                    selectedBeautyServiceNumber:
                        addBookBloc.selectedBeautyServiceNumber,
                    onServiceNumberChanged: handleServiceNumberChanged,
                    onPaymentMethodChanged: handlePaymentMethodChanged,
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

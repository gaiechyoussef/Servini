import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/app/features/reservation_sport/reservation/reservation_sport_export.dart';
import 'package:srp/core/widgets/themed_svg_widget.dart';
import 'package:srp/generated/l10n.dart';

class AddSportBookTablet extends StatelessWidget {
  const AddSportBookTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddBookBloc, AddBookState>(
      listenWhen: (previous, current) =>
          previous.shouldShowSuccessDialog != current.shouldShowSuccessDialog ||
          previous.shouldCloseAddFlow != current.shouldCloseAddFlow,
      listener: (context, state) {
        if (state.shouldShowSuccessDialog) {
          _showSuccessDialog(context);
        } else if (state.shouldCloseAddFlow && Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      child: BlocBuilder<AddBookBloc, AddBookState>(
        builder: (context, state) {
          final addBookBloc = context.read<AddBookBloc>();
          final paymentOptions = <SportPaymentMethod, String>{
            SportPaymentMethod.cash: Localized.of(context).cash_payment,
            SportPaymentMethod.cheque: 'Chèque',
            SportPaymentMethod.tpe: Localized.of(context).tpe,
            SportPaymentMethod.transfer: Localized.of(context).bank_transfer,
          };
          final paymentEntries = paymentOptions.entries.toList();

          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.transparentColor,
              elevation: 0,
              leading: IconButton(
                icon: const ThemedSvg(AppImages.backIconPath),
                onPressed: () =>
                    context.read<AddBookBloc>().add(const CancelAddBook()),
              ),
              title: Text(
                Localized.of(context).add_book,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            body: Padding(
              padding: AppPaddings.allOffsetLargePadding,
              child: SingleChildScrollView(
                child: AddSportBookFormTablet(
                  addBookBloc: addBookBloc,
                  state: state,
                  paymentEntries: paymentEntries,
                ),
              ),
            ),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: AppPaddings.allOffsetLargePadding,
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => addBookBloc.add(const CancelAddBook()),
                        child: Text(Localized.of(context).cancel),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () =>
                            addBookBloc.add(const ConfirmAddBook()),
                        child: Text(Localized.of(context).confirm),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

void _showSuccessDialog(BuildContext context) {
  showSuccessDialog(context);
}

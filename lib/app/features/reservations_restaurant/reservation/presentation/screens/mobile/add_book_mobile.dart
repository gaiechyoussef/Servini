import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:srp/app/features/reservations_restaurant/reservation/reservation_restaurant_export.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/config/paddings/app_paddings.dart';
import 'package:srp/core/widgets/widgets.dart';
import 'package:srp/generated/l10n.dart';

class AddBookMobile extends StatefulWidget {
  const AddBookMobile({super.key});

  @override
  State<AddBookMobile> createState() => _AddBookMobileState();
}

class _AddBookMobileState extends State<AddBookMobile> {
  AddBookBloc get _addBookBloc => context.read<AddBookBloc>();

  final String countryCode = '216';

  final List<String> tableNumbers = ['T-01', 'T-02', 'T-03', 'T-04', 'T-05'];

  List<String> getLocalizedOccasions(BuildContext context) {
    return [
      Localized.of(context).birthday,
      Localized.of(context).family_dinner,
      Localized.of(context).romantic_dinner,
      Localized.of(context).team_building,
    ];
  }

  void initializeDefaultValues() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final localized = Localized.of(context);
      _addBookBloc.add(
        InitializeAddBookForm(
          consumerProfile: localized.without_alcohol,
          area: localized.main_room,
          occasionReservation: localized.birthday,
          tableNumber: tableNumbers.first,
        ),
      );
    });
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  void showDatePickerDialog({
    required BuildContext context,
    required Function(DateTime) onDateSelected,
    DateTime? initialDate,
  }) {
    showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.transparentColor,
          insetPadding: AppPaddings.allOffsetSmallPadding,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.3,
            height: MediaQuery.of(context).size.height * 0.7,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: BirthDateCalendar(
              onDateSelected: (DateTime selectedDate) {
                Navigator.of(context).pop(selectedDate);
              },
              firstDate: DateTime(DateTime.now().year - 1),
              lastDate: DateTime(DateTime.now().year + 1),
              initialDate: initialDate ?? DateTime.now(),
            ),
          ),
        );
      },
    ).then((picked) {
      if (picked != null) {
        onDateSelected(picked);
      }
    });
  }

  Future<void> _onDateFieldTap(BuildContext context) async {
    showDatePickerDialog(
      context: context,
      onDateSelected: (date) {
        final formattedDate = DateFormat('dd/MM/yyyy').format(date);
        _addBookBloc.dateController.text = formattedDate;
        _addBookBloc.add(DateChanged(formattedDate));
      },
    );
  }

  Future<void> _onTimeFieldTap(BuildContext context) async {
    final picked = await showTimePickerWidget(context);
    if (picked != null && mounted) {
      final formattedTime = _formatTimeOfDay(picked);
      _addBookBloc.timeController.text = formattedTime;
      _addBookBloc.add(TimeChanged(formattedTime));
    }
  }

  @override
  void initState() {
    super.initState();
    initializeDefaultValues();
  }

  @override
  Widget build(BuildContext context) {
    final listOccasionReservatoion = getLocalizedOccasions(context);

    return BlocListener<AddBookBloc, AddBookState>(
      listenWhen: (previous, current) {
        return previous.shouldShowSuccessDialog !=
                current.shouldShowSuccessDialog ||
            previous.shouldCloseAddFlow != current.shouldCloseAddFlow;
      },
      listener: (context, state) {
        if (state.shouldShowSuccessDialog) {
          showSuccessDialog(context);
        } else if (state.shouldCloseAddFlow && Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      child: BlocBuilder<AddBookBloc, AddBookState>(
        builder: (context, state) {
          final selectedTableNumber =
              state.selectedTableNumber ?? tableNumbers.first;
          final selectedOccasion = state.selectedOccasionReservation ??
              listOccasionReservatoion.first;
          final selectedNumberOfGuests = state.numberOfGuests ?? '1';
          final selectedConsumerProfile = state.selectedConsumerProfile ??
              Localized.of(context).without_alcohol;
          final selectedArea =
              state.selectedArea ?? Localized.of(context).main_room;

          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.transparentColor,
              elevation: 0,
              leading: IconButton(
                icon: const ThemedSvg(AppImages.backIconPath),
                onPressed: () => context.pop(),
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
                      child: AddBookFormMobile(
                        addBookBloc: _addBookBloc,
                        tableNumbers: tableNumbers,
                        listOccasionReservation: listOccasionReservatoion,
                        selectedTableNumber: selectedTableNumber,
                        selectedOccasion: selectedOccasion,
                      selectedNumberOfGuests: selectedNumberOfGuests,
                        selectedConsumerProfile: selectedConsumerProfile,
                        selectedArea: selectedArea,
                        countryCode: countryCode,
                        onDateTap: () => _onDateFieldTap(context),
                        onTimeTap: () => _onTimeFieldTap(context),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: AppPaddings.allOffsetMediumPadding,
                            side:
                                const BorderSide(color: AppColors.orangeFF4B26),
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text(
                            Localized.of(context).cancel,
                            style:
                                const TextStyle(color: AppColors.orangeFF4B26),
                          ),
                        ),
                      ),
                      16.w.horizontalSpace,
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => showSuccessDialog(context),
                          child: Text(Localized.of(context).confirm),
                        ),
                      ),
                    ],
                  ),
                  16.h.verticalSpace,
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

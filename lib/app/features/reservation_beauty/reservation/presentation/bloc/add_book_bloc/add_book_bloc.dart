import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/generated/l10n.dart';

part 'add_book_event.dart';
part 'add_book_state.dart';

class AddBookBloc extends Bloc<AddBookEvent, AddBookState> {
  AddBookBloc() : super(const AddBookState()) {
    on<ConfirmAddBook>(_onConfirmAdd);
    on<CancelAddBook>(_onCancelAdd);
    on<ResetAddBookSignals>(_onResetSignals);

    selectedPaymentMethod = Localized.current.cash_payment;
    selectedPack = packList.isNotEmpty ? packList.first : null;
    selectedTypeService = typeOfService.isNotEmpty ? typeOfService.first : null;
    selectedExtra = extraList.isNotEmpty ? extraList.first : null;

    selectedBeautyServiceNumber =
        beautyNumberOfService.isNotEmpty ? beautyNumberOfService.first : null;
    selectedBeautyTypeService =
        beautyTypeOfService.isNotEmpty ? beautyTypeOfService.first : '';
    beautyServices = [
      BeautyServiceItem(
        selectedStaff: beautyStaffList.first,
        selectedService: beautyServiceList.first,
        selectedExtra: beautyExtraList.first,
      ),
    ];
  }

  final List<String> packList = [
    'Pack wtia Rahmna 5000 DT',
    'Pack Premium 8000 DT',
    'Pack Standard 3000 DT',
  ];
  final List<String> typeOfService = ['VIP', 'Standard', 'Premium'];
  final List<String> extraList = ['Extension', 'Makeup', 'Accessories'];
  final List<String> beautyExtraList = ['Extra 1', 'Extra 2', 'Extra 3'];
  final List<String> beautyServiceList = ['Hair Cut', 'Massage', 'Broshing'];
  final List<String> beautyStaffList = ['Staff 1', 'Staff 2', 'Staff 3'];
  final List<String> beautyTypeOfService = ['At salon', 'At home'];
  final List<String> beautyNumberOfService = ['1', '2', '3', '4', '5'];

  String countryCode = '+216';
  String? selectedPack;
  String? selectedTypeService;
  String? selectedExtra;
  late String selectedPaymentMethod;
  String? selectedBeautyServiceNumber;
  late String selectedBeautyTypeService;
  late List<BeautyServiceItem> beautyServices;

  final TextEditingController firstNameTextEditingController =
      TextEditingController();
  final TextEditingController cinController = TextEditingController();
  final TextEditingController phoneNumber1Controller = TextEditingController();
  final TextEditingController phoneNumber2Controller = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController specialRequestController =
      TextEditingController();
  final TextEditingController internalNoteController = TextEditingController();
  final TextEditingController bankTransferController = TextEditingController();

  final FocusNode firstNameFocusNode = FocusNode();
  final FocusNode cinFocusNode = FocusNode();
  final FocusNode phoneNumber1FocusNode = FocusNode();
  final FocusNode phoneNumber2FocusNode = FocusNode();
  final FocusNode addressFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode dateFocusNode = FocusNode();
  final FocusNode timeFocusNode = FocusNode();
  final FocusNode specialRequestFocusNode = FocusNode();
  final FocusNode internalNoteFocusNode = FocusNode();
  final FocusNode bankTransferFocusNode = FocusNode();

  void adjustBeautyServiceCount(int desiredCount) {
    final int normalizedCount = desiredCount < 1 ? 1 : desiredCount;
    if (normalizedCount > beautyServices.length) {
      beautyServices.addAll(List.generate(
        normalizedCount - beautyServices.length,
        (_) => BeautyServiceItem(
          selectedStaff: beautyStaffList.first,
          selectedService: beautyServiceList.first,
          selectedExtra: beautyExtraList.first,
        ),
      ));
    } else if (normalizedCount < beautyServices.length) {
      beautyServices = beautyServices.sublist(0, normalizedCount);
    }
  }

  String formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Future<void> close() {
    firstNameTextEditingController.dispose();
    cinController.dispose();
    phoneNumber1Controller.dispose();
    phoneNumber2Controller.dispose();
    addressController.dispose();
    emailController.dispose();
    dateController.dispose();
    timeController.dispose();
    specialRequestController.dispose();
    internalNoteController.dispose();
    bankTransferController.dispose();

    firstNameFocusNode.dispose();
    cinFocusNode.dispose();
    phoneNumber1FocusNode.dispose();
    phoneNumber2FocusNode.dispose();
    addressFocusNode.dispose();
    emailFocusNode.dispose();
    dateFocusNode.dispose();
    timeFocusNode.dispose();
    specialRequestFocusNode.dispose();
    internalNoteFocusNode.dispose();
    bankTransferFocusNode.dispose();

    return super.close();
  }

  void _onConfirmAdd(ConfirmAddBook event, Emitter<AddBookState> emit) {
    emit(
      state.copyWith(
        shouldShowSuccessDialog: true,
        shouldCloseAddFlow: false,
      ),
    );
    emit(state.copyWith(shouldShowSuccessDialog: false));
  }

  void _onCancelAdd(CancelAddBook event, Emitter<AddBookState> emit) {
    emit(
      state.copyWith(
        shouldCloseAddFlow: true,
        shouldShowSuccessDialog: false,
      ),
    );
    emit(state.copyWith(shouldCloseAddFlow: false));
  }

  void _onResetSignals(
    ResetAddBookSignals event,
    Emitter<AddBookState> emit,
  ) {
    emit(const AddBookState());
  }
}

class BeautyServiceItem {
  String? selectedStaff;
  String? selectedService;
  String? selectedExtra;

  BeautyServiceItem({
    this.selectedStaff,
    this.selectedService,
    this.selectedExtra,
  });
}

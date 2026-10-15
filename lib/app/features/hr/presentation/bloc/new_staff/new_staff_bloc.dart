import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/hr/presentation/bloc/new_staff/new_staff_event.dart';
import 'package:srp/app/features/hr/presentation/bloc/new_staff/new_staff_state.dart';

class NewStaffBloc extends Bloc<NewStaffEvent, NewStaffState> {
  /// Text Editing Controllers
  final TextEditingController lastNameTextEditingController =
      TextEditingController();
  final TextEditingController firstNameTextEditingController =
      TextEditingController();
  final TextEditingController phoneNumberTextEditingController =
      TextEditingController();
  final TextEditingController emailAddressTextEditingController =
      TextEditingController();
  final TextEditingController dateOfBirthTextEditingController =
      TextEditingController();
  final TextEditingController cnssRegistrationNumberTextEditingController =
      TextEditingController();
  final TextEditingController addressTextEditingController =
      TextEditingController();
  final TextEditingController yearsOfExperienceTextEditingController =
      TextEditingController();
  final TextEditingController grossSalaryTextEditingController =
      TextEditingController();
  final TextEditingController hourlyRateTextEditingController =
      TextEditingController();

  /// FocusNodes
  final FocusNode lastNameFocusNode = FocusNode();
  final FocusNode firstNameFocusNode = FocusNode();
  final FocusNode phoneNumberFocusNode = FocusNode();
  final FocusNode emailAddressFocusNode = FocusNode();
  final FocusNode dateOfBirthFocusNode = FocusNode();
  final FocusNode cnssRegistrationNumberFocusNode = FocusNode();
  final FocusNode addressFocusNode = FocusNode();
  final FocusNode yearsOfExperienceFocusNode = FocusNode();
  final FocusNode grossSalaryFocusNode = FocusNode();
  final FocusNode hourlyRateFocusNode = FocusNode();

  NewStaffBloc() : super(NewStaffState());

  @override
  Future<void> close() {
    /// Dispose all text editing controllers
    lastNameTextEditingController.dispose();
    firstNameTextEditingController.dispose();
    phoneNumberTextEditingController.dispose();
    emailAddressTextEditingController.dispose();
    dateOfBirthTextEditingController.dispose();
    cnssRegistrationNumberTextEditingController.dispose();
    addressTextEditingController.dispose();
    yearsOfExperienceTextEditingController.dispose();
    grossSalaryTextEditingController.dispose();
    hourlyRateTextEditingController.dispose();

    /// Dispose all focus nodes
    lastNameFocusNode.dispose();
    firstNameFocusNode.dispose();
    phoneNumberFocusNode.dispose();
    emailAddressFocusNode.dispose();
    dateOfBirthFocusNode.dispose();
    cnssRegistrationNumberFocusNode.dispose();
    addressFocusNode.dispose();
    yearsOfExperienceFocusNode.dispose();
    grossSalaryFocusNode.dispose();
    hourlyRateFocusNode.dispose();

    return super.close();
  }
}

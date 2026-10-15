import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/settings/view/bloc/pos_management/pos_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/pos_management/pos_management_state.dart';

class PosManagementBloc extends Bloc<PosManagementEvent, PosManagementState> {
  final String graphqlEndpoint;

  PosManagementBloc({required this.graphqlEndpoint})
      : super({} as PosManagementState);
  final TextEditingController posRegisterNumberTextEditingController =
      TextEditingController();
  final FocusNode posRegisterNumberFocusNode = FocusNode();
}

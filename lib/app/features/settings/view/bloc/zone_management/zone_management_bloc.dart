import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:srp/app/features/settings/domain/entities/role_entity.dart';
import 'package:srp/app/features/settings/domain/entities/staff_entity.dart';
import 'package:srp/app/features/settings/domain/entities/zone_entity.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_event.dart';
import 'package:srp/app/features/settings/view/bloc/zone_management/zone_management_state.dart';
import 'package:srp/config/consts.dart';
import 'package:srp/core/network/mutations/mutations.dart';
import 'package:srp/core/shared_preferences_manager/shared_preferences_manager.dart';

class ZoneManagementBloc
    extends Bloc<ZoneManagementEvent, ZoneManagementState> {
  final String graphqlEndpoint;
  late final GraphQLClient _client;
  final TextEditingController zoneNameTextEditingController =
      TextEditingController();
  final TextEditingController zoneDescriptionTextEditingController =
      TextEditingController();
  final TextEditingController zoneTagsTextEditingController =
      TextEditingController();
  final TextEditingController symbolPrefixTextEditingController =
      TextEditingController();
  final TextEditingController firstTableNumberTextEditingController =
      TextEditingController();
  final TextEditingController lastTableNumberTextEditingController =
      TextEditingController();

  /// Focus nodes
  final FocusNode zoneNameFocusNode = FocusNode();
  final FocusNode zoneDescriptionFocusNode = FocusNode();
  final FocusNode zoneTagsFocusNode = FocusNode();
  final FocusNode symbolPrefixFocusNode = FocusNode();
  final FocusNode firstTableNumberFocusNode = FocusNode();
  final FocusNode lastTableNumberFocusNode = FocusNode();

  /// State variables
  List<RoleEntity> roles = [
    RoleEntity(roleName: 'Waiters', isSelected: false),
    RoleEntity(roleName: 'Runner', isSelected: false),
    RoleEntity(roleName: 'Headwaiter', isSelected: false),
  ];

  List<StaffEntity> staffList = [
    StaffEntity(
        staffName: 'Ahmad khalifa', isSelected: true, roleName: 'Waiter'),
    StaffEntity(staffName: 'Sami fradj', isSelected: true, roleName: 'commis'),
    StaffEntity(staffName: 'farjallah', isSelected: true, roleName: 'Waiter'),
  ];

  List<ZoneEntity> zones = [];

  /// Zone status switch value
  bool isZoneActive = true;

  /// Edit mode tracking
  bool isEditMode = false;
  String? editingZoneId;

  ZoneManagementBloc({required this.graphqlEndpoint})
      : super(NewZoneInitial()) {
    _initializeGraphQLClient();

    on<LoadZonesEvent>(_onLoadZones);
    on<ChangeRoleSelectionEvent>(_onChangeRoleSelection);
    on<SubmitZoneEvent>(_onSubmitZone);
    on<UpdateZoneEvent>(_onUpdateZone);
    on<ResetZoneFormEvent>(_onResetZoneForm);
    on<LoadZoneForEditEvent>(_onLoadZoneForEdit);
  }

  void _initializeGraphQLClient() {
    final HttpLink httpLink = HttpLink(graphqlEndpoint);

    final AuthLink authLink = AuthLink(
      getToken: () async {
        final token =
            SharedPreferencesManager.getString(tokenKey) ?? emptyString;
        return 'Bearer $token';
      },
    );

    final Link link = authLink.concat(httpLink);

    _client = GraphQLClient(
      link: link,
      cache: GraphQLCache(),
    );
  }

  Future<void> _onLoadZones(
    LoadZonesEvent event,
    Emitter<ZoneManagementState> emit,
  ) async {
    emit(ZonesLoadingState());
    EasyLoading.show();

    try {
      final QueryOptions options = QueryOptions(
        document: gql(findAllZonesMutation),
        variables: event.input ?? {},
        fetchPolicy: FetchPolicy.networkOnly,
        context: Context.fromList([
          HttpLinkHeaders(
            headers: {
              'Accept': 'application/graphql-response+json',
              'Content-Type': 'application/json',
              'x-store-id':
                  SharedPreferencesManager.getString(storeIdKey) ?? emptyString,
              'Authorization':
                  "Bearer ${SharedPreferencesManager.getString(tokenKey) ?? emptyString}"
            },
          ),
        ]),
      );

      final QueryResult result = await _client.query(options);

      if (result.hasException) {
        emit(ZonesLoadErrorState(error: result.exception.toString()));
        return;
      }

      final data = result.data?['findAllZone']?['data'] as List<dynamic>?;

      if (data != null) {
        zones = data.map((zone) => ZoneEntity.fromJson(zone)).toList();
        EasyLoading.dismiss();
        emit(ZonesLoadedState(zones: List.from(zones)));
      } else {
        zones = [];
        EasyLoading.dismiss();
        emit(ZonesLoadedState(zones: []));
      }
    } catch (e) {
      EasyLoading.dismiss();
      emit(ZonesLoadErrorState(error: e.toString()));
    } finally {
      EasyLoading.dismiss();
    }
  }

  void _onChangeRoleSelection(
    ChangeRoleSelectionEvent event,
    Emitter<ZoneManagementState> emit,
  ) {
    roles[event.index].isSelected = !roles[event.index].isSelected;
    emit(RoleSelectionChangedState(roles: List.from(roles)));
  }

  void _onLoadZoneForEdit(
    LoadZoneForEditEvent event,
    Emitter<ZoneManagementState> emit,
  ) {
    // Set edit mode
    isEditMode = true;
    editingZoneId = event.zone.id;

    // Prefill form fields
    zoneNameTextEditingController.text = event.zone.name;
    isZoneActive = event.zone.status == 'ACTIVE';

    // Emit state to notify UI
    emit(ZoneLoadedForEditState(zone: event.zone));
  }

  Future<void> _onSubmitZone(
    SubmitZoneEvent event,
    Emitter<ZoneManagementState> emit,
  ) async {
    emit(ZoneSubmittingState());

    if (zoneNameTextEditingController.text.isEmpty) {
      emit(ZoneSubmissionErrorState(error: 'Zone name is required'));
      return;
    }

    const String mutation = '''
      mutation CreateZone(\$createZoneInput: CreateZoneInput!) {
        createZone(createZoneInput: \$createZoneInput) {
          id
        }
      }
    ''';

    try {
      final MutationOptions options = MutationOptions(
        document: gql(mutation),
        variables: {
          'createZoneInput': {
            'image': null,
            'name': zoneNameTextEditingController.text.trim(),
            'status': isZoneActive ? 'ACTIVE' : 'NOT_ACTIVE',
          }
        },
        context: Context.fromList([
          HttpLinkHeaders(
            headers: {
              'Accept': 'application/graphql-response+json',
              'Content-Type': 'application/json',
              'Authorization':
                  "Bearer ${SharedPreferencesManager.getString(tokenKey) ?? emptyString}"
            },
          ),
        ]),
      );

      final QueryResult result = await _client.mutate(options);

      if (result.hasException) {
        emit(ZoneSubmissionErrorState(
          error: result.exception.toString(),
        ));
        return;
      }

      final createdZoneId = result.data?['createZone']?['id'];

      if (createdZoneId != null) {
        final selectedRoles = roles.where((role) => role.isSelected).toList();
        _resetForm();
        emit(ZoneSubmittedSuccessState(
          zoneName: zoneNameTextEditingController.text,
          selectedRoles: selectedRoles,
        ));
      } else {
        emit(ZoneSubmissionErrorState(error: 'Failed to create zone'));
      }
    } catch (e) {
      emit(ZoneSubmissionErrorState(error: e.toString()));
    }
  }

  Future<void> _onUpdateZone(
    UpdateZoneEvent event,
    Emitter<ZoneManagementState> emit,
  ) async {
    emit(ZoneUpdatingState());

    if (zoneNameTextEditingController.text.isEmpty) {
      emit(ZoneUpdateErrorState(error: 'Zone name is required'));
      return;
    }

    const String mutation = '''
    mutation UpdateZone(\$updateZoneId: String!, \$updateZoneInput: UpdateZoneInput!) {
      updateZone(id: \$updateZoneId, updateZoneInput: \$updateZoneInput)
    }
  ''';

    try {
      final MutationOptions options = MutationOptions(
        document: gql(mutation),
        variables: {
          'updateZoneId': event.zoneId,
          'updateZoneInput': {
            'image': null,
            'name': zoneNameTextEditingController.text.trim(),
            'status': isZoneActive ? 'ACTIVE' : 'NOT_ACTIVE',
          }
        },
        context: Context.fromList([
          HttpLinkHeaders(
            headers: {
              'Accept': 'application/graphql-response+json',
              'Content-Type': 'application/json',
              'Authorization':
                  "Bearer ${SharedPreferencesManager.getString(tokenKey) ?? emptyString}"
            },
          ),
        ]),
      );

      final QueryResult result = await _client.mutate(options);

      if (result.hasException) {
        emit(ZoneUpdateErrorState(
          error: result.exception.toString(),
        ));
        return;
      }

      final updatedZone = result.data?['updateZone'];

      if (updatedZone != null) {
        _resetForm();

        // Since updateZone returns JSON, parse it if needed
        String zoneName;
        if (updatedZone is Map) {
          zoneName =
              updatedZone['name'] ?? zoneNameTextEditingController.text.trim();
        } else {
          zoneName = zoneNameTextEditingController.text.trim();
        }

        emit(ZoneUpdatedSuccessState(
          zoneName: zoneName,
        ));
      } else {
        emit(ZoneUpdateErrorState(error: 'Failed to update zone'));
      }
    } catch (e) {
      emit(ZoneUpdateErrorState(error: e.toString()));
    }
  }

  void _resetForm() {
    zoneNameTextEditingController.clear();
    zoneDescriptionTextEditingController.clear();
    zoneTagsTextEditingController.clear();
    symbolPrefixTextEditingController.clear();
    firstTableNumberTextEditingController.clear();
    lastTableNumberTextEditingController.clear();

    for (var role in roles) {
      role.isSelected = false;
    }

    isZoneActive = true;
    isEditMode = false;
    editingZoneId = null;
  }

  void _onResetZoneForm(
    ResetZoneFormEvent event,
    Emitter<ZoneManagementState> emit,
  ) {
    _resetForm();
    emit(NewZoneInitial());
  }

  @override
  Future<void> close() {
    zoneNameTextEditingController.dispose();
    zoneDescriptionTextEditingController.dispose();
    zoneTagsTextEditingController.dispose();
    symbolPrefixTextEditingController.dispose();
    firstTableNumberTextEditingController.dispose();
    lastTableNumberTextEditingController.dispose();

    zoneNameFocusNode.dispose();
    zoneDescriptionFocusNode.dispose();
    zoneTagsFocusNode.dispose();
    symbolPrefixFocusNode.dispose();
    firstTableNumberFocusNode.dispose();
    lastTableNumberFocusNode.dispose();

    return super.close();
  }
}

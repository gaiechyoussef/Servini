import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/hr/domain/department_entity.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_settings/hr_settings_event.dart';
import 'package:srp/app/features/hr/presentation/bloc/hr_settings/hr_settings_state.dart';

class HrSettingsBloc extends Bloc<HrSettingsEvent, HrSettingsState> {
  /// Text Editing Controllers
  final TextEditingController departmentNameTextEditingController =
      TextEditingController();
  final TextEditingController parentDepartmentTextEditingController =
      TextEditingController();
  final TextEditingController managerNameTextEditingController =
      TextEditingController();

  /// Focus Nodes
  final FocusNode departmentNameFocusNode = FocusNode();
  final FocusNode parentDepartmentFocusNode = FocusNode();
  final FocusNode managerNameFocusNode = FocusNode();
  List<DepartmentEntity> departments = [
    DepartmentEntity(
      departmentName: 'Technical',
      managerFullName: 'Amira Jaziri',
      subDepartments: [
        DepartmentEntity(
          departmentName: 'Development',
          managerFullName: 'Mohamed Ali',
        ),
        DepartmentEntity(
          departmentName: 'DevOps',
          managerFullName: 'Salma Ben Salem',
        ),
        DepartmentEntity(
          departmentName: 'QA & Testing',
          managerFullName: 'Youssef Kraiem',
        ),
      ],
    ),
    DepartmentEntity(
      departmentName: 'Ressources Humaines',
      managerFullName: 'Ahmed Jaziri',
      subDepartments: [
        DepartmentEntity(
          departmentName: 'Recruitment',
          managerFullName: 'Leila Mansour',
        ),
        DepartmentEntity(
          departmentName: 'Training & Development',
          managerFullName: 'Karim Haddad',
        ),
        DepartmentEntity(
          departmentName: 'Payroll',
          managerFullName: 'Nadia Bouaziz',
        ),
      ],
    ),
    DepartmentEntity(
      departmentName: 'Marketing & CRM',
      managerFullName: 'Sarra Trabelsi',
      subDepartments: [
        DepartmentEntity(
          departmentName: 'Digital Marketing',
          managerFullName: 'Amine Gharbi',
        ),
        DepartmentEntity(
          departmentName: 'Customer Relations',
          managerFullName: 'Fatma Ayari',
        ),
        DepartmentEntity(
          departmentName: 'Brand Management',
          managerFullName: 'Rami Touati',
        ),
      ],
    ),
    DepartmentEntity(
      departmentName: 'Comptabilité & Finance',
      managerFullName: 'Amira Jaziri',
      subDepartments: [
        DepartmentEntity(
          departmentName: 'Accounting',
          managerFullName: 'Slim Dridi',
        ),
        DepartmentEntity(
          departmentName: 'Financial Planning',
          managerFullName: 'Houda Messaoudi',
        ),
        DepartmentEntity(
          departmentName: 'Audit',
          managerFullName: 'Bilel Arfaoui',
        ),
      ],
    ),
    DepartmentEntity(
      departmentName: 'Stock',
      managerFullName: 'Ahmed Jaziri',
      subDepartments: [
        DepartmentEntity(
          departmentName: 'Inventory Management',
          managerFullName: 'Mourad Saidi',
        ),
        DepartmentEntity(
          departmentName: 'Warehouse Operations',
          managerFullName: 'Jihen Rekik',
        ),
        DepartmentEntity(
          departmentName: 'Procurement',
          managerFullName: 'Tarek Chaabane',
        ),
      ],
    ),
  ];
  // List of available manager names
  List<String> availableManagers = [
    'Amira Jaziri',
    'Ahmed Jaziri',
    'Sarra Trabelsi',
    'Mohamed Ben Ali',
    'Fatma Bouazizi',
    'Karim Mansour',
  ];

  HrSettingsBloc() : super(HrSettingsState()) {
    on<UpdateDepartmentManagerEvent>(_onUpdateDepartmentManager);
  }

  void _onUpdateDepartmentManager(
    UpdateDepartmentManagerEvent event,
    Emitter<HrSettingsState> emit,
  ) {
    departments[event.departmentIndex] = DepartmentEntity(
      departmentName: departments[event.departmentIndex].departmentName,
      managerFullName: event.newManager,
    );
    emit(HrSettingsState()); // This will create a new state instance
  }

  @override
  Future<void> close() {
    departmentNameTextEditingController.dispose();
    parentDepartmentTextEditingController.dispose();
    managerNameTextEditingController.dispose();
    departmentNameFocusNode.dispose();
    parentDepartmentFocusNode.dispose();
    managerNameFocusNode.dispose();
    return super.close();
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:srp/app/features/kds/domain/chief_special_category_entity.dart';
import 'package:srp/app/features/kds/domain/kds_department_entity.dart';
import 'package:srp/app/features/kds/view/bloc/kds_event.dart';
import 'package:srp/app/features/kds/view/bloc/kds_state.dart';
import 'package:srp/config/consts.dart';

class KdsBloc extends Bloc<KdsEvent, KdsState> {
  final List<ChiefSpecialCategoryEntity> specialCategories = [
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Desserts',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Glaces',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Cafés',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Burger',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Plat spaghetti',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Desserts',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Glaces',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Cafés',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Burger',
      isSelected: false,
    ),
    ChiefSpecialCategoryEntity(
      categoryImage: emptyString,
      categoryName: 'Plat spaghetti',
      isSelected: false,
    ),
  ];

  // MODIFICATION: Start with empty list instead of pre-populated data
  final List<KdsDepartmentEntity> _kdsDepartments = [];

  KdsBloc() : super(const KdsInitial()) {
    on<LoadKdsDepartments>(_onLoadKdsDepartments);
    on<AddKdsDepartment>(_onAddKdsDepartment);
    on<UpdateKdsDepartment>(_onUpdateKdsDepartment);
    on<DeleteKdsDepartment>(_onDeleteKdsDepartment);
    on<ToggleSpecialCategory>(_onToggleSpecialCategory);
  }

  List<KdsDepartmentEntity> get departmentsList => _kdsDepartments;

  void _onLoadKdsDepartments(
    LoadKdsDepartments event,
    Emitter<KdsState> emit,
  ) {
    emit(KdsDepartmentsLoaded(departments: _kdsDepartments));
  }

  // NEW METHOD: Add department
  void _onAddKdsDepartment(
    AddKdsDepartment event,
    Emitter<KdsState> emit,
  ) {
    final newDepartment = KdsDepartmentEntity(
      departmentName: event.departmentName,
      description: event.description,
      chiefName: event.chiefName,
    );

    _kdsDepartments.add(newDepartment);
    emit(KdsDepartmentsLoaded(departments: List.from(_kdsDepartments)));
  }

  // NEW METHOD: Update department
  void _onUpdateKdsDepartment(
    UpdateKdsDepartment event,
    Emitter<KdsState> emit,
  ) {
    if (event.index >= 0 && event.index < _kdsDepartments.length) {
      _kdsDepartments[event.index] = KdsDepartmentEntity(
        departmentName: event.departmentName,
        description: event.description,
        chiefName: event.chiefName,
      );
      emit(KdsDepartmentsLoaded(departments: List.from(_kdsDepartments)));
    }
  }

  // NEW METHOD: Delete department
  void _onDeleteKdsDepartment(
    DeleteKdsDepartment event,
    Emitter<KdsState> emit,
  ) {
    if (event.index >= 0 && event.index < _kdsDepartments.length) {
      _kdsDepartments.removeAt(event.index);
      emit(KdsDepartmentsLoaded(departments: List.from(_kdsDepartments)));
    }
  }

  // NEW METHOD: Toggle special category
  void _onToggleSpecialCategory(
    ToggleSpecialCategory event,
    Emitter<KdsState> emit,
  ) {
    if (event.index >= 0 && event.index < specialCategories.length) {
      final category = specialCategories[event.index];
      specialCategories[event.index] = ChiefSpecialCategoryEntity(
        categoryImage: category.categoryImage,
        categoryName: category.categoryName,
        isSelected: !category.isSelected!,
      );
      emit(KdsDepartmentsLoaded(departments: List.from(_kdsDepartments)));
    }
  }
}

import 'package:srp/app/features/kds/domain/kds_department_entity.dart';

abstract class KdsState {
  const KdsState();
}

class KdsInitial extends KdsState {
  const KdsInitial();
}

class KdsLoading extends KdsState {
  const KdsLoading();
}

class KdsDepartmentsLoaded extends KdsState {
  final List<KdsDepartmentEntity> departments;

  const KdsDepartmentsLoaded({required this.departments});
}

class KdsError extends KdsState {
  final String message;

  const KdsError({required this.message});
}

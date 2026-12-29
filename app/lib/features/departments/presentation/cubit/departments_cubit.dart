import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/models/enums.dart';
import '../../domain/department_repository.dart';

class DepartmentsState extends Equatable {
  const DepartmentsState({
    required this.selectedDepartment,
    required this.groups,
    this.query = '',
    this.priorityFilter,
    this.sortBy = 'industry',
  });

  final DepartmentType selectedDepartment;
  final List<DepartmentIndustryGroup> groups;
  final String query;
  final PriorityLevel? priorityFilter;
  final String sortBy;

  int get totalVisibleProblems =>
      groups.fold<int>(0, (sum, g) => sum + g.problems.length);

  @override
  List<Object?> get props => [
        selectedDepartment,
        groups,
        query,
        priorityFilter,
        sortBy,
      ];
}

class DepartmentsCubit extends Cubit<DepartmentsState> {
  DepartmentsCubit(
    this._repository, {
    DepartmentType initialDepartment = DepartmentType.hr,
  }) : super(
          DepartmentsState(
            selectedDepartment: initialDepartment,
            groups: _repository.getGroupsForDepartment(initialDepartment),
          ),
        );

  final DepartmentRepository _repository;

  void selectDepartment(DepartmentType department) {
    _emitUpdated(
      department: department,
      query: state.query,
      priority: state.priorityFilter,
      sortBy: state.sortBy,
    );
  }

  void updateQuery(String query) {
    _emitUpdated(
      department: state.selectedDepartment,
      query: query,
      priority: state.priorityFilter,
      sortBy: state.sortBy,
    );
  }

  void selectPriority(PriorityLevel? priority) {
    _emitUpdated(
      department: state.selectedDepartment,
      query: state.query,
      priority: priority,
      sortBy: state.sortBy,
    );
  }

  void updateSort(String sortBy) {
    _emitUpdated(
      department: state.selectedDepartment,
      query: state.query,
      priority: state.priorityFilter,
      sortBy: sortBy,
    );
  }

  void resetFilters() {
    _emitUpdated(
      department: state.selectedDepartment,
      query: '',
      priority: null,
      sortBy: 'industry',
    );
  }

  void _emitUpdated({
    required DepartmentType department,
    required String query,
    required PriorityLevel? priority,
    required String sortBy,
  }) {
    emit(
      DepartmentsState(
        selectedDepartment: department,
        groups: _repository.getGroupsForDepartment(
          department,
          query: query,
          priority: priority,
          sortBy: sortBy,
        ),
        query: query,
        priorityFilter: priority,
        sortBy: sortBy,
      ),
    );
  }
}

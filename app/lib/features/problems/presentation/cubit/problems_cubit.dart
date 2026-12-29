import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/models/business_problem.dart';
import '../../../../shared/models/enums.dart';
import '../../domain/problem_repository.dart';

enum ExplorerViewMode { grid, list }

class ProblemsState extends Equatable {
  const ProblemsState({
    required this.problems,
    required this.totalDatasetCount,
    this.query = '',
    this.industryId,
    this.department,
    this.priority,
    this.complexity,
    this.aiOnly = false,
    this.sortBy = ProblemSortOption.priorityDesc,
    this.viewMode = ExplorerViewMode.grid,
  });

  final List<BusinessProblem> problems;
  final int totalDatasetCount;
  final String query;
  final String? industryId;
  final DepartmentType? department;
  final PriorityLevel? priority;
  final ComplexityLevel? complexity;
  final bool aiOnly;
  final ProblemSortOption sortBy;
  final ExplorerViewMode viewMode;

  bool get hasActiveFilters =>
      query.trim().isNotEmpty ||
      industryId != null ||
      department != null ||
      priority != null ||
      complexity != null ||
      aiOnly;

  @override
  List<Object?> get props => [
        problems,
        totalDatasetCount,
        query,
        industryId,
        department,
        priority,
        complexity,
        aiOnly,
        sortBy,
        viewMode,
      ];
}

class ProblemsCubit extends Cubit<ProblemsState> {
  ProblemsCubit(
    this._repository, {
    required int totalDatasetCount,
    String initialQuery = '',
    String? initialIndustryId,
    DepartmentType? initialDepartment,
    PriorityLevel? initialPriority,
  }) : super(
          ProblemsState(
            problems: _repository.filter(
              query: initialQuery,
              industryId: initialIndustryId,
              department: initialDepartment,
              priority: initialPriority,
            ),
            totalDatasetCount: totalDatasetCount,
            query: initialQuery,
            industryId: initialIndustryId,
            department: initialDepartment,
            priority: initialPriority,
          ),
        );

  final ProblemRepository _repository;

  void syncRouteFilters({
    String? query,
    String? industryId,
    DepartmentType? department,
    PriorityLevel? priority,
  }) {
    _apply(
      query: query ?? '',
      industryId: industryId,
      department: department,
      priority: priority,
      complexity: state.complexity,
      aiOnly: state.aiOnly,
      sortBy: state.sortBy,
      viewMode: state.viewMode,
    );
  }

  void updateQuery(String query) {
    _apply(
      query: query,
      industryId: state.industryId,
      department: state.department,
      priority: state.priority,
      complexity: state.complexity,
      aiOnly: state.aiOnly,
      sortBy: state.sortBy,
      viewMode: state.viewMode,
    );
  }

  void selectIndustry(String? industryId) {
    _apply(
      query: state.query,
      industryId: industryId,
      department: state.department,
      priority: state.priority,
      complexity: state.complexity,
      aiOnly: state.aiOnly,
      sortBy: state.sortBy,
      viewMode: state.viewMode,
    );
  }

  void selectDepartment(DepartmentType? department) {
    _apply(
      query: state.query,
      industryId: state.industryId,
      department: department,
      priority: state.priority,
      complexity: state.complexity,
      aiOnly: state.aiOnly,
      sortBy: state.sortBy,
      viewMode: state.viewMode,
    );
  }

  void selectPriority(PriorityLevel? priority) {
    _apply(
      query: state.query,
      industryId: state.industryId,
      department: state.department,
      priority: priority,
      complexity: state.complexity,
      aiOnly: state.aiOnly,
      sortBy: state.sortBy,
      viewMode: state.viewMode,
    );
  }

  void selectComplexity(ComplexityLevel? complexity) {
    _apply(
      query: state.query,
      industryId: state.industryId,
      department: state.department,
      priority: state.priority,
      complexity: complexity,
      aiOnly: state.aiOnly,
      sortBy: state.sortBy,
      viewMode: state.viewMode,
    );
  }

  void toggleAiOnly() {
    _apply(
      query: state.query,
      industryId: state.industryId,
      department: state.department,
      priority: state.priority,
      complexity: state.complexity,
      aiOnly: !state.aiOnly,
      sortBy: state.sortBy,
      viewMode: state.viewMode,
    );
  }

  void updateSort(ProblemSortOption sortBy) {
    _apply(
      query: state.query,
      industryId: state.industryId,
      department: state.department,
      priority: state.priority,
      complexity: state.complexity,
      aiOnly: state.aiOnly,
      sortBy: sortBy,
      viewMode: state.viewMode,
    );
  }

  void setViewMode(ExplorerViewMode viewMode) {
    _apply(
      query: state.query,
      industryId: state.industryId,
      department: state.department,
      priority: state.priority,
      complexity: state.complexity,
      aiOnly: state.aiOnly,
      sortBy: state.sortBy,
      viewMode: viewMode,
    );
  }

  void clearAll() {
    _apply(
      query: '',
      industryId: null,
      department: null,
      priority: null,
      complexity: null,
      aiOnly: false,
      sortBy: ProblemSortOption.priorityDesc,
      viewMode: state.viewMode,
    );
  }

  void _apply({
    required String query,
    required String? industryId,
    required DepartmentType? department,
    required PriorityLevel? priority,
    required ComplexityLevel? complexity,
    required bool aiOnly,
    required ProblemSortOption sortBy,
    required ExplorerViewMode viewMode,
  }) {
    final normalizedInd =
        (industryId == null || industryId.isEmpty) ? null : industryId;
    emit(
      ProblemsState(
        problems: _repository.filter(
          query: query,
          industryId: normalizedInd,
          department: department,
          priority: priority,
          complexity: complexity,
          aiOnly: aiOnly,
          sortBy: sortBy,
        ),
        totalDatasetCount: state.totalDatasetCount,
        query: query,
        industryId: normalizedInd,
        department: department,
        priority: priority,
        complexity: complexity,
        aiOnly: aiOnly,
        sortBy: sortBy,
        viewMode: viewMode,
      ),
    );
  }
}

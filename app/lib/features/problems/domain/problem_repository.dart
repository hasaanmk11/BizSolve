import '../../../shared/models/business_problem.dart';
import '../../../shared/models/enums.dart';
import '../../industries/domain/industry_repository.dart';

enum ProblemSortOption {
  priorityDesc('Highest Priority'),
  titleAsc('Title A–Z'),
  industryAsc('Industry A–Z'),
  complexityAsc('Lowest Complexity');

  const ProblemSortOption(this.label);
  final String label;
}

class ProblemRepository {
  ProblemRepository(this._industryRepository);

  final IndustryRepository _industryRepository;

  List<BusinessProblem> filter({
    String query = '',
    String? industryId,
    DepartmentType? department,
    PriorityLevel? priority,
    ComplexityLevel? complexity,
    bool aiOnly = false,
    ProblemSortOption sortBy = ProblemSortOption.priorityDesc,
  }) {
    final normalized = query.trim().toLowerCase();
    final results = _industryRepository.getAllProblems().where((p) {
      if (industryId != null &&
          industryId.isNotEmpty &&
          p.industryId != industryId) {
        return false;
      }
      if (department != null && p.department != department) {
        return false;
      }
      if (priority != null && p.priority != priority) {
        return false;
      }
      if (complexity != null && p.solution.complexity != complexity) {
        return false;
      }
      if (aiOnly && !p.solution.isAiPowered) {
        return false;
      }
      if (normalized.isEmpty) return true;
      return p.title.toLowerCase().contains(normalized) ||
          p.summary.toLowerCase().contains(normalized) ||
          p.industryName.toLowerCase().contains(normalized) ||
          p.department.label.toLowerCase().contains(normalized) ||
          p.category.toLowerCase().contains(normalized) ||
          p.toolName.toLowerCase().contains(normalized) ||
          p.id.toLowerCase().contains(normalized);
    }).toList();

    switch (sortBy) {
      case ProblemSortOption.priorityDesc:
        results.sort((a, b) {
          final cmp = b.priority.weight.compareTo(a.priority.weight);
          if (cmp != 0) return cmp;
          return a.title.compareTo(b.title);
        });
      case ProblemSortOption.titleAsc:
        results.sort((a, b) => a.title.compareTo(b.title));
      case ProblemSortOption.industryAsc:
        results.sort((a, b) {
          final cmp = a.industryName.compareTo(b.industryName);
          if (cmp != 0) return cmp;
          return a.department.index.compareTo(b.department.index);
        });
      case ProblemSortOption.complexityAsc:
        results.sort((a, b) {
          final cmp = a.solution.complexity.weight
              .compareTo(b.solution.complexity.weight);
          if (cmp != 0) return cmp;
          return b.priority.weight.compareTo(a.priority.weight);
        });
    }

    return results;
  }
}

import '../../../shared/models/business_problem.dart';
import '../../../shared/models/enums.dart';
import '../../industries/domain/industry_repository.dart';

class DepartmentIndustryGroup {
  const DepartmentIndustryGroup({
    required this.industryId,
    required this.industryName,
    required this.industryShortName,
    required this.accentHex,
    required this.overview,
    required this.problems,
  });

  final String industryId;
  final String industryName;
  final String industryShortName;
  final int accentHex;
  final String overview;
  final List<BusinessProblem> problems;
}

class DepartmentRepository {
  DepartmentRepository(this._industryRepository);

  final IndustryRepository _industryRepository;

  List<DepartmentIndustryGroup> getGroupsForDepartment(
    DepartmentType type, {
    String query = '',
    PriorityLevel? priority,
    String sortBy = 'industry',
  }) {
    final normalized = query.trim().toLowerCase();
    final groups = <DepartmentIndustryGroup>[];

    for (final industry in _industryRepository.getAll()) {
      final section = industry.departments.firstWhere(
        (d) => d.type == type,
        orElse: () => industry.departments.first,
      );

      final filteredProblems = section.problems.where((problem) {
        if (priority != null && problem.priority != priority) return false;
        if (normalized.isEmpty) return true;
        return problem.title.toLowerCase().contains(normalized) ||
            problem.summary.toLowerCase().contains(normalized) ||
            problem.toolName.toLowerCase().contains(normalized) ||
            problem.category.toLowerCase().contains(normalized) ||
            industry.name.toLowerCase().contains(normalized);
      }).toList();

      if (sortBy == 'priority') {
        filteredProblems
            .sort((a, b) => b.priority.weight.compareTo(a.priority.weight));
      } else if (sortBy == 'title') {
        filteredProblems.sort((a, b) => a.title.compareTo(b.title));
      }

      if (filteredProblems.isNotEmpty) {
        groups.add(
          DepartmentIndustryGroup(
            industryId: industry.id,
            industryName: industry.name,
            industryShortName: industry.shortName,
            accentHex: industry.accentHex,
            overview: section.overview,
            problems: filteredProblems,
          ),
        );
      }
    }

    if (sortBy == 'count') {
      groups.sort((a, b) => b.problems.length.compareTo(a.problems.length));
    } else if (sortBy == 'industry') {
      groups.sort((a, b) => a.industryName.compareTo(b.industryName));
    }

    return groups;
  }
}

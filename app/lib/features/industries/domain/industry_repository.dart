import '../../../shared/models/business_problem.dart';
import '../../../shared/models/department.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/models/industry.dart';
import '../data/industry_catalog.dart';

class ResearchStats {
  const ResearchStats({
    required this.industryCount,
    required this.departmentCount,
    required this.problemCount,
    required this.solutionCount,
    required this.aiPoweredCount,
    required this.criticalCount,
    required this.highCount,
    required this.mediumCount,
    required this.lowCount,
    required this.categoryCounts,
    required this.complexityCounts,
  });

  final int industryCount;
  final int departmentCount;
  final int problemCount;
  final int solutionCount;
  final int aiPoweredCount;
  final int criticalCount;
  final int highCount;
  final int mediumCount;
  final int lowCount;
  final Map<String, int> categoryCounts;
  final Map<ComplexityLevel, int> complexityCounts;
}

class IndustryRepository {
  IndustryRepository({List<Industry>? industries})
      : _industries = industries ?? allIndustriesCatalog;

  final List<Industry> _industries;

  List<Industry> getAll() => _industries;

  Industry? getById(String id) {
    for (final industry in _industries) {
      if (industry.id == id) return industry;
    }
    return null;
  }

  List<DepartmentSection> getAllDepartments() =>
      _industries.expand((i) => i.departments).toList(growable: false);

  List<BusinessProblem> getAllProblems() =>
      _industries.expand((i) => i.allProblems).toList(growable: false);

  BusinessProblem? getProblemById(String problemId) {
    for (final industry in _industries) {
      for (final problem in industry.allProblems) {
        if (problem.id.toLowerCase() == problemId.toLowerCase()) {
          return problem;
        }
      }
    }
    return null;
  }

  List<BusinessProblem> getProblemsByBlueprintId(String blueprintId) {
    return getAllProblems()
        .where((p) => p.solution.relatedBlueprintId == blueprintId)
        .toList(growable: false);
  }

  List<String> getAllCategories() {
    final set = <String>{};
    for (final p in getAllProblems()) {
      set.add(p.category);
    }
    final list = set.toList()..sort();
    return list;
  }

  ResearchStats computeStats() {
    final problems = getAllProblems();
    final categoryCounts = <String, int>{};
    final complexityCounts = <ComplexityLevel, int>{
      ComplexityLevel.low: 0,
      ComplexityLevel.medium: 0,
      ComplexityLevel.high: 0,
    };

    int critical = 0;
    int high = 0;
    int medium = 0;
    int low = 0;
    int aiPowered = 0;

    for (final p in problems) {
      switch (p.priority) {
        case PriorityLevel.critical:
          critical++;
        case PriorityLevel.high:
          high++;
        case PriorityLevel.medium:
          medium++;
        case PriorityLevel.low:
          low++;
      }
      if (p.solution.isAiPowered) aiPowered++;
      categoryCounts[p.category] = (categoryCounts[p.category] ?? 0) + 1;
      complexityCounts[p.solution.complexity] =
          (complexityCounts[p.solution.complexity] ?? 0) + 1;
    }

    return ResearchStats(
      industryCount: _industries.length,
      departmentCount: getAllDepartments().length,
      problemCount: problems.length,
      solutionCount: problems.length,
      aiPoweredCount: aiPowered,
      criticalCount: critical,
      highCount: high,
      mediumCount: medium,
      lowCount: low,
      categoryCounts: categoryCounts,
      complexityCounts: complexityCounts,
    );
  }

  List<Industry> filter({String query = '', String theme = 'All'}) {
    final normalized = query.trim().toLowerCase();
    return _industries.where((industry) {
      if (theme != 'All' &&
          !industry.keyThemes
              .any((t) => t.toLowerCase().contains(theme.toLowerCase()))) {
        return false;
      }
      if (normalized.isEmpty) return true;
      return industry.name.toLowerCase().contains(normalized) ||
          industry.tagline.toLowerCase().contains(normalized) ||
          industry.description.toLowerCase().contains(normalized) ||
          industry.keyThemes
              .any((t) => t.toLowerCase().contains(normalized));
    }).toList(growable: false);
  }
}

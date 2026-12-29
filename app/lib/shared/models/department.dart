import 'business_problem.dart';
import 'enums.dart';

class DepartmentSection {
  const DepartmentSection({
    required this.id,
    required this.industryId,
    required this.type,
    required this.overview,
    required this.problems,
  });

  final String id;
  final String industryId;
  final DepartmentType type;
  final String overview;
  final List<BusinessProblem> problems;

  String get name => type.label;
  int get problemCount => problems.length;
  int get solutionCount => problems.length;
}

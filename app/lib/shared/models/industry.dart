import 'business_problem.dart';
import 'department.dart';

class Industry {
  const Industry({
    required this.id,
    required this.name,
    required this.shortName,
    required this.tagline,
    required this.description,
    required this.businessOverview,
    required this.keyThemes,
    required this.accentHex,
    required this.secondaryHex,
    required this.departments,
  });

  final String id;
  final String name;
  final String shortName;
  final String tagline;
  final String description;
  final String businessOverview;
  final List<String> keyThemes;
  final int accentHex;
  final int secondaryHex;
  final List<DepartmentSection> departments;

  List<BusinessProblem> get allProblems =>
      departments.expand((d) => d.problems).toList(growable: false);

  int get departmentCount => departments.length;
  int get problemCount => allProblems.length;
  int get solutionCount => allProblems.length;
}

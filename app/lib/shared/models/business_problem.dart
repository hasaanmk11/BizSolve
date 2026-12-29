import 'enums.dart';
import 'tool_solution.dart';

class BusinessProblem {
  const BusinessProblem({
    required this.id,
    required this.industryId,
    required this.industryName,
    required this.department,
    required this.title,
    required this.summary,
    required this.detailedExplanation,
    required this.currentWorkflow,
    required this.rootCause,
    required this.businessImpact,
    required this.priority,
    required this.frequency,
    required this.category,
    required this.solution,
  });

  final String id;
  final String industryId;
  final String industryName;
  final DepartmentType department;
  final String title;
  final String summary;
  final String detailedExplanation;
  final String currentWorkflow;
  final String rootCause;
  final String businessImpact;
  final PriorityLevel priority;
  final OccurrenceFrequency frequency;
  final String category;
  final ToolSolution solution;

  String get toolName => solution.toolName;
}

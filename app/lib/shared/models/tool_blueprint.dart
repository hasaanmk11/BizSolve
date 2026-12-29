import 'enums.dart';

class BlueprintArchitectureLayer {
  const BlueprintArchitectureLayer({
    required this.layerName,
    required this.subtitle,
    required this.components,
    required this.accentHex,
  });

  final String layerName;
  final String subtitle;
  final List<String> components;
  final int accentHex;
}

class BlueprintRoadmapPhase {
  const BlueprintRoadmapPhase({
    required this.phase,
    required this.title,
    required this.duration,
    required this.deliverables,
  });

  final String phase;
  final String title;
  final String duration;
  final List<String> deliverables;
}

class ToolBlueprint {
  const ToolBlueprint({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.statusLabel,
    required this.complexity,
    required this.targetIndustries,
    required this.targetDepartments,
    required this.productOverview,
    required this.targetAudience,
    required this.userRoles,
    required this.functionalRequirements,
    required this.systemWorkflow,
    required this.dataRequirements,
    required this.apiIntegrations,
    required this.aiModelRequirements,
    required this.securityConsiderations,
    required this.architectureSummary,
    required this.architectureLayers,
    required this.techStack,
    required this.roadmap,
    required this.successMetricsToValidate,
    required this.accentHex,
    required this.relatedProblemIds,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String statusLabel;
  final ComplexityLevel complexity;
  final List<String> targetIndustries;
  final List<DepartmentType> targetDepartments;
  final String productOverview;
  final List<String> targetAudience;
  final List<Map<String, String>> userRoles;
  final List<String> functionalRequirements;
  final List<String> systemWorkflow;
  final List<String> dataRequirements;
  final List<String> apiIntegrations;
  final List<String> aiModelRequirements;
  final List<String> securityConsiderations;
  final String architectureSummary;
  final List<BlueprintArchitectureLayer> architectureLayers;
  final Map<String, List<String>> techStack;
  final List<BlueprintRoadmapPhase> roadmap;
  final List<String> successMetricsToValidate;
  final int accentHex;
  final List<String> relatedProblemIds;
}

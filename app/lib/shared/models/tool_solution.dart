import 'enums.dart';

class ToolSolution {
  const ToolSolution({
    required this.toolName,
    required this.tagline,
    required this.problemItSolves,
    required this.targetUsers,
    required this.mainObjective,
    required this.howItWorks,
    required this.keyFeatures,
    required this.requiredInputData,
    required this.processingLogic,
    required this.expectedOutput,
    required this.aiCapabilities,
    required this.thirdPartyIntegrations,
    required this.expectedBusinessImpact,
    required this.complexity,
    required this.suggestedTechStack,
    this.isAiPowered = true,
    this.relatedBlueprintId,
  });

  final String toolName;
  final String tagline;
  final String problemItSolves;
  final List<String> targetUsers;
  final String mainObjective;
  final List<String> howItWorks;
  final List<String> keyFeatures;
  final List<String> requiredInputData;
  final List<String> processingLogic;
  final List<String> expectedOutput;
  final String aiCapabilities;
  final List<String> thirdPartyIntegrations;
  final List<String> expectedBusinessImpact;
  final ComplexityLevel complexity;
  final List<String> suggestedTechStack;
  final bool isAiPowered;
  final String? relatedBlueprintId;
}

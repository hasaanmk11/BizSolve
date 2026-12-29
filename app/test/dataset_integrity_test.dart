import 'package:app/features/industries/data/industry_catalog.dart';
import 'package:app/features/industries/domain/industry_repository.dart';
import 'package:app/features/tool_blueprints/domain/blueprint_repository.dart';
import 'package:app/shared/models/enums.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BizSolve Dataset Integrity', () {
    final repo = IndustryRepository(industries: allIndustriesCatalog);
    final bpRepo = BlueprintRepository();

    test('contains exactly 10 unique industries', () {
      final industries = repo.getAll();
      expect(industries.length, 10);
      final ids = industries.map((i) => i.id).toSet();
      expect(ids.length, 10);
    });

    test('each industry has exactly 5 departments and 25 problems', () {
      for (final ind in repo.getAll()) {
        expect(ind.departments.length, 5, reason: '${ind.name} dept count');
        final deptTypes = ind.departments.map((d) => d.type).toSet();
        expect(deptTypes, DepartmentType.values.toSet(),
            reason: '${ind.name} missing dept type');
        for (final dept in ind.departments) {
          expect(dept.problems.length, 5,
              reason: '${ind.name} / ${dept.name} should have 5 problems');
        }
        expect(ind.problemCount, 25, reason: '${ind.name} total problems');
      }
    });

    test('contains exactly 250 unique problems with complete tool solutions', () {
      final problems = repo.getAllProblems();
      expect(problems.length, 250);

      final ids = <String>{};
      final titles = <String>{};

      for (final p in problems) {
        expect(ids.add(p.id), isTrue, reason: 'Duplicate problem ID: ${p.id}');
        expect(titles.add(p.title.trim().toLowerCase()), isTrue,
            reason: 'Duplicate problem title: ${p.title}');

        expect(p.summary.trim(), isNotEmpty, reason: '${p.id} summary');
        expect(p.detailedExplanation.trim(), isNotEmpty, reason: '${p.id} detail');
        expect(p.currentWorkflow.trim(), isNotEmpty, reason: '${p.id} workflow');
        expect(p.rootCause.trim(), isNotEmpty, reason: '${p.id} rootCause');
        expect(p.businessImpact.trim(), isNotEmpty, reason: '${p.id} impact');

        final s = p.solution;
        expect(s.toolName.trim(), isNotEmpty, reason: '${p.id} toolName');
        expect(s.tagline.trim(), isNotEmpty, reason: '${p.id} tagline');
        expect(s.problemItSolves.trim(), isNotEmpty, reason: '${p.id} problemItSolves');
        expect(s.targetUsers, isNotEmpty, reason: '${p.id} targetUsers');
        expect(s.mainObjective.trim(), isNotEmpty, reason: '${p.id} mainObjective');
        expect(s.howItWorks, isNotEmpty, reason: '${p.id} howItWorks');
        expect(s.keyFeatures, isNotEmpty, reason: '${p.id} keyFeatures');
        expect(s.requiredInputData, isNotEmpty, reason: '${p.id} inputData');
        expect(s.processingLogic, isNotEmpty, reason: '${p.id} processingLogic');
        expect(s.expectedOutput, isNotEmpty, reason: '${p.id} expectedOutput');
        expect(s.aiCapabilities.trim(), isNotEmpty, reason: '${p.id} aiCapabilities');
        expect(s.thirdPartyIntegrations, isNotEmpty, reason: '${p.id} integrations');
        expect(s.expectedBusinessImpact, isNotEmpty, reason: '${p.id} expectedImpact');
        expect(s.suggestedTechStack, isNotEmpty, reason: '${p.id} techStack');
      }
    });

    test('contains at least 5 valid tool blueprints and valid blueprint links', () {
      final blueprints = bpRepo.getAll();
      expect(blueprints.length, greaterThanOrEqualTo(5));
      final validBpIds = blueprints.map((b) => b.id).toSet();

      for (final p in repo.getAllProblems()) {
        final link = p.solution.relatedBlueprintId;
        if (link != null) {
          expect(validBpIds.contains(link), isTrue,
              reason: '${p.id} references unknown blueprint: $link');
        }
      }
    });

    test('dashboard stats match exact dataset counts', () {
      final stats = repo.computeStats();
      expect(stats.industryCount, 10);
      expect(stats.departmentCount, 50);
      expect(stats.problemCount, 250);
      expect(stats.solutionCount, 250);
    });
  });
}

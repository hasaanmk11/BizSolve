import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utilities/responsive.dart';
import '../../../shared/widgets/app_footer.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/priority_badge.dart';
import '../../industries/domain/industry_repository.dart';

class SolutionDetailPage extends StatelessWidget {
  const SolutionDetailPage({super.key, required this.problemId});

  final String problemId;

  @override
  Widget build(BuildContext context) {
    final problem = context.read<IndustryRepository>().getProblemById(problemId);
    final hPad = Responsive.horizontalPadding(context);

    if (problem == null) {
      return Padding(
        padding: EdgeInsets.all(hPad),
        child: EmptyState(
          title: 'Problem not found',
          message: 'Please choose a problem from the Problems & Solutions list.',
          actionLabel: 'Back to Problems',
          onAction: () => context.go(AppRoutes.problems),
        ),
      );
    }

    final sol = problem.solution;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(hPad, 28, hPad, 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 880),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back link
              Wrap(
                spacing: 12,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  InkWell(
                    onTap: () => context.go(AppRoutes.problems),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(LucideIcons.arrowLeft,
                              size: 16, color: AppColors.textMuted),
                          const SizedBox(width: 6),
                          Text(
                            'All Problems',
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text('·', style: textTheme.bodySmall),
                  InkWell(
                    onTap: () => context.go(
                      AppRoutes.industryDetail(problem.industryId),
                    ),
                    child: Text(
                      problem.industryName,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // 1. Problem title & context header
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  DepartmentTag(department: problem.department),
                  PriorityBadge(priority: problem.priority),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                problem.title,
                style: textTheme.displaySmall?.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),

              // 2. What is happening?
              _SimpleSectionCard(
                number: '1',
                title: 'What is happening?',
                icon: LucideIcons.info,
                accent: AppColors.primary,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(problem.detailedExplanation, style: textTheme.bodyLarge),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.bgPrimary,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.borderSubtle),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How teams handle this today',
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(problem.currentWorkflow,
                              style: textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 3. Why is it a problem?
              _SimpleSectionCard(
                number: '2',
                title: 'Why is it a problem?',
                icon: LucideIcons.helpCircle,
                accent: AppColors.primary,
                child: Text(problem.rootCause, style: textTheme.bodyLarge),
              ),
              const SizedBox(height: 16),

              // 4. Business impact
              _SimpleSectionCard(
                number: '3',
                title: 'Business impact',
                icon: LucideIcons.trendingDown,
                accent: AppColors.high,
                child: Text(problem.businessImpact, style: textTheme.bodyLarge),
              ),
              const SizedBox(height: 28),

              // 5. Proposed tool name (highlighted clearly)
              CleanCard(
                padding: const EdgeInsets.all(24),
                backgroundColor: AppColors.secondarySoft,
                borderColor: AppColors.secondary.withValues(alpha: 0.25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: AppColors.secondary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            LucideIcons.lightbulb,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Proposed Tool Concept',
                          style: textTheme.labelLarge?.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      sol.toolName,
                      style: textTheme.headlineLarge?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      sol.mainObjective,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Who uses it: ${sol.targetUsers.join(', ')}',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 6. How the tool works
              _SimpleSectionCard(
                number: '4',
                title: 'How the tool works',
                icon: LucideIcons.listOrdered,
                accent: AppColors.secondary,
                child: Column(
                  children: [
                    for (int i = 0; i < sol.howItWorks.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                            bottom: i == sol.howItWorks.length - 1 ? 0 : 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 26,
                              height: 26,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.secondarySoft,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${i + 1}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.secondary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  sol.howItWorks[i],
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 7. Main features
              _SimpleSectionCard(
                number: '5',
                title: 'Main features',
                icon: LucideIcons.checkSquare,
                accent: AppColors.primary,
                child: Column(
                  children: [
                    for (int i = 0; i < sol.keyFeatures.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                            bottom: i == sol.keyFeatures.length - 1 ? 0 : 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 4),
                              child: Icon(
                                LucideIcons.check,
                                size: 16,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                sol.keyFeatures[i],
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 8. Expected business benefits
              _SimpleSectionCard(
                number: '6',
                title: 'Expected business benefits',
                icon: LucideIcons.sparkles,
                accent: AppColors.success,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < sol.expectedBusinessImpact.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: i == sol.expectedBusinessImpact.length - 1
                              ? 0
                              : 10,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 4),
                              child: Icon(
                                LucideIcons.checkCircle2,
                                size: 16,
                                color: AppColors.success,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                sol.expectedBusinessImpact[i],
                                style: textTheme.bodyLarge?.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 12),
                    Text(
                      AppConstants.footerDisclaimer,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Optional collapsed technical details for interviewers
              CleanCard(
                padding: EdgeInsets.zero,
                child: Theme(
                  data: Theme.of(context).copyWith(
                    dividerColor: Colors.transparent,
                  ),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 6),
                    childrenPadding:
                        const EdgeInsets.fromLTRB(22, 0, 22, 22),
                    title: Text(
                      'Implementation notes (optional technical summary)',
                      style: textTheme.titleSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    children: [
                      const Divider(color: AppColors.borderSubtle),
                      const SizedBox(height: 12),
                      _TechRow('Input data', sol.requiredInputData.join(' • ')),
                      _TechRow(
                          'How data is processed', sol.processingLogic.join(' • ')),
                      _TechRow('Expected output', sol.expectedOutput.join(' • ')),
                      _TechRow('AI role', sol.aiCapabilities),
                      _TechRow(
                        'Integrations',
                        sol.thirdPartyIntegrations.join(', '),
                      ),
                      _TechRow(
                        'Build complexity',
                        sol.complexity.label,
                      ),
                      _TechRow(
                        'Suggested tech stack',
                        sol.suggestedTechStack.join(', '),
                      ),
                    ],
                  ),
                ),
              ),
              const AppFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

class _SimpleSectionCard extends StatelessWidget {
  const _SimpleSectionCard({
    required this.number,
    required this.title,
    required this.icon,
    required this.accent,
    required this.child,
  });

  final String number;
  final String title;
  final IconData icon;
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CleanCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 17, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _TechRow extends StatelessWidget {
  const _TechRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13.5,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

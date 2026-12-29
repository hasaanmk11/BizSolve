import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utilities/app_icons.dart';
import '../../../core/utilities/responsive.dart';
import '../../../shared/models/business_problem.dart';
import '../../../shared/models/department.dart';
import '../../../shared/widgets/app_footer.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/priority_badge.dart';
import '../domain/industry_repository.dart';

class IndustryDetailPage extends StatelessWidget {
  const IndustryDetailPage({super.key, required this.industryId});

  final String industryId;

  @override
  Widget build(BuildContext context) {
    final industry = context.read<IndustryRepository>().getById(industryId);
    final hPad = Responsive.horizontalPadding(context);

    if (industry == null) {
      return Padding(
        padding: EdgeInsets.all(hPad),
        child: EmptyState(
          title: 'Industry not found',
          message: 'Please choose an industry from the Industries page.',
          actionLabel: 'Back to Industries',
          onAction: () => context.go(AppRoutes.industries),
        ),
      );
    }

    final accent = AppIcons.colorForIndustry(industry.id);
    final softBg = accent == AppColors.secondary
        ? AppColors.secondarySoft
        : AppColors.primarySoft;
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(hPad, 28, hPad, 24),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back link / Breadcrumb
              InkWell(
                onTap: () => context.go(AppRoutes.industries),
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
                        'Back to Industries',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Industry Header Card
              CleanCard(
                padding: const EdgeInsets.all(26),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: softBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        AppIcons.forIndustry(industry.id),
                        color: accent,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            industry.name,
                            style: textTheme.displaySmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            industry.businessOverview,
                            style: textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 16,
                            runSpacing: 6,
                            children: [
                              Text(
                                '${industry.departmentCount} Departments',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${industry.problemCount} Problems & Proposed Solutions',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Departments & Problems',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'Click any problem below to read the full explanation and proposed software solution.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              for (final dept in industry.departments) ...[
                _DepartmentBlock(department: dept),
                const SizedBox(height: 22),
              ],
              const AppFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

class _DepartmentBlock extends StatelessWidget {
  const _DepartmentBlock({required this.department});

  final DepartmentSection department;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = AppIcons.colorForDepartment(department.type);

    return CleanCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  AppIcons.forDepartment(department.type),
                  color: color,
                  size: 19,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(department.name, style: textTheme.titleLarge),
                    Text(
                      '${department.problems.length} problems',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (int i = 0; i < department.problems.length; i++) ...[
            if (i > 0) const Divider(color: AppColors.borderSubtle, height: 1),
            _ProblemRow(problem: department.problems[i], index: i + 1),
          ],
        ],
      ),
    );
  }
}

class _ProblemRow extends StatelessWidget {
  const _ProblemRow({required this.problem, required this.index});

  final BusinessProblem problem;
  final int index;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isMobile = Responsive.isMobile(context);

    return InkWell(
      onTap: () => context.go(AppRoutes.problemDetail(problem.id)),
      borderRadius: BorderRadius.circular(10),
      hoverColor: AppColors.bgPrimary,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Flex(
          direction: isMobile ? Axis.vertical : Axis.horizontal,
          crossAxisAlignment:
              isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: isMobile ? 0 : 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$index. ${problem.title}',
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    problem.summary,
                    style: textTheme.bodyMedium?.copyWith(fontSize: 13.5),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        LucideIcons.lightbulb,
                        size: 13.5,
                        color: AppColors.secondary,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'Proposed tool: ${problem.toolName}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: isMobile ? 0 : 16, height: isMobile ? 10 : 0),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PriorityBadge(priority: problem.priority),
                const SizedBox(width: 8),
                const Icon(
                  LucideIcons.chevronRight,
                  size: 17,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

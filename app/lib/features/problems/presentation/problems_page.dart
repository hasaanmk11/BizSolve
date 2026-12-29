import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utilities/responsive.dart';
import '../../../shared/models/business_problem.dart';
import '../../../shared/models/enums.dart';
import '../../../shared/widgets/app_footer.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/priority_badge.dart';
import '../../../shared/widgets/section_header.dart';
import '../../industries/domain/industry_repository.dart';
import '../domain/problem_repository.dart';
import 'cubit/problems_cubit.dart';

class ProblemsPage extends StatelessWidget {
  const ProblemsPage({
    super.key,
    this.initialIndustryId,
    this.initialDepartmentId,
    this.initialQuery,
  });

  final String? initialIndustryId;
  final String? initialDepartmentId;
  final String? initialQuery;

  @override
  Widget build(BuildContext context) {
    final repo = context.read<IndustryRepository>();
    return BlocProvider(
      create: (_) => ProblemsCubit(
        ProblemRepository(repo),
        totalDatasetCount: repo.getAllProblems().length,
        initialQuery: initialQuery ?? '',
        initialIndustryId: initialIndustryId,
        initialDepartment: initialDepartmentId != null
            ? DepartmentType.fromId(initialDepartmentId!)
            : null,
      ),
      child: const _ProblemsView(),
    );
  }
}

class _ProblemsView extends StatelessWidget {
  const _ProblemsView();

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final industries = context.read<IndustryRepository>().getAll();
    final columns =
        Responsive.gridColumns(context, desktop: 2, tablet: 2, mobile: 1);

    return BlocBuilder<ProblemsCubit, ProblemsState>(
      builder: (context, state) {
        final cubit = context.read<ProblemsCubit>();
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(hPad, 32, hPad, 24),
          child: Center(
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Problems & Solutions',
                    subtitle:
                        'Browse all 250 real-world business problems and click any card to view its practical tool solution.',
                  ),
                  const SizedBox(height: 22),
                  // Clean, simple filter row
                  CleanCard(
                    padding: const EdgeInsets.all(16),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(
                              minWidth: 230, maxWidth: 360),
                          child: TextField(
                            onChanged: cubit.updateQuery,
                            decoration: const InputDecoration(
                              hintText: 'Search problems or tool names...',
                              prefixIcon: Icon(LucideIcons.search, size: 17),
                              isDense: true,
                            ),
                          ),
                        ),
                        _SimpleDropdown<String?>(
                          value: state.industryId,
                          hint: 'All Industries',
                          items: [
                            const DropdownMenuItem<String?>(
                              value: null,
                              child: Text('All Industries'),
                            ),
                            for (final ind in industries)
                              DropdownMenuItem<String?>(
                                value: ind.id,
                                child: Text(ind.name),
                              ),
                          ],
                          onChanged: cubit.selectIndustry,
                        ),
                        _SimpleDropdown<DepartmentType?>(
                          value: state.department,
                          hint: 'All Departments',
                          items: [
                            const DropdownMenuItem<DepartmentType?>(
                              value: null,
                              child: Text('All Departments'),
                            ),
                            for (final d in DepartmentType.values)
                              DropdownMenuItem<DepartmentType?>(
                                value: d,
                                child: Text(d.label),
                              ),
                          ],
                          onChanged: cubit.selectDepartment,
                        ),
                        if (state.hasActiveFilters)
                          TextButton.icon(
                            onPressed: cubit.clearAll,
                            icon: const Icon(LucideIcons.x, size: 15),
                            label: const Text('Clear'),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.primary,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Showing ${state.problems.length} of ${state.totalDatasetCount} problems',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: 16),
                  if (state.problems.isEmpty)
                    EmptyState(
                      title: 'No matching problems',
                      message:
                          'Try clearing the search or choosing a different industry or department.',
                      actionLabel: 'Reset filters',
                      onAction: cubit.clearAll,
                    )
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        const spacing = 16.0;
                        final itemW =
                            (constraints.maxWidth - spacing * (columns - 1)) /
                                columns;
                        return Wrap(
                          spacing: spacing,
                          runSpacing: spacing,
                          children: [
                            for (final problem in state.problems)
                              SizedBox(
                                width: itemW,
                                child: _ProblemCard(problem: problem),
                              ),
                          ],
                        );
                      },
                    ),
                  const AppFooter(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SimpleDropdown<T> extends StatelessWidget {
  const _SimpleDropdown({
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  final T value;
  final String hint;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.borderSubtle),
        ),
        child: DropdownButton<T>(
          value: value,
          dropdownColor: AppColors.bgCard,
          hint: Text(
            hint,
            style: const TextStyle(
              fontSize: 13.5,
              color: AppColors.textSecondary,
            ),
          ),
          style: const TextStyle(
            fontSize: 13.5,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _ProblemCard extends StatelessWidget {
  const _ProblemCard({required this.problem});

  final BusinessProblem problem;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CleanCard(
      padding: const EdgeInsets.all(20),
      enableHover: true,
      onTap: () => context.go(AppRoutes.problemDetail(problem.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              DepartmentTag(department: problem.department),
              Text(
                problem.industryName,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            problem.title,
            style: textTheme.titleLarge?.copyWith(
              color: AppColors.textPrimary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 44,
            child: Text(
              problem.summary,
              style: textTheme.bodyMedium?.copyWith(fontSize: 13.5),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 14),
          const Divider(color: AppColors.borderSubtle),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                LucideIcons.lightbulb,
                size: 14,
                color: AppColors.secondary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  problem.toolName,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                LucideIcons.arrowRight,
                size: 15,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

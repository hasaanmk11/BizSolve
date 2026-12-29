import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utilities/app_icons.dart';
import '../../../core/utilities/responsive.dart';
import '../../../shared/models/industry.dart';
import '../../../shared/widgets/app_footer.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../domain/industry_repository.dart';
import 'cubit/industries_cubit.dart';

class IndustriesPage extends StatelessWidget {
  const IndustriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) => IndustriesCubit(ctx.read<IndustryRepository>()),
      child: const _IndustriesView(),
    );
  }
}

class _IndustriesView extends StatelessWidget {
  const _IndustriesView();

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final columns =
        Responsive.gridColumns(context, desktop: 3, tablet: 2, mobile: 1);
    final disableMotion = MediaQuery.disableAnimationsOf(context);

    return BlocBuilder<IndustriesCubit, IndustriesState>(
      builder: (context, state) {
        final cubit = context.read<IndustriesCubit>();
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
                    title: 'Industries',
                    subtitle:
                        'Choose any of the 10 industries below to view its 5 departments and 25 real-world problems.',
                  ),
                  const SizedBox(height: 22),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: TextField(
                      onChanged: cubit.updateQuery,
                      decoration: const InputDecoration(
                        hintText: 'Search industries...',
                        prefixIcon: Icon(LucideIcons.search, size: 17),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  if (state.filteredIndustries.isEmpty)
                    EmptyState(
                      title: 'No industries found',
                      message: 'Try a different search word.',
                      actionLabel: 'Clear search',
                      onAction: cubit.reset,
                    )
                  else
                    LayoutBuilder(
                      builder: (context, constraints) {
                        const spacing = 18.0;
                        final itemW =
                            (constraints.maxWidth - spacing * (columns - 1)) /
                                columns;
                        return Wrap(
                          spacing: spacing,
                          runSpacing: spacing,
                          children: [
                            for (int i = 0;
                                i < state.filteredIndustries.length;
                                i++)
                              SizedBox(
                                width: itemW,
                                child: Builder(
                                  builder: (context) {
                                    final card = _IndustryCard(
                                      industry: state.filteredIndustries[i],
                                    );
                                    if (disableMotion) return card;
                                    return card
                                        .animate(delay: (i * 25).ms)
                                        .fadeIn(duration: 240.ms);
                                  },
                                ),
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

class _IndustryCard extends StatelessWidget {
  const _IndustryCard({required this.industry});

  final Industry industry;

  @override
  Widget build(BuildContext context) {
    final accent = AppIcons.colorForIndustry(industry.id);
    final softBg = accent == AppColors.secondary
        ? AppColors.secondarySoft
        : AppColors.primarySoft;
    final textTheme = Theme.of(context).textTheme;

    return CleanCard(
      padding: const EdgeInsets.all(22),
      enableHover: true,
      onTap: () => context.go(AppRoutes.industryDetail(industry.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: softBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              AppIcons.forIndustry(industry.id),
              color: accent,
              size: 22,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            industry.name,
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 46,
            child: Text(
              industry.description,
              style: textTheme.bodyMedium?.copyWith(
                fontSize: 13.5,
                height: 1.5,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: AppColors.borderSubtle),
          const SizedBox(height: 14),
          Wrap(
            spacing: 14,
            runSpacing: 6,
            children: [
              Text(
                '${industry.departmentCount} Departments',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '${industry.problemCount} Problems',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () =>
                  context.go(AppRoutes.industryDetail(industry.id)),
              style: OutlinedButton.styleFrom(
                foregroundColor: accent,
                side: BorderSide(color: accent.withValues(alpha: 0.35)),
                padding: const EdgeInsets.symmetric(vertical: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'View Details',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

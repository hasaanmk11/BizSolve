import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utilities/responsive.dart';
import '../../../shared/widgets/app_footer.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../industries/domain/industry_repository.dart';
import '../logic/dashboard_cubit.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) => DashboardCubit(ctx.read<IndustryRepository>()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final isMobile = Responsive.isMobile(context);
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        final stats = state.stats;
        final statColumns =
            Responsive.gridColumns(context, desktop: 4, tablet: 2, mobile: 1);

        final statItems = [
          (
            value: '${stats.industryCount}',
            label: 'Industries',
            color: AppColors.primary,
            softBg: AppColors.primarySoft,
            icon: LucideIcons.building2,
          ),
          (
            value: '${stats.departmentCount}',
            label: 'Departments',
            color: AppColors.secondary,
            softBg: AppColors.secondarySoft,
            icon: LucideIcons.layoutGrid,
          ),
          (
            value: '${stats.problemCount}',
            label: 'Problems',
            color: AppColors.primary,
            softBg: AppColors.primarySoft,
            icon: LucideIcons.clipboardList,
          ),
          (
            value: '${stats.solutionCount}',
            label: 'Proposed Solutions',
            color: AppColors.secondary,
            softBg: AppColors.secondarySoft,
            icon: LucideIcons.lightbulb,
          ),
        ];

        Widget hero = Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 52,
            vertical: isMobile ? 40 : 68,
          ),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.borderSubtle),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F172A).withValues(alpha: 0.03),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 740),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Understanding Business Problems. Designing Practical Technology Solutions.',
                    textAlign: TextAlign.center,
                    style: (isMobile
                            ? textTheme.displaySmall
                            : textTheme.displayLarge)
                        ?.copyWith(color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Explore real-world challenges across 10 industries and discover practical software solutions.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge?.copyWith(
                      fontSize: isMobile ? 15.5 : 17.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 30),
                  _PrimaryButton(
                    label: 'Explore Industries',
                    onPressed: () => context.go(AppRoutes.industries),
                  ),
                ],
              ),
            ),
          ),
        );

        if (!disableMotion) {
          hero = hero.animate().fadeIn(duration: 320.ms);
        }

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(hPad, 32, hPad, 24),
          child: Center(
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  hero,
                  const SizedBox(height: 28),
                  // 4 Simple Statistics
                  LayoutBuilder(
                    builder: (context, constraints) {
                      const spacing = 16.0;
                      final itemW = (constraints.maxWidth -
                              spacing * (statColumns - 1)) /
                          statColumns;
                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final s in statItems)
                            SizedBox(
                              width: itemW,
                              child: CleanCard(
                                padding: const EdgeInsets.all(22),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: s.softBg,
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      child: Icon(
                                        s.icon,
                                        size: 21,
                                        color: s.color,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            s.value,
                                            style: textTheme.headlineLarge
                                                ?.copyWith(
                                              fontSize: 28,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textPrimary,
                                              height: 1.1,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            s.label,
                                            style: textTheme.bodySmall?.copyWith(
                                              color: AppColors.textSecondary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 44),
                  // Simple explanation of structure
                  Text(
                    'How this research is organized',
                    style: textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Everything is structured in three simple layers so anyone can browse quickly.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 18),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = Responsive.gridColumns(
                        context,
                        desktop: 3,
                        tablet: 2,
                        mobile: 1,
                      );
                      const spacing = 16.0;
                      final itemW =
                          (constraints.maxWidth - spacing * (cols - 1)) / cols;
                      final steps = [
                        (
                          '1',
                          '10 Business Industries',
                          'From Education and Healthcare to Real Estate, Retail, Logistics, and Banking.',
                          AppColors.primary,
                          AppColors.primarySoft,
                        ),
                        (
                          '2',
                          '5 Departments Each',
                          'Human Resources, Sales, Marketing, Operations, and Finance in every industry.',
                          AppColors.secondary,
                          AppColors.secondarySoft,
                        ),
                        (
                          '3',
                          '5 Problems & Solutions Each',
                          'Clear explanations of what happens, why it matters, and a practical tool idea to solve it.',
                          AppColors.primary,
                          AppColors.primarySoft,
                        ),
                      ];

                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final step in steps)
                            SizedBox(
                              width: itemW,
                              child: CleanCard(
                                padding: const EdgeInsets.all(22),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 30,
                                      height: 30,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: step.$5,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        step.$1,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: step.$4,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    Text(
                                      step.$2,
                                      style: textTheme.titleLarge,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      step.$3,
                                      style: textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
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

class _PrimaryButton extends StatefulWidget {
  const _PrimaryButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _hovered.value = true,
      onExit: (_) => _hovered.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: _hovered,
        builder: (context, hovered, _) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            transform: hovered
                ? Matrix4.translationValues(0, -1, 0)
                : Matrix4.identity(),
            child: ElevatedButton.icon(
              onPressed: widget.onPressed,
              icon: const Icon(LucideIcons.arrowRight, size: 17),
              iconAlignment: IconAlignment.end,
              label: Text(widget.label),
              style: ElevatedButton.styleFrom(
                backgroundColor: hovered
                    ? const Color(0xFF1D4ED8)
                    : AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

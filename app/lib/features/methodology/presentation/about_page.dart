import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utilities/responsive.dart';
import '../../../shared/widgets/app_footer.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/section_header.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final textTheme = Theme.of(context).textTheme;

    const steps = [
      ('1. Identify industries', 'Selected 10 major industries covering everyday consumer and business operations.'),
      ('2. Map departments', 'Examined the same 5 core departments in every industry: HR, Sales, Marketing, Operations, and Finance.'),
      ('3. List real problems', 'Documented 5 specific, recurring operational problems per department (250 unique problems in total).'),
      ('4. Explain why they happen', 'Described how teams currently work, the root cause behind each bottleneck, and its impact on the business.'),
      ('5. Propose practical tools', 'Designed a clear, understandable software or AI tool concept for every single problem.'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(hPad, 32, hPad, 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 880),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'About BizSolve',
                subtitle:
                    'A simple, structured research guide connecting everyday business challenges with practical software solutions.',
              ),
              const SizedBox(height: 24),
              CleanCard(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('What is this project?', style: textTheme.headlineSmall),
                    const SizedBox(height: 10),
                    Text(
                      'BizSolve helps anyone—with or without a technical background—understand common operational problems across 10 industries, 5 departments per industry, and 250 unique scenarios. Every problem comes with a plain-language software or AI tool concept explaining how it works and what benefits it could bring.',
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => context.go(AppRoutes.industries),
                          icon: const Icon(LucideIcons.arrowRight, size: 16),
                          iconAlignment: IconAlignment.end,
                          label: const Text('Explore Industries'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => context.go(AppRoutes.problems),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textPrimary,
                            side: const BorderSide(color: AppColors.borderStrong),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text('Browse All Problems'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              CleanCard(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('How the research was organized',
                        style: textTheme.headlineSmall),
                    const SizedBox(height: 16),
                    for (int i = 0; i < steps.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                            bottom: i == steps.length - 1 ? 0 : 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              steps[i].$1,
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(steps[i].$2, style: textTheme.bodyMedium),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              CleanCard(
                padding: const EdgeInsets.all(22),
                backgroundColor: AppColors.primarySoft,
                borderColor: AppColors.primary.withValues(alpha: 0.2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(LucideIcons.info,
                        size: 20, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Important note',
                            style: textTheme.titleSmall?.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${AppConstants.footerDisclaimer} This platform does not present invented customer interviews or unverified business statistics.',
                            style: textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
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

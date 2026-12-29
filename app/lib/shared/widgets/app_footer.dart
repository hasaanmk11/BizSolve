import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utilities/responsive.dart';
import 'biz_solve_logo.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    final links = Wrap(
      spacing: 20,
      runSpacing: 8,
      children: const [
        _FooterLink(label: 'Home', route: AppRoutes.home),
        _FooterLink(label: 'Industries', route: AppRoutes.industries),
        _FooterLink(label: 'Problems & Solutions', route: AppRoutes.problems),
        _FooterLink(label: 'About', route: AppRoutes.about),
      ],
    );

    return Container(
      margin: const EdgeInsets.only(top: 56),
      padding: const EdgeInsets.symmetric(vertical: 28),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.borderSubtle),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile) ...[
            const BizSolveLogo(size: 26),
            const SizedBox(height: 14),
            links,
          ] else
            Row(
              children: [
                const BizSolveLogo(size: 26),
                const Spacer(),
                links,
              ],
            ),
          const SizedBox(height: 16),
          Text(
            AppConstants.footerDisclaimer,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.route});

  final String label;
  final String route;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.go(route),
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utilities/responsive.dart';
import 'biz_solve_logo.dart';

class _TopNavItem {
  const _TopNavItem({required this.label, required this.route});

  final String label;
  final String route;
}

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const _items = [
    _TopNavItem(label: 'Home', route: AppRoutes.home),
    _TopNavItem(label: 'Industries', route: AppRoutes.industries),
    _TopNavItem(label: 'Problems & Solutions', route: AppRoutes.problems),
    _TopNavItem(label: 'About', route: AppRoutes.about),
  ];

  bool _isActive(String location, String route) {
    if (route == AppRoutes.home) {
      return location == '/' || location.isEmpty;
    }
    if (route == AppRoutes.problems) {
      return location.startsWith('/problems') ||
          location.startsWith('/solutions');
    }
    return location.startsWith(route);
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      drawer: isMobile
          ? Drawer(
              backgroundColor: AppColors.bgCard,
              width: 264,
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          context.go(AppRoutes.home);
                        },
                        child: const BizSolveLogo(size: 30),
                      ),
                    ),
                    const Divider(color: AppColors.borderSubtle, height: 1),
                    const SizedBox(height: 12),
                    for (final item in _items)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 3),
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          selected: _isActive(location, item.route),
                          selectedTileColor: AppColors.primarySoft,
                          title: Text(
                            item.label,
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: _isActive(location, item.route)
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: _isActive(location, item.route)
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                            ),
                          ),
                          onTap: () {
                            Navigator.of(context).pop();
                            context.go(item.route);
                          },
                        ),
                      ),
                  ],
                ),
              ),
            )
          : null,
      body: Column(
        children: [
          Container(
            height: AppConstants.topBarHeight,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.bgCard,
              border: Border(
                bottom: BorderSide(color: AppColors.borderSubtle),
              ),
            ),
            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Responsive.horizontalPadding(context),
                  ),
                  child: Row(
                    children: [
                      if (isMobile) ...[
                        Builder(
                          builder: (ctx) => IconButton(
                            icon: const Icon(LucideIcons.menu, size: 20),
                            color: AppColors.textPrimary,
                            tooltip: 'Open menu',
                            onPressed: () => Scaffold.of(ctx).openDrawer(),
                          ),
                        ),
                        const SizedBox(width: 4),
                      ],
                      InkWell(
                        onTap: () => context.go(AppRoutes.home),
                        borderRadius: BorderRadius.circular(8),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 4),
                          child: BizSolveLogo(size: 30),
                        ),
                      ),
                      const Spacer(),
                      if (!isMobile)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final item in _items) ...[
                              _NavLink(
                                label: item.label,
                                active: _isActive(location, item.route),
                                onTap: () => context.go(item.route),
                              ),
                              const SizedBox(width: 6),
                            ],
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      hoverColor: AppColors.bgSecondary,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            color: active ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

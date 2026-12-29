import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/dashboard/presentation/dashboard_page.dart';
import '../../features/industries/presentation/industries_page.dart';
import '../../features/industries/presentation/industry_detail_page.dart';
import '../../features/methodology/presentation/about_page.dart';
import '../../features/problems/presentation/problems_page.dart';
import '../../features/solutions/presentation/solution_detail_page.dart';
import '../../shared/widgets/app_shell.dart';
import 'app_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) => _fadePage(
            state: state,
            child: const DashboardPage(),
          ),
        ),
        GoRoute(
          path: AppRoutes.industries,
          pageBuilder: (context, state) => _fadePage(
            state: state,
            child: const IndustriesPage(),
          ),
        ),
        GoRoute(
          path: '/industries/:industryId',
          pageBuilder: (context, state) => _fadePage(
            state: state,
            child: IndustryDetailPage(
              industryId: state.pathParameters['industryId'] ?? '',
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.problems,
          pageBuilder: (context, state) => _fadePage(
            state: state,
            child: ProblemsPage(
              initialIndustryId: state.uri.queryParameters['industry'],
              initialDepartmentId: state.uri.queryParameters['dept'],
              initialQuery: state.uri.queryParameters['q'],
            ),
          ),
        ),
        GoRoute(
          path: '/problems/:problemId',
          pageBuilder: (context, state) => _fadePage(
            state: state,
            child: SolutionDetailPage(
              problemId: state.pathParameters['problemId'] ?? '',
            ),
          ),
        ),
        GoRoute(
          path: '/solutions/:problemId',
          pageBuilder: (context, state) => _fadePage(
            state: state,
            child: SolutionDetailPage(
              problemId: state.pathParameters['problemId'] ?? '',
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.about,
          pageBuilder: (context, state) => _fadePage(
            state: state,
            child: const AboutPage(),
          ),
        ),
        // Graceful redirects for any previous bookmarks
        GoRoute(
          path: '/solutions',
          redirect: (_, _) => AppRoutes.problems,
        ),
        GoRoute(
          path: '/departments',
          redirect: (_, state) {
            final dept = state.uri.queryParameters['dept'];
            return dept != null
                ? AppRoutes.problemsWithFilter(departmentId: dept)
                : AppRoutes.problems;
          },
        ),
        GoRoute(
          path: '/blueprints',
          redirect: (_, _) => AppRoutes.problems,
        ),
        GoRoute(
          path: '/methodology',
          redirect: (_, _) => AppRoutes.about,
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => AppShell(
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Page not found',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.home),
            child: const Text('Go Home'),
          ),
        ],
      ),
    ),
  ),
);

CustomTransitionPage<void> _fadePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: const Duration(milliseconds: 180),
    reverseTransitionDuration: const Duration(milliseconds: 140),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if (MediaQuery.disableAnimationsOf(context)) return child;
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
  );
}

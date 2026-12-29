import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/industries/domain/industry_repository.dart';

class BizSolveApp extends StatelessWidget {
  const BizSolveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<IndustryRepository>(
      create: (_) => IndustryRepository(),
      child: MaterialApp.router(
        title: '${AppConstants.appName} — ${AppConstants.appTagline}',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
      ),
    );
  }
}

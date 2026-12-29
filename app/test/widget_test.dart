import 'package:app/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('BizSolve simplified UI renders cleanly on Desktop, Tablet, and Mobile',
      (WidgetTester tester) async {
    final viewSizes = [
      const Size(1440, 900),
      const Size(820, 1180),
      const Size(390, 844),
    ];

    for (final size in viewSizes) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: BizSolveApp(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 250));

      expect(
        find.text(
          'Understanding Business Problems. Designing Practical Technology Solutions.',
        ),
        findsOneWidget,
        reason: 'Missing headline at $size',
      );
      expect(
        find.text('Explore Industries'),
        findsOneWidget,
        reason: 'Missing Explore Industries button at $size',
      );
      expect(find.text('10'), findsOneWidget, reason: 'Missing 10 stat at $size');
      expect(find.text('50'), findsOneWidget, reason: 'Missing 50 stat at $size');
      expect(find.text('250'), findsNWidgets(2),
          reason: 'Missing 250 stats at $size');
    }

    // Verify navigation to Industries -> Industry Detail -> Problem Detail
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: BizSolveApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore Industries'));
    await tester.pumpAndSettle();
    expect(find.text('Education'), findsOneWidget);
    expect(find.text('Real Estate'), findsOneWidget);

    await tester.tap(find.text('Education'));
    await tester.pumpAndSettle();
    expect(find.text('Human Resources'), findsOneWidget);
    expect(find.text('Sales'), findsOneWidget);
    expect(find.text('Marketing'), findsOneWidget);
    expect(find.text('Operations'), findsOneWidget);
    expect(find.text('Finance'), findsOneWidget);

    // Open a problem detail page and verify plain-language sections
    await tester.tap(find.textContaining('Proposed tool:').first);
    await tester.pumpAndSettle();
    expect(find.text('What is happening?'), findsOneWidget);
    expect(find.text('Why is it a problem?'), findsOneWidget);
    expect(find.text('Business impact'), findsOneWidget);
    expect(find.text('How the tool works'), findsOneWidget);
    expect(find.text('Main features'), findsOneWidget);
    expect(find.text('Expected business benefits'), findsOneWidget);

    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/widgets/page_loader.dart';

// not pumpAndSettle : the spinner never stops
// a new page is hidden for its first frame , so two pumps
Future<void> settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  // a pushed page with an app bar back button
  Future<void> openPage(WidgetTester tester, {required bool loading}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => PageLoader(
                  loading: loading,
                  child: Scaffold(
                    appBar: AppBar(title: const Text("Page")),
                    body: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
            child: const Text("Open"),
          ),
        ),
      ),
    );
    await tester.tap(find.text("Open"));
    await settle(tester);
  }

  testWidgets('while loading the app bar back button can not be pressed', (
    tester,
  ) async {
    await openPage(tester, loading: true);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.tap(find.byType(BackButton), warnIfMissed: false);
    await settle(tester);
    expect(find.text("Page"), findsOneWidget);
  });

  testWidgets('while loading system back does nothing', (tester) async {
    await openPage(tester, loading: true);

    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.text("Page"), findsOneWidget);
  });

  testWidgets('when not loading the page works and can go back', (
    tester,
  ) async {
    await openPage(tester, loading: false);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.tap(find.byType(BackButton));
    await settle(tester);
    expect(find.text("Page"), findsNothing);
  });
}

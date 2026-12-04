import 'package:flutter_test/flutter_test.dart';
import 'package:explorelk/main.dart';

void main() {
  testWidgets('Bottom navigation switches between Explore and My Places', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Explore tab is shown by default.
    expect(find.text('ExploreLK'), findsOneWidget);
    expect(find.text('Preview Destination Details'), findsOneWidget);

    // Switch to My Places.
    await tester.tap(find.text('My Places'));
    await tester.pumpAndSettle();

    expect(find.text('Preview Add Place'), findsOneWidget);
    expect(find.text('Preview Travel Summary'), findsOneWidget);

    // Switch back to Explore.
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Preview Destination Details'), findsOneWidget);
  });

  testWidgets('Secondary preview routes open and return', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Test Destination Details.
    await tester.tap(find.text('Preview Destination Details'));
    await tester.pumpAndSettle();
    expect(
      find.text('Destination Details\n(Foundation Placeholder)'),
      findsOneWidget,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Preview Destination Details'), findsOneWidget);

    // Test Add Place.
    await tester.tap(find.text('My Places'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Preview Add Place'));
    await tester.pumpAndSettle();
    expect(
      find.text('Add / Edit Place\n(Foundation Placeholder)'),
      findsOneWidget,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Test Travel Summary.
    await tester.tap(find.text('Preview Travel Summary'));
    await tester.pumpAndSettle();
    expect(
      find.text('Travel Summary\n(Foundation Placeholder)'),
      findsOneWidget,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Preview Travel Summary'), findsOneWidget);
  });
}
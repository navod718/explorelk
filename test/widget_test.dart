import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:explorelk/data/destinations_data.dart';
import 'package:explorelk/main.dart';

void main() {
  testWidgets('Default Explore screen displays destination catalogue', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('ExploreLK'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, 'All'), findsOneWidget);
    expect(find.text('Sigiriya'), findsOneWidget);
    expect(find.text('Nine Arch Bridge'), findsOneWidget);
  });

  testWidgets('Case-insensitive search filters destinations', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'sigiriya');
    await tester.pump();

    expect(find.text('Sigiriya'), findsOneWidget);
    expect(find.text('Galle Fort'), findsNothing);
  });

  testWidgets('Category filtering and combined search with empty state work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Filter by Heritage category.
    await tester.tap(find.widgetWithText(ChoiceChip, 'Heritage'));
    await tester.pump();

    expect(find.text('Sigiriya'), findsOneWidget);
    expect(find.text('Galle Fort'), findsOneWidget);
    expect(find.text('Mirissa Beach'), findsNothing);

    // Search within the Heritage category.
    await tester.enterText(find.byType(TextField), 'galle');
    await tester.pump();

    expect(find.text('Galle Fort'), findsOneWidget);
    expect(find.text('Sigiriya'), findsNothing);

    // Check the empty-result message.
    await tester.enterText(find.byType(TextField), 'mirissa');
    await tester.pump();

    expect(find.text('No destinations found'), findsOneWidget);
  });

  testWidgets('Destination Details opens and returns to Explore', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Sigiriya'));
    await tester.pumpAndSettle();

    expect(find.text('Sigiriya'), findsWidgets);
    expect(find.text(sriLankaDestinations.first.description), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Sigiriya'), findsOneWidget);
  });

  testWidgets('Bottom navigation and My Places preview routes work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Switch to My Places.
    await tester.tap(find.text('My Places'));
    await tester.pumpAndSettle();

    expect(find.text('Preview Add Place'), findsOneWidget);
    expect(find.text('Preview Travel Summary'), findsOneWidget);

    // Test Add Place navigation.
    await tester.tap(find.text('Preview Add Place'));
    await tester.pumpAndSettle();
    expect(
      find.text('Add / Edit Place\n(Foundation Placeholder)'),
      findsOneWidget,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Test Travel Summary navigation.
    await tester.tap(find.text('Preview Travel Summary'));
    await tester.pumpAndSettle();
    expect(
      find.text('Travel Summary\n(Foundation Placeholder)'),
      findsOneWidget,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();

    // Return to Explore.
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);
  });
}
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

    await tester.tap(find.widgetWithText(ChoiceChip, 'Heritage'));
    await tester.pump();

    expect(find.text('Sigiriya'), findsOneWidget);
    expect(find.text('Galle Fort'), findsOneWidget);
    expect(find.text('Mirissa Beach'), findsNothing);

    await tester.enterText(find.byType(TextField), 'galle');
    await tester.pump();

    expect(find.text('Galle Fort'), findsOneWidget);
    expect(find.text('Sigiriya'), findsNothing);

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

  testWidgets('My Places empty state and Travel Summary route work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('My Places'));
    await tester.pumpAndSettle();

    expect(
      find.text('No saved places yet.\nTap Add Place to create one.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Travel Summary'));
    await tester.pumpAndSettle();

    expect(
      find.text('Travel Summary\n(Foundation Placeholder)'),
      findsOneWidget,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Add Place'), findsOneWidget);
  });

  testWidgets('AddEditPlaceScreen validates required fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('My Places'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Place'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Save Place'));
    await tester.tap(find.text('Save Place'));
    await tester.pump();

    expect(find.text('Please enter a place name'), findsOneWidget);
    expect(find.text('Please enter a location'), findsOneWidget);
  });

  testWidgets('Adding, editing, toggling visited, and deleting a place work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('My Places'));
    await tester.pumpAndSettle();

    // Add a place.
    await tester.tap(find.text('Add Place'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Ella Rock');
    await tester.enterText(find.byType(TextFormField).at(1), 'Ella');

    await tester.ensureVisible(find.text('Save Place'));
    await tester.tap(find.text('Save Place'));
    await tester.pumpAndSettle();

    expect(find.text('Ella Rock'), findsOneWidget);

    // Edit the place.
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Edit Place'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'Ella Rock Updated',
    );

    await tester.ensureVisible(find.text('Save Place'));
    await tester.tap(find.text('Save Place'));
    await tester.pumpAndSettle();

    expect(find.text('Ella Rock Updated'), findsOneWidget);

    // Toggle visited status.
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);

    // Cancel deletion.
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Ella Rock Updated'), findsOneWidget);

    // Confirm deletion.
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Ella Rock Updated'), findsNothing);
    expect(
      find.text('No saved places yet.\nTap Add Place to create one.'),
      findsOneWidget,
    );
  });

  testWidgets('Saving from Destination Details prevents duplicates', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Sigiriya'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Save Place'));
    await tester.tap(find.text('Save Place'));
    await tester.pumpAndSettle();

    expect(find.text('Saved'), findsOneWidget);
    expect(
      find.byWidgetPredicate((w) => w is ElevatedButton && w.onPressed == null),
      findsOneWidget,
    );

    // Confirm the destination remains saved.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sigiriya'));
    await tester.pumpAndSettle();

    expect(find.text('Saved'), findsOneWidget);

    // Confirm only one record appears in My Places.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Places'));
    await tester.pumpAndSettle();

    expect(find.text('Sigiriya'), findsOneWidget);
  });
}
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_hw/app.dart';

void main() {
  testWidgets('App renders the home page and main navigation', (tester) async {
    await tester.pumpWidget(const TravelExplorerApp());

    expect(find.text('Explore Bangladesh'), findsOneWidget);
    expect(find.text('Quick categories'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);

    // Open the drawer and jump to the Local Food Guide tab.
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('Local Food Guide'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Local Food Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Must-try local dishes'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('All pages, details route and back navigation work', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const TravelExplorerApp());
    await tester.pumpAndSettle();

    // Visit every bottom-navigation tab.
    for (final entry in [
      ('Explore', 'Popular places'),
      ('Stays', 'Where to stay'),
      ('Food', 'Must-try local dishes'),
      ('Tips', 'Travel with confidence'),
    ]) {
      await tester.tap(find.descendant(
        of: find.byType(BottomNavigationBar),
        matching: find.text(entry.$1),
      ));
      await tester.pumpAndSettle();
      expect(find.text(entry.$2), findsOneWidget);
      expect(tester.takeException(), isNull);
    }

    // Tap a destination to open its details page via a named route.
    await tester.tap(find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Explore'),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text("Cox's Bazar Beach").first);
    await tester.pumpAndSettle();
    expect(find.text('History & story'), findsOneWidget);
    expect(find.text('Plan your visit'), findsOneWidget);

    // The "Find nearby stays" button returns to the shell on the Stays tab.
    await tester.tap(find.text('Find nearby stays'));
    await tester.pumpAndSettle();
    expect(find.text('Where to stay'), findsOneWidget);

    // The drawer also opens About & Contact, and Back returns to the shell.
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About & Contact'));
    await tester.pumpAndSettle();
    expect(find.text('Version 1.0.0'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

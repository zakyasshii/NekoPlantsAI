import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nekoplant/main.dart';

void main() {
  testWidgets('Home page UI smoke test', (WidgetTester tester) async {
    // Build the NekoPlant app and trigger a frame.
    await tester.pumpWidget(const NekoPlantApp());

    // Verify that the home page contains the expected logo and buttons.
    expect(find.text('NekoPlant'), findsOneWidget);
    expect(find.byIcon(Icons.camera), findsOneWidget);
    expect(find.byIcon(Icons.photo_library), findsOneWidget);
    expect(find.text('Use Camera'), findsOneWidget);
    expect(find.text('Select from Gallery'), findsOneWidget);

    // Verify the navigation drawer exists and opens.
    expect(find.byIcon(Icons.menu), findsOneWidget);
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    // Verify drawer items.
    expect(find.text('NekoPlant Menu'), findsOneWidget);
    expect(find.text('Information'), findsOneWidget);
    expect(find.text('Chatbot'), findsOneWidget);
    expect(find.text('Credits'), findsOneWidget);
  });

  testWidgets('Navigation drawer test', (WidgetTester tester) async {
    // Build the NekoPlant app and trigger a frame.
    await tester.pumpWidget(const NekoPlantApp());

    // Open the navigation drawer.
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();

    // Tap on 'Information' and verify navigation.
    await tester.tap(find.text('Information'));
    await tester.pumpAndSettle();
    expect(find.text('Information about the app.'), findsOneWidget);

    // Go back to home.
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    // Tap on 'Chatbot' and verify navigation.
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chatbot'));
    await tester.pumpAndSettle();
    expect(find.text('NekoPlant Chat'), findsOneWidget);

    // Go back to home.
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    // Tap on 'Credits' and verify navigation.
    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Credits'));
    await tester.pumpAndSettle();
    expect(find.text('Credits to the development team.'), findsOneWidget);
  });

  testWidgets('Button interactions test', (WidgetTester tester) async {
    // Build the NekoPlant app and trigger a frame.
    await tester.pumpWidget(const NekoPlantApp());

    // Verify camera button works.
    await tester.tap(find.text('Use Camera'));
    await tester.pump();
    // Note: Camera interactions require platform integration and are not fully testable here.
    // This ensures the button is tappable.

    // Verify gallery button works.
    await tester.tap(find.text('Select from Gallery'));
    await tester.pump();
    // Note: Gallery interactions require platform integration and are not fully testable here.
    // This ensures the button is tappable.
  });
}

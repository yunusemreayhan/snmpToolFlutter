// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:snmp_tool/main.dart';

void main() {
  testWidgets('SNMP Tool smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: SnmpToolApp()));

    // Verify that the app starts with the correct title.
    expect(find.text('SNMP Network Tool'), findsOneWidget);
    expect(find.text('Welcome to SNMP Network Tool'), findsOneWidget);

    // Verify that quick action cards are present.
    expect(find.text('SNMP GET'), findsOneWidget);
    expect(find.text('SNMP SET'), findsOneWidget);
    expect(find.text('SNMP WALK'), findsOneWidget);
    expect(find.text('Device Discovery'), findsOneWidget);
  });

  testWidgets('Navigation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: SnmpToolApp()));

    // Tap on the Discovery navigation item.
    await tester.tap(find.text('Discovery'));
    await tester.pumpAndSettle();

    // Verify that we navigated to the Discovery page.
    expect(find.text('Network Device Discovery'), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biopay/app.dart';

void main() {
  testWidgets('BioPay app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BioPay());
    // Verify that the splash screen builds without error
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

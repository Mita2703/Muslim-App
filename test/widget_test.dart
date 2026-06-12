import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:application_muslim/main.dart';

void main() {
  testWidgets('Application Muslim smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ApplicationMuslim());
    expect(find.text('Happy Ramadan!'), findsOneWidget);
  });
}

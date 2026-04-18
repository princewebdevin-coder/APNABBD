import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:apnabbd/main.dart';

void main() {
  testWidgets('App launches without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const ApnaBBDApp());
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('ApnaBBD'), findsOneWidget);
  });
}

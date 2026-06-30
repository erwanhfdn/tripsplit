import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:tripsplit/main.dart';

void main() {
  testWidgets('TripSplit app loads successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TripSplitApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
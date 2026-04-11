// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:first_app_ueg_20261/main.dart';
import 'package:first_app_ueg_20261/src/calculator/logic/calculator_engine.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/operations_registry.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/operations/addition.dart';

void main() {
  testWidgets('Calculator starts with 0 smoke test', (WidgetTester tester) async {
    final registry = OperationsRegistry()..register(AdditionOperation());
    
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: registry),
          ChangeNotifierProvider(create: (_) => CalculatorEngine()),
        ],
        child: const MyApp(),
      ),
    );

    // Verify that our calculator starts at 0.
    expect(find.text('0'), findsWidgets);
  });
}

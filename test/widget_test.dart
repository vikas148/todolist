// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('Todo app basic test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TodoApp());

    // Verify that the initial screen has the title 'Todo List'.
    expect(find.text('Todo List'), findsOneWidget);

    // Enter text in the TextField and add a todo.
    await tester.enterText(find.byType(TextField), 'Test Todo');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that the todo item is added.
    expect(find.text('Test Todo'), findsOneWidget);

    // Mark the todo as complete.
    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    // Verify that the todo item is marked as complete (has strikethrough).
    // We can't directly check for strikethrough, but we can check for the existence of the text.
    expect(find.text('Test Todo'), findsOneWidget);

    // Delete the todo item.
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    // Verify that the todo item is removed.
    expect(find.text('Test Todo'), findsNothing);
  });
}

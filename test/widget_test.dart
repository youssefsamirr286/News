import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:news/main.dart';

void main() {
  testWidgets('Startup screen renders on app launch', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('onboarding1'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(ElevatedButton), findsWidgets);
  });
}


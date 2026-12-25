import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bee_present/main.dart';
import 'package:bee_present/theme/app_theme.dart';

void main() {
  testWidgets('login screen renders with the BeePresent theme', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Bee Present'), findsOneWidget);
    expect(find.text('Be here. Bee present.'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Send verification code'), findsOneWidget);
    expect(find.text('Attendance synced in real time'), findsOneWidget);

    final context = tester.element(find.text('Welcome back'));
    final theme = Theme.of(context);
    expect(theme.scaffoldBackgroundColor, AppColors.background);
    expect(theme.colorScheme.primary, AppColors.ink);
    expect(theme.colorScheme.secondary, AppColors.gold);
  });
}

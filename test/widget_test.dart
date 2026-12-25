import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bee_present/main.dart';
import 'package:bee_present/theme/app_theme.dart';

void main() {
  testWidgets('renders reusable components with the BeePresent theme', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);

    final context = tester.element(find.text('Welcome back'));
    final theme = Theme.of(context);
    expect(theme.scaffoldBackgroundColor, AppColors.background);
    expect(theme.colorScheme.primary, AppColors.ink);
    expect(theme.colorScheme.secondary, AppColors.gold);
  });
}

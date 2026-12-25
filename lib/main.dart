import 'package:flutter/material.dart';

import 'resuable_components/app_scaffold.dart';
import 'resuable_components/custom_button.dart';
import 'resuable_components/custom_input.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BeePresent',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _LoginPreviewPage(),
    );
  }
}

class _LoginPreviewPage extends StatefulWidget {
  const _LoginPreviewPage();

  @override
  State<_LoginPreviewPage> createState() => _LoginPreviewPageState();
}

class _LoginPreviewPageState extends State<_LoginPreviewPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppScaffold(
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        children: [
          Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(
                  Icons.hive_rounded,
                  color: AppColors.gold,
                  size: 30,
                ),
              ),
              const SizedBox(height: 12),
              Text('BeePresent', style: textTheme.titleMedium),
              const SizedBox(height: 2),
              Text('KNOW WHO\'S PRESENT', style: textTheme.labelSmall),
            ],
          ),
          const SizedBox(height: 40),
          Text('Welcome back', style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(
            'Sign in to see who\'s in the hive and keep your attendance on track.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomInput(
                    label: 'Email address',
                    hint: 'you@school.edu',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  CustomInput(
                    label: 'Password',
                    hint: 'Enter your password',
                    controller: _passwordController,
                    obscureText: true,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('Forgot password?'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  CustomButton(
                    text: 'Sign in',
                    suffixIcon: Icons.arrow_forward_rounded,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.gold,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'New to BeePresent? Create an account',
                style: textTheme.bodySmall?.copyWith(color: AppColors.ink),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

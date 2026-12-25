import 'package:flutter/material.dart';

import '../resuable_components/app_scaffold.dart';
import '../resuable_components/auth_page_layout.dart';
import '../resuable_components/custom_button.dart';
import '../resuable_components/custom_input.dart';
import '../theme/app_theme.dart';
import 'verify_email_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendCode() {
    final email = _emailController.text.trim();
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => VerifyEmailScreen(
          email: email.isEmpty ? 'name@organization.com' : email,
        ),
        transitionsBuilder: (_, animation, _, child) {
          final curved = CurveTween(curve: Curves.easeOutCubic);
          return FadeTransition(
            opacity: animation.drive(curved),
            child: SlideTransition(
              position: animation.drive(
                Tween<Offset>(
                  begin: const Offset(0, 0.04),
                  end: Offset.zero,
                ).chain(curved),
              ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: AuthPageLayout(
        introBuilder: (_, compact) => _WelcomeCopy(compact: compact),
        cardBuilder: (_, compact) => _EmailCard(
          controller: _emailController,
          compact: compact,
          onSend: _sendCode,
        ),
      ),
    );
  }
}

class _WelcomeCopy extends StatelessWidget {
  const _WelcomeCopy({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Welcome back',
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            fontSize: compact ? 24 : 28,
          ),
        ),
        SizedBox(height: compact ? 8 : 10),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 280),
            child: Text(
              'Sign in with your email to check your attendance.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.inkMuted,
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EmailCard extends StatelessWidget {
  const _EmailCard({
    required this.controller,
    required this.compact,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool compact;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          compact ? 16 : 20,
          compact ? 18 : 26,
          compact ? 16 : 20,
          compact ? 18 : 26,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomInput(
              label: 'Email address',
              hint: 'name@organization.com',
              helperText:
                  'We\'ll send a 6-digit verification code to your email.',
              controller: controller,
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.mail_outline_rounded,
              onSubmitted: (_) => onSend(),
            ),
            SizedBox(height: compact ? 20 : 28),
            CustomButton(
              text: 'Send verification code',
              height: compact ? 48 : 56,
              suffixIcon: Icons.arrow_forward_rounded,
              onPressed: onSend,
            ),
          ],
        ),
      ),
    );
  }
}

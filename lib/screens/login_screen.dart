import 'package:flutter/material.dart';

import '../resuable_components/app_scaffold.dart';
import '../resuable_components/custom_button.dart';
import '../resuable_components/custom_input.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const double _maxContentWidth = 440;
  static const double _maxWideContentWidth = 760;
  static const double _maxStretchHeight = 900;

  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppScaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide =
              constraints.maxWidth > constraints.maxHeight &&
              constraints.maxWidth >= 640;
          final isShort = constraints.maxHeight < 640;

          final maxWidth = isWide ? _maxWideContentWidth : _maxContentWidth;
          final basePadding = constraints.maxWidth < 360
              ? 16.0
              : (constraints.maxWidth >= 600 ? 28.0 : 20.0);
          final centeredPadding = (constraints.maxWidth - maxWidth) / 2;
          final horizontalPadding = centeredPadding > basePadding
              ? centeredPadding
              : basePadding;
          final extraVertical =
              !isWide && constraints.maxHeight > _maxStretchHeight
                  ? (constraints.maxHeight - _maxStretchHeight) / 2
                  : 0.0;
          final contentHeight = constraints.maxHeight - extraVertical * 2;

          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: contentHeight),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  isWide ? 20 : (isShort ? 20 : 40) + extraVertical,
                  horizontalPadding,
                  isWide ? 20 : (isShort ? 16 : 28) + extraVertical,
                ),
                child: isWide
                    ? _buildWideLayout(textTheme)
                    : _buildNarrowLayout(textTheme, isShort),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildNarrowLayout(TextTheme textTheme, bool isShort) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _BrandHeader(textTheme: textTheme, compact: isShort),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: isShort ? 20 : 32),
            _WelcomeCopy(textTheme: textTheme, compact: isShort),
            SizedBox(height: isShort ? 20 : 32),
            _EmailCard(controller: _emailController, compact: isShort),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(top: isShort ? 16 : 32),
          child: const _StatusPill(),
        ),
      ],
    );
  }

  Widget _buildWideLayout(TextTheme textTheme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _BrandHeader(textTheme: textTheme, compact: true),
                  const SizedBox(height: 24),
                  _WelcomeCopy(textTheme: textTheme, compact: true),
                ],
              ),
            ),
            const SizedBox(width: 40),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _EmailCard(controller: _emailController, compact: true),
                  const SizedBox(height: 20),
                  const _StatusPill(),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _WelcomeCopy extends StatelessWidget {
  const _WelcomeCopy({required this.textTheme, required this.compact});

  final TextTheme textTheme;
  final bool compact;

  @override
  Widget build(BuildContext context) {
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
  const _EmailCard({required this.controller, required this.compact});

  final TextEditingController controller;
  final bool compact;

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
            ),
            SizedBox(height: compact ? 20 : 28),
            CustomButton(
              text: 'Send verification code',
              height: compact ? 48 : 56,
              suffixIcon: Icons.arrow_forward_rounded,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({required this.textTheme, required this.compact});

  final TextTheme textTheme;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tileSize = compact ? 56.0 : 76.0;

    return Column(
      children: [
        Container(
          width: tileSize,
          height: tileSize,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surfaceCream,
            borderRadius: BorderRadius.circular(compact ? 18 : 22),
            border: Border.all(color: AppColors.goldBorder),
            boxShadow: [
              BoxShadow(
                color: AppColors.gold.withValues(alpha: 0.12),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Image.asset(
            'images/logo.png',
            width: compact ? 34 : 46,
            height: compact ? 34 : 46,
            fit: BoxFit.contain,
          ),
        ),
        SizedBox(height: compact ? 12 : 18),
        Text(
          'Bee Present',
          style: textTheme.titleLarge?.copyWith(
            fontSize: compact ? 19 : 21,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Be here. Bee present.',
          style: textTheme.bodySmall?.copyWith(fontSize: 13),
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceCream,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.goldBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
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
            Flexible(
              child: Text(
                'Attendance synced in real time',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.inkMuted,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

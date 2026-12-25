import 'dart:async';

import 'package:flutter/material.dart';

import '../resuable_components/app_scaffold.dart';
import '../resuable_components/auth_page_layout.dart';
import '../resuable_components/custom_button.dart';
import '../resuable_components/otp_input.dart';
import '../theme/app_theme.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key, required this.email});

  final String email;

  static const int codeLength = 6;
  static const Duration resendWindow = Duration(minutes: 10);

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final _codeController = TextEditingController();
  Timer? _timer;
  Duration _remaining = VerifyEmailScreen.resendWindow;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codeController.dispose();
    super.dispose();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remaining.inSeconds <= 1) {
        timer.cancel();
        setState(() => _remaining = Duration.zero);
      } else {
        setState(() => _remaining -= const Duration(seconds: 1));
      }
    });
  }

  String get _expiryLabel {
    if (_remaining == Duration.zero) return 'Code expired';
    final minutes = _remaining.inMinutes.toString().padLeft(2, '0');
    final seconds = (_remaining.inSeconds % 60).toString().padLeft(2, '0');
    return 'Expires in $minutes:$seconds';
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _resendCode() {
    _codeController.clear();
    setState(() => _remaining = VerifyEmailScreen.resendWindow);
    _startCountdown();
    _showMessage(
      'A new ${VerifyEmailScreen.codeLength}-digit code was sent to ${widget.email}.',
    );
  }

  void _changeEmail() {
    Navigator.of(context).maybePop();
  }

  void _verify() {
    final code = _codeController.text;
    if (code.length != VerifyEmailScreen.codeLength) {
      _showMessage(
        'Enter the ${VerifyEmailScreen.codeLength}-digit code to continue.',
      );
      return;
    }
    _showMessage('Verifying code...');
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: AuthPageLayout(
        introBuilder: _buildIntro,
        cardBuilder: _buildCard,
      ),
    );
  }

  Widget _buildIntro(BuildContext context, bool compact) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Check your email',
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            fontSize: compact ? 24 : 28,
          ),
        ),
        SizedBox(height: compact ? 8 : 10),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 280),
            child: Column(
              children: [
                Text(
                  'Enter the 6-digit code sent to',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.inkMuted,
                    fontSize: 14,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.email,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(BuildContext context, bool compact) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          compact ? 16 : 20,
          compact ? 18 : 24,
          compact ? 16 : 20,
          compact ? 12 : 16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Verification code',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.ink,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _expiryLabel,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.inkMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: compact ? 12 : 14),
            OtpInput(
              controller: _codeController,
              length: VerifyEmailScreen.codeLength,
              maxBoxSize: compact ? 44 : 50,
            ),
            SizedBox(height: compact ? 18 : 24),
            CustomButton(
              text: 'Verify & sign in',
              height: compact ? 48 : 54,
              onPressed: _verify,
            ),
            SizedBox(height: compact ? 8 : 12),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 4,
              children: [
                _LinkButton(label: 'Resend code', onPressed: _resendCode),
                _LinkButton(label: 'Change email', onPressed: _changeEmail),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkButton extends StatelessWidget {
  const _LinkButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.ink,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        minimumSize: const Size(0, 36),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: textTheme.bodySmall?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
      child: Text(label),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../theme/app_theme.dart';

class CustomInput extends StatefulWidget {
  final String hint;
  final String label;
  final String? helperText;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final FormFieldValidator<String>? validator;
  final bool isLoading;
  final VoidCallback? onSuffixTap;
  final ValueChanged<String>? onSubmitted;
  final int maxLines;
  final bool enableSpeech;

  const CustomInput({
    super.key,
    required this.hint,
    required this.label,
    this.helperText,
    required this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.isLoading = false,
    this.onSuffixTap,
    this.onSubmitted,
    this.maxLines = 1,
    this.enableSpeech = false,
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  late final FocusNode _focusNode;
  final SpeechToText _speechToText = SpeechToText();
  bool _obscureText = false;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
    _focusNode = FocusNode()..addListener(_onFocusChanged);
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _toggleListening() async {
    if (_isListening) {
      await _speechToText.stop();
      if (mounted) setState(() => _isListening = false);
      return;
    }

    final available = await _speechToText.initialize(
      onStatus: (status) {
        if (mounted && status == 'notListening') {
          setState(() => _isListening = false);
        }
      },
      onError: (_) {
        if (mounted) setState(() => _isListening = false);
      },
    );

    if (!available || !mounted) return;

    setState(() => _isListening = true);
    await _speechToText.listen(
      onResult: (result) {
        widget.controller
          ..text = result.recognizedWords
          ..selection = TextSelection.collapsed(
            offset: result.recognizedWords.length,
          );
        if (mounted && result.finalResult) {
          setState(() => _isListening = false);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasFocus = _focusNode.hasFocus;
    final iconColor = hasFocus || _isListening
        ? AppColors.ink
        : AppColors.inkMuted;

    final field = TextFormField(
      focusNode: _focusNode,
      controller: widget.controller,
      obscureText: widget.obscureText ? _obscureText : false,
      onFieldSubmitted: widget.onSubmitted,
      enabled: !widget.isLoading,
      enableSuggestions: !widget.obscureText,
      validator: widget.validator,
      autocorrect: !widget.obscureText,
      keyboardType: widget.keyboardType,
      minLines: 1,
      maxLines: widget.obscureText ? 1 : widget.maxLines,
      cursorColor: AppColors.ink,
      style: const TextStyle(
        color: AppColors.ink,
        fontSize: 15.5,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: widget.hint,
        helperText: widget.helperText,
        prefixIcon:
            widget.prefixIcon != null
                ? IconButton(
                  icon: Icon(
                    _isListening ? Icons.mic : widget.prefixIcon,
                    color: _isListening ? AppColors.gold : iconColor,
                    size: 20,
                  ),
                  onPressed:
                      widget.isLoading
                          ? null
                          : (widget.enableSpeech ? _toggleListening : null),
                  style: IconButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(40, 44),
                  ),
                )
                : null,
        suffixIcon:
            widget.obscureText
                ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: iconColor,
                    size: 20,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
                : (widget.isLoading
                    ? const Padding(
                      padding: EdgeInsets.all(14),
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.gold,
                        ),
                      ),
                    )
                    : (widget.suffixIcon != null
                        ? IconButton(
                          icon: Icon(
                            widget.suffixIcon,
                            color: iconColor,
                            size: 20,
                          ),
                          onPressed: widget.onSuffixTap,
                        )
                        : null)),
      ),
    );

    if (widget.label.isEmpty) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 12),
          child: Text(
            widget.label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.ink,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        field,
      ],
    );
  }
}

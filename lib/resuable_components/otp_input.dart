import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

class OtpInput extends StatefulWidget {
  const OtpInput({
    super.key,
    required this.controller,
    this.length = 6,
    this.maxBoxSize = 50,
    this.gap = 8,
    this.enabled = true,
    this.autofocus = false,
    this.onChanged,
    this.onCompleted,
  });

  final TextEditingController controller;
  final int length;
  final double maxBoxSize;
  final double gap;
  final bool enabled;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  late final FocusNode _focusNode;
  late String _lastValue;

  @override
  void initState() {
    super.initState();
    _lastValue = widget.controller.text;
    _focusNode = FocusNode()..addListener(_onFocusChanged);
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(covariant OtpInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onTextChanged);
      _lastValue = widget.controller.text;
      widget.controller.addListener(_onTextChanged);
    }
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  void _onTextChanged() {
    final value = widget.controller.text;
    if (value == _lastValue) return;
    _lastValue = value;
    widget.onChanged?.call(value);
    if (value.length == widget.length) widget.onCompleted?.call(value);
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = widget.controller.text;
    final hasFocus = _focusNode.hasFocus;
    final activeIndex = hasFocus
        ? value.length.clamp(0, widget.length - 1)
        : -1;

    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = widget.gap;
        final computed =
            (constraints.maxWidth - gap * (widget.length - 1)) /
            widget.length;
        final boxSize = computed.isFinite && computed > 0
            ? computed.clamp(0.0, widget.maxBoxSize).toDouble()
            : widget.maxBoxSize;
        final rowWidth = boxSize * widget.length + gap * (widget.length - 1);

        return Center(
          child: SizedBox(
            width: rowWidth,
            height: boxSize,
            child: Stack(
              children: [
                Row(
                  children: [
                    for (var i = 0; i < widget.length; i++) ...[
                      if (i > 0) SizedBox(width: gap),
                      _OtpCell(
                        character: i < value.length ? value[i] : '',
                        size: boxSize,
                        isActive: hasFocus && i == activeIndex,
                      ),
                    ],
                  ],
                ),
                Positioned.fill(
                  child: Opacity(
                    opacity: 0,
                    child: TextField(
                      controller: widget.controller,
                      focusNode: _focusNode,
                      autofocus: widget.autofocus,
                      enabled: widget.enabled,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      textAlign: TextAlign.center,
                      showCursor: false,
                      enableInteractiveSelection: false,
                      enableSuggestions: false,
                      autocorrect: false,
                      style: const TextStyle(
                        color: Colors.transparent,
                        fontSize: 16,
                        height: 1,
                      ),
                      cursorColor: Colors.transparent,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(widget.length),
                      ],
                      decoration: const InputDecoration(
                        filled: false,
                        isCollapsed: true,
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OtpCell extends StatelessWidget {
  const _OtpCell({
    required this.character,
    required this.size,
    required this.isActive,
  });

  final String character;
  final double size;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final hasValue = character.isNotEmpty;
    final borderColor = isActive
        ? AppColors.gold
        : (hasValue ? AppColors.borderStrong : AppColors.border);

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: isActive ? 1.6 : 1),
      ),
      child: Text(
        character,
        style: const TextStyle(
          color: AppColors.ink,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

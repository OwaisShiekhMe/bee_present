import 'package:flutter/material.dart';

import 'brand_header.dart';
import 'status_pill.dart';

typedef AuthSectionBuilder =
    Widget Function(BuildContext context, bool compact);

class AuthPageLayout extends StatelessWidget {
  const AuthPageLayout({
    super.key,
    required this.introBuilder,
    required this.cardBuilder,
    this.footer = const StatusPill(),
  });

  static const double _maxContentWidth = 440;
  static const double _maxWideContentWidth = 760;
  static const double _maxStretchHeight = 900;

  final AuthSectionBuilder introBuilder;
  final AuthSectionBuilder cardBuilder;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide =
            constraints.maxWidth > constraints.maxHeight &&
            constraints.maxWidth >= 640;
        final isShort = constraints.maxHeight < 640;
        final compact = isWide || isShort;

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
                  ? _buildWide(context, compact)
                  : _buildNarrow(context, compact),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNarrow(BuildContext context, bool compact) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrandHeader(compact: compact),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: compact ? 20 : 32),
            introBuilder(context, compact),
            SizedBox(height: compact ? 20 : 32),
            cardBuilder(context, compact),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(top: compact ? 16 : 32),
          child: footer,
        ),
      ],
    );
  }

  Widget _buildWide(BuildContext context, bool compact) {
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
                  BrandHeader(compact: compact),
                  const SizedBox(height: 24),
                  introBuilder(context, compact),
                ],
              ),
            ),
            const SizedBox(width: 40),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  cardBuilder(context, compact),
                  const SizedBox(height: 20),
                  footer,
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

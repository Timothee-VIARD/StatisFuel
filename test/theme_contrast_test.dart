import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:statisfuel/theme/app_colors.dart';
import 'package:statisfuel/theme/theme_builder.dart';

double contrast(Color a, Color b) {
  final first = a.computeLuminance();
  final second = b.computeLuminance();
  return (max(first, second) + 0.05) / (min(first, second) + 0.05);
}

/// 4.5 is the WCAG AA minimum for texts.
void main() {
  final scheme = ThemeBuilder.getDarkTheme().colorScheme;
  final surfaces = {
    'page': scheme.surface,
    'card': scheme.surfaceContainerLow,
    'bar': scheme.surfaceContainer,
  };
  final texts = {
    'text': scheme.onSurface,
    'secondary text': scheme.onSurfaceVariant,
    'blue': scheme.primary,
    'orange': scheme.secondary,
    'good': AppColorsDark.good,
    'alert': AppColorsDark.alert,
    'error': scheme.error,
  };

  for (final MapEntry(key: surface, value: background) in surfaces.entries) {
    for (final MapEntry(key: text, value: color) in texts.entries) {
      test('dark theme: $text is readable on the $surface', () {
        expect(contrast(color, background), greaterThanOrEqualTo(4.5));
      });
    }
  }

  test('dark theme: the texts on colors are readable', () {
    for (final (text, background) in [
      (scheme.onPrimary, scheme.primary),
      (scheme.onSecondary, scheme.secondary),
      (scheme.onError, scheme.error),
      (scheme.onPrimaryContainer, scheme.primaryContainer),
      // Selected tab of the navigation bar.
      (scheme.primary, scheme.surfaceContainerHighest),
      // Muted labels of the bars.
      (
        Color.alphaBlend(
          scheme.onSurface.withValues(alpha: 0.65),
          scheme.surfaceContainer,
        ),
        scheme.surfaceContainer,
      ),
      // Information card, on its tint.
      (
        scheme.error,
        Color.alphaBlend(
          scheme.error.withValues(alpha: 0.2),
          scheme.surfaceContainerLow,
        ),
      ),
    ]) {
      expect(contrast(text, background), greaterThanOrEqualTo(4.5));
    }
  });
}

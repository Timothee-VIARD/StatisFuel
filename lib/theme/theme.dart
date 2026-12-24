import 'package:flutter/material.dart';
import 'package:statisfuel/global/theme/extensions/tv_button_theme.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_colors.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/theme/app_texts.dart';
import 'package:statisfuel/theme/app_theme_config.dart';

import '../global/theme/extensions/tv_card_theme.dart';

ThemeData getAppTheme(
  AppColorScheme colors, {
  required Brightness brightness,
}) {
  final isDark = brightness == Brightness.dark;
  var colorScheme = ColorScheme(
    brightness: brightness,
    primary: colors.primary,
    onPrimary: colors.onPrimary,
    secondary: colors.secondary,
    onSecondary: colors.onSecondary,
    error: colors.error,
    onError: colors.onError,
    surface: colors.surface,
    onSurface: colors.onSurface,
    surfaceContainer: colors.surfaceContainer,
  );
  if (isDark) {
    // By default, these ones are the same as the page or the text.
    colorScheme = colorScheme.copyWith(
      primaryContainer: AppColorsDark.primaryContainer,
      onPrimaryContainer: AppColorsDark.onSurface,
      secondaryContainer: AppColorsDark.primaryContainer,
      onSecondaryContainer: AppColorsDark.onSurface,
      surfaceContainerLow: AppColorsDark.card,
      surfaceContainerHigh: AppColorsDark.surfaceContainer,
      surfaceContainerHighest: AppColorsDark.raised,
      onSurfaceVariant: AppColorsDark.onSurfaceVariant,
      outline: AppColorsDark.outline,
      outlineVariant: AppColorsDark.border,
    );
  }
  // A blue shadow would be a halo on a dark page.
  final shadowColor = isDark
      ? Colors.black.withValues(alpha: 0.25)
      : colors.primary.withValues(alpha: 0.12);

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colors.surface,
    canvasColor: colors.surface,
    textTheme: getTextTheme(colors, brightness: brightness),
    appBarTheme: AppBarTheme(
      backgroundColor: colors.surface,
      foregroundColor: colors.onSurface,
      elevation: 0,
      centerTitle: false,
    ),
    dividerTheme: DividerThemeData(color: colors.border, thickness: 1),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colors.onSurface,
        // On cards and sheets, lighter than the page in the dark theme.
        backgroundColor: isDark ? Colors.transparent : colors.surface,
      ),
    ),
    inputDecorationTheme: _inputDecorationTheme(
      colors,
      accent: accentColorFor(brightness),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: colorScheme.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
    ),
    cardTheme: CardThemeData(
      color: colors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      elevation: 5,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: colors.surfaceContainer,
      selectedItemColor: colors.onSurface,
      unselectedItemColor: colors.onSurface.withValues(alpha: 0.6),
    ),
    extensions: <ThemeExtension<dynamic>>[
      TVButtonThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        foregroundColor: colors.onSurface,
        overlayColor: colors.primary.withValues(alpha: 0.12),
        shadowColor: shadowColor,
        shadowBlurRadius: 2,
        shadowSpreadRadius: 2,
        shadowOffset: const Offset(0, 2),
        borderRadius: BorderRadius.circular(10),
        padding: const EdgeInsets.symmetric(
          horizontal: AppConfig.padding * 2,
          vertical: AppConfig.padding,
        ),
      ),
      TVCardThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
        foregroundColor: colors.onSurface,
        shadowColor: Colors.transparent,
        shadowBlurRadius: 2,
        shadowSpreadRadius: 2,
        shadowOffset: const Offset(0, 2),
        borderRadius: BorderRadius.circular(10),
        padding: const EdgeInsets.all(AppConfig.padding),
      ),
    ],
  );
}

/// Same style for the fields of every form.
InputDecorationTheme _inputDecorationTheme(
  AppColorScheme colors, {
  required Color accent,
}) {
  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: color, width: width),
      );
  return InputDecorationTheme(
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    border: border(colors.border),
    enabledBorder: border(colors.border),
    focusedBorder: border(accent, 2),
    errorBorder: border(colors.error),
    focusedErrorBorder: border(colors.error, 2),
    labelStyle: TextStyle(color: colors.onSurface.withValues(alpha: 0.7)),
    floatingLabelStyle: WidgetStateTextStyle.resolveWith(
      (states) => TextStyle(
        color: states.contains(WidgetState.focused)
            ? accent
            : colors.onSurface.withValues(alpha: 0.7),
      ),
    ),
    hintStyle: TextStyle(color: colors.onSurface.withValues(alpha: 0.5)),
    prefixIconColor: accent,
    suffixIconColor: accent,
  );
}

final ThemeData appTheme = getAppTheme(
  AppColorScheme.light(),
  brightness: Brightness.light,
);

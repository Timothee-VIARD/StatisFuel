import 'package:flutter/material.dart';
import 'package:statisfuel/theme/app_colors.dart';

enum SnackBarLevel {
  error,
  warning,
  success,
  info;

  int get duration {
    switch (this) {
      case SnackBarLevel.error:
      case SnackBarLevel.info:
      case SnackBarLevel.warning:
        return 5;
      case SnackBarLevel.success:
        return 4;
    }
  }
}

class CustomSnackBar {
  final String title;
  final SnackBarLevel level;

  CustomSnackBar({required this.title, required this.level});

  SnackBar build(BuildContext context) {
    return SnackBar(
      duration: Duration(seconds: level.duration),
      content: Text(title),
      showCloseIcon: true,
      backgroundColor: _colorOf(context),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(
          bottom:
              MediaQuery.of(context).size.height - 200,
          right: 20,
          left: 20,),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  /// In the dark theme, the text is dark: the colors are the light ones of the
  /// pages.
  Color _colorOf(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return switch (level) {
      SnackBarLevel.error => isDark ? AppColorsDark.error : Colors.red,
      SnackBarLevel.warning => isDark ? AppColorsDark.alert : Colors.orange,
      SnackBarLevel.success => isDark ? AppColorsDark.good : Colors.green,
      SnackBarLevel.info => isDark ? AppColorsDark.primary : Colors.blue,
    };
  }
}

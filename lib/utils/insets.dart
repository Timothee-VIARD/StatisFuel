import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Space to keep under the last item of a page or a sheet: [minimum], or more
/// above the navigation bar of the phone (the app is displayed behind it).
///
/// With [ignoreKeyboard], it stays the same while the keyboard covers that bar.
double bottomSpaceOf(
  BuildContext context,
  double minimum, {
  bool ignoreKeyboard = false,
}) {
  final padding = ignoreKeyboard
      ? MediaQuery.viewPaddingOf(context)
      : MediaQuery.paddingOf(context);
  return padding.bottom == 0
      ? minimum
      : max(minimum, padding.bottom + AppConfig.spacing);
}

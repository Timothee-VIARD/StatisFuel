import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Brand blue, lighter in the dark theme. Text on it: `onPrimary`.
Color accentColorOf(BuildContext context) =>
    accentColorFor(Theme.of(context).brightness);

/// Same color, to build the theme itself.
Color accentColorFor(Brightness brightness) =>
    brightness == Brightness.dark
        ? AppColorsDark.primary
        : AppColorsLight.primary;

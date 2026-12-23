import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Brand blue used for the charts and the period controls. The dark theme
/// primary color is almost white, so a lighter blue is used there instead.
Color accentColorOf(BuildContext context) =>
    accentColorFor(Theme.of(context).brightness);

/// Same color, to build the theme itself.
Color accentColorFor(Brightness brightness) =>
    brightness == Brightness.dark
        ? const Color(0xFF5AA9F0)
        : AppColorsLight.primary;

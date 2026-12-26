import 'package:flutter/material.dart';
import 'package:statisfuel/global/app_logo.dart';
import 'package:statisfuel/global/profile/data_settings.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/app_config.dart';

import '../pages/settings/settings_page.dart';

class HeaderSection extends StatelessWidget {
  /// The data was erased from the settings.
  final VoidCallback onReset;

  const HeaderSection({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          spacing: AppConfig.spacing,
          children: [
            const AppLogo(),
            // In the colour of the logo, not to look like the title of the page.
            Text(
              'Asek',
              style: TextStyle(
                fontSize: 22,
                fontFamily: 'MPLUSRounded1c',
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
        IconButton(
          tooltip: t.settings.title,
          onPressed: () async {
            final result = await Navigator.of(context).push(
              MaterialPageRoute<SettingsResult>(
                builder: (context) => const SettingsPage(),
              ),
            );
            if (result == SettingsResult.reset) {
              onReset();
            }
          },
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}

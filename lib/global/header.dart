import 'package:flutter/material.dart';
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
        const Row(
          spacing: AppConfig.spacing * 2,
          children: [
            CircleAvatar(
              radius: 33.5,
              backgroundColor: Colors.transparent,
              backgroundImage: AssetImage('assets/images/logo.png'),
            ),
            Text(
              'StatisFuel',
              style: TextStyle(fontSize: 24, fontFamily: 'Roboto Slab'),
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

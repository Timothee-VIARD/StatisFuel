import 'package:flutter/material.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Privacy policy, readable offline. The same text is in `docs/privacy.html`,
/// for the Play Store (see `scripts/build_privacy_page.dart`).
class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = t.settings.privacy;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(texts.title)),
      body: SafeArea(
        child: SelectionArea(
          child: ListView(
            padding: const EdgeInsets.all(AppConfig.padding * 3),
            children: [
              Text(texts.updated, style: textTheme.bodySmall),
              for (final section in texts.sections) ...[
                const SizedBox(height: AppConfig.spacing * 3),
                Text(section.title, style: textTheme.displayMedium),
                const SizedBox(height: AppConfig.spacing),
                Text(section.text, style: textTheme.bodyMedium),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

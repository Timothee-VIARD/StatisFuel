import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/profile/data_settings.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/global/region/widgets/region_settings.dart';
import 'package:statisfuel/global/theme/widgets/theme_switcher.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/settings/privacy_page.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The texts change with the language.
    context.watch<RegionCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(t.settings.title)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConfig.padding * 3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionTitle(context, t.settings.appearance),
              const SizedBox(height: AppConfig.spacing * 2),
              // Not const: rebuilt with the language.
              // ignore: prefer_const_constructors
              ThemeSwitcher(),
              const SizedBox(height: AppConfig.spacing * 4),
              _sectionTitle(context, t.settings.region),
              const RegionSettings(),
              const SizedBox(height: AppConfig.spacing * 4),
              _sectionTitle(context, t.settings.data.title),
              const DataSettings(),
              const SizedBox(height: AppConfig.spacing * 4),
              _sectionTitle(context, t.settings.privacy.section),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  Icons.privacy_tip_outlined,
                  color: accentColorOf(context),
                ),
                title: Text(t.settings.privacy.title),
                subtitle: Text(t.settings.privacy.hint),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const PrivacyPage()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String text) => Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      );
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/region/app_formats.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/global/region/cubit/region_state.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';
import 'package:statisfuel/utils/insets.dart';

/// Name of each language, in this language.
extension on AppLocale {
  String get label => switch (this) {
        AppLocale.fr => 'Français',
        AppLocale.en => 'English',
        AppLocale.es => 'Español',
        AppLocale.de => 'Deutsch',
        AppLocale.pt => 'Português',
        AppLocale.it => 'Italiano',
      };
}

/// Language, date format and currency: automatic, or chosen one by one.
class RegionSettings extends StatelessWidget {
  const RegionSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegionCubit, RegionState>(
      builder: (context, state) {
        final cubit = context.read<RegionCubit>();
        return Column(
          children: [
            _RegionTile<AppLocale>(
              icon: Icons.language,
              title: t.settings.language,
              hint: t.settings.languageHint,
              values: AppLocale.values,
              chosen: state.chosenLanguage,
              automatic: state.automaticLanguage,
              labelOf: (language) => language.label,
              onChanged: cubit.setLanguage,
            ),
            _RegionTile<AppDateFormat>(
              icon: Icons.calendar_today,
              title: t.settings.dateFormat,
              hint: t.settings.dateFormatHint,
              values: AppDateFormat.values,
              chosen: state.chosenDateFormat,
              automatic: state.automaticDateFormat,
              labelOf: (format) => format.example,
              onChanged: cubit.setDateFormat,
            ),
            _RegionTile<AppCurrency>(
              icon: Icons.payments_outlined,
              title: t.settings.currency,
              hint: t.settings.currencyHint,
              values: AppCurrency.values,
              chosen: state.chosenCurrency,
              automatic: state.automaticCurrency,
              labelOf: (currency) => currency.label,
              onChanged: cubit.setCurrency,
            ),
          ],
        );
      },
    );
  }
}

class _RegionTile<T extends Object> extends StatelessWidget {
  final IconData icon;
  final String title;
  final String hint;
  final List<T> values;

  /// Null: [automatic] is used.
  final T? chosen;
  final T automatic;
  final String Function(T value) labelOf;
  final ValueChanged<T?> onChanged;

  const _RegionTile({
    required this.icon,
    required this.title,
    required this.hint,
    required this.values,
    required this.chosen,
    required this.automatic,
    required this.labelOf,
    required this.onChanged,
  });

  String get _automaticLabel =>
      t.settings.automaticValue(value: labelOf(automatic));

  Future<void> _choose(BuildContext context) async {
    // In a record, to tell "automatic" from a closed sheet.
    final choice = await showModalBottomSheet<({T? value})>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => _buildSheet(sheetContext),
    );
    if (choice != null) {
      onChanged(choice.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: accentColorOf(context)),
      title: Text(title),
      subtitle: Text(chosen == null ? _automaticLabel : labelOf(chosen!)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _choose(context),
    );
  }

  Widget _buildSheet(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = accentColorOf(context);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppConfig.padding * 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppConfig.spacing,
              children: [
                Text(
                  title,
                  style: textTheme.displayMedium?.copyWith(fontSize: 20),
                ),
                Text(hint, style: textTheme.bodySmall),
              ],
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.only(
                bottom: bottomSpaceOf(context, AppConfig.padding * 2),
              ),
              children: [
                for (final value in [null, ...values])
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppConfig.padding * 3,
                    ),
                    title:
                        Text(value == null ? _automaticLabel : labelOf(value)),
                    selected: value == chosen,
                    selectedColor: accent,
                    trailing: value == chosen ? const Icon(Icons.check) : null,
                    onTap: () => Navigator.of(context).pop((value: value)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

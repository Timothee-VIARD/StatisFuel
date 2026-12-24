import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/fill_up_form/fill_up_form.dart';
import 'package:statisfuel/global/profile/profile_actions.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/state/cubit.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Shown instead of the cards while there is no fill-up: at the first launch,
/// or once the data is erased.
class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final texts = t.dashboard.welcome;
    final textTheme = Theme.of(context).textTheme;
    final accent = accentColorOf(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConfig.padding * 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(AppConfig.padding * 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withValues(alpha: 0.15),
              ),
              child: Icon(Icons.local_gas_station, size: 56, color: accent),
            ),
          ),
          const SizedBox(height: AppConfig.spacing * 3),
          Text(
            texts.title,
            textAlign: TextAlign.center,
            style: textTheme.displayMedium?.copyWith(fontSize: 24),
          ),
          const SizedBox(height: AppConfig.spacing),
          Text(
            texts.text,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppConfig.spacing * 3),
          for (final (icon, text) in [
            (Icons.speed, texts.consumption),
            (Icons.payments_outlined, texts.costs),
            (Icons.lock_outline, texts.privacy),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: AppConfig.spacing * 2),
              child: Row(
                spacing: AppConfig.spacing * 2,
                children: [
                  Icon(icon, color: accent),
                  Expanded(child: Text(text, style: textTheme.bodyMedium)),
                ],
              ),
            ),
          const SizedBox(height: AppConfig.spacing),
          FilledButton.icon(
            onPressed: () => showFillUpForm(
              context,
              onSave: context.read<DashboardCubit>().createConsumption,
            ),
            style: FilledButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              minimumSize: const Size(0, 48),
            ),
            icon: const Icon(Icons.add, size: 20),
            label: Text(texts.addFirst),
          ),
          const SizedBox(height: AppConfig.spacing),
          TextButton(
            // Nothing to replace yet: no confirmation.
            onPressed: () => runDataAction(
              context,
              (context) => importProfile(context, confirm: null),
            ),
            style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
            child: Text(texts.importProfile, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

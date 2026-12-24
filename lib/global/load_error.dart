import 'package:flutter/material.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/app_config.dart';

/// Shown instead of a page whose fill-ups could not be read.
class LoadError extends StatelessWidget {
  final VoidCallback onRetry;

  const LoadError({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppConfig.padding * 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppConfig.spacing * 2,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            Text(
              t.global.loadError,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            OutlinedButton(
              onPressed: onRetry,
              child: Text(t.global.retry),
            ),
          ],
        ),
      ),
    );
  }
}

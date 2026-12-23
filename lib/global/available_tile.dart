import 'package:flutter/material.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

/// In the edit mode of a page, a tile that is not displayed: a tap adds it.
class AvailableTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onAdd;

  const AvailableTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final accent = accentColorOf(context);
    return OutlinedButton(
      onPressed: onAdd,
      style: OutlinedButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        side: BorderSide(color: accent.withValues(alpha: 0.4)),
        minimumSize: const Size.fromHeight(48),
        padding: const EdgeInsets.symmetric(horizontal: AppConfig.padding),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      child: Row(
        spacing: AppConfig.spacing * 1.5,
        children: [
          Icon(icon, size: 20, color: accent),
          Expanded(child: Text(title)),
          Icon(
            Icons.add,
            color: accent,
            semanticLabel: t.dashboard.edit.add,
          ),
        ],
      ),
    );
  }
}

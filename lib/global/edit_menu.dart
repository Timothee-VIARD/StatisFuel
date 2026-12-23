import 'package:flutter/material.dart';
import 'package:statisfuel/i18n/strings.g.dart';

/// "⋮" menu of the edit mode of a page: restore the default tiles, delete
/// every tile (after confirmation).
class EditMenu extends StatelessWidget {
  final VoidCallback onRestoreDefaults;
  final VoidCallback onDeleteAll;

  /// Question asked before deleting every tile.
  final String deleteAllConfirm;

  const EditMenu({
    super.key,
    required this.onRestoreDefaults,
    required this.onDeleteAll,
    required this.deleteAllConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<VoidCallback>(
      icon: const Icon(Icons.more_vert),
      onSelected: (action) => action(),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: onRestoreDefaults,
          child: Text(t.global.tiles.restoreDefaults),
        ),
        PopupMenuItem(
          value: () => _confirmDeleteAll(context),
          child: Text(t.global.tiles.deleteAll),
        ),
      ],
    );
  }

  Future<void> _confirmDeleteAll(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t.global.confirm),
        content: Text(deleteAllConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(t.global.forms.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(t.global.deleteAll),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      onDeleteAll();
    }
  }
}

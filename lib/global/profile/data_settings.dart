import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/profile/profile_actions.dart';
import 'package:statisfuel/global/profile/profile_cubit.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/global/snackBar/controllers/cubit.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/theme/accent_color.dart';

/// What happened in the settings, when they close by themselves.
enum SettingsResult { reset }

/// Export, import and deletion of the data.
class DataSettings extends StatelessWidget {
  const DataSettings({super.key});

  @override
  Widget build(BuildContext context) {
    // The texts change with the language.
    context.watch<RegionCubit>();
    final texts = t.settings.data;
    final accent = accentColorOf(context);
    final error = Theme.of(context).colorScheme.error;

    Widget tile(
      IconData icon,
      String title,
      String hint,
      // Returns the message to show, null when the user cancels.
      Future<String?> Function(BuildContext context) action, {
      bool isDestructive = false,
    }) =>
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(icon, color: isDestructive ? error : accent),
          title: Text(title),
          textColor: isDestructive ? error : null,
          subtitle: Text(hint),
          onTap: () => runDataAction(context, action),
        );

    return Column(
      children: [
        tile(
          Icons.upload_file,
          texts.exportProfile,
          texts.exportProfileHint,
          _exportProfile,
        ),
        tile(
          Icons.settings_backup_restore,
          texts.importProfile,
          texts.importProfileHint,
          (context) => importProfile(context, confirm: _confirm),
        ),
        tile(
          Icons.table_view_outlined,
          texts.exportFillUps,
          texts.exportFillUpsHint,
          _exportFillUps,
        ),
        tile(
          Icons.playlist_add,
          texts.importFillUps,
          texts.importFillUpsHint,
          _importFillUps,
        ),
        tile(
          Icons.delete_outline,
          texts.deleteFillUps,
          texts.deleteFillUpsHint,
          _deleteFillUps,
          isDestructive: true,
        ),
        tile(
          Icons.restart_alt,
          texts.reset,
          texts.resetHint,
          _reset,
          isDestructive: true,
        ),
      ],
    );
  }

  Future<String?> _exportProfile(BuildContext context) async =>
      await context.read<ProfileCubit>().exportProfile()
          ? t.settings.data.profileExported
          : null;

  Future<String?> _exportFillUps(BuildContext context) async {
    await context.read<ProfileCubit>().exportFillUps();
    return t.history.messages.exported;
  }

  Future<String?> _importFillUps(BuildContext context) async {
    final notifications = context.read<NotificationCubit>();
    final texts = t.settings.data.csvImport;
    final (:added, :skipped) =
        await context.read<ProfileCubit>().importFillUps();
    if (added == 0 && skipped == 0) {
      notifications.showError(texts.noFillUp);
      return null;
    }
    return switch ((added, skipped)) {
      (0, _) => texts.nothingNew,
      (_, 0) => texts.added(added: added),
      _ => texts.addedAndSkipped(added: added, skipped: skipped),
    };
  }

  Future<String?> _deleteFillUps(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    if (!await _confirm(
      context,
      t.consumption.warningDeleteAll,
      t.global.deleteAll,
    )) {
      return null;
    }
    await cubit.deleteFillUps();
    return t.history.messages.deletedAll;
  }

  Future<String?> _reset(BuildContext context) async {
    final cubit = context.read<ProfileCubit>();
    if (!await _confirm(
      context,
      t.settings.data.resetConfirm,
      t.settings.data.resetAction,
    )) {
      return null;
    }
    await cubit.reset();
    if (context.mounted) {
      // Back to the welcome message, as at the first launch.
      Navigator.of(context).pop(SettingsResult.reset);
    }
    return t.settings.data.resetDone;
  }

  Future<bool> _confirm(
    BuildContext context,
    String question,
    String action,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(t.global.confirm),
        content: Text(question),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(t.global.forms.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }
}

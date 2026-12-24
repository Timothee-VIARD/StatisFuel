import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:statisfuel/global/profile/profile.dart';
import 'package:statisfuel/global/profile/profile_cubit.dart';
import 'package:statisfuel/global/snackBar/controllers/cubit.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/repositories/consumption/fill_up_csv.dart';
import 'package:statisfuel/utils/csv.dart';
import 'package:statisfuel/utils/date.dart';

/// Runs [action], then shows its message (null when the user cancels) or its
/// error.
Future<void> runDataAction(
  BuildContext context,
  Future<String?> Function(BuildContext context) action,
) async {
  final notifications = context.read<NotificationCubit>();
  try {
    final message = await action(context);
    if (message != null) {
      notifications.showSuccess(message);
    }
  } on CsvCancelledException {
    // Nothing to say: the user closed the file picker.
  } on InvalidCsvException {
    notifications.showError(t.settings.data.csvImport.invalidFile);
  } on InvalidCsvLineException catch (error) {
    notifications.showError(
      t.settings.data.csvImport.invalidLine(
        line: error.line,
        // A damaged value may be very long.
        value: error.value.length > 40
            ? '${error.value.substring(0, 40)}…'
            : error.value,
      ),
    );
  } on InvalidProfileException catch (error) {
    notifications.showError(
      error.isNewer
          ? t.settings.data.newerProfile
          : t.settings.data.invalidProfile,
    );
  } catch (error, stackTrace) {
    Logger().e('Data settings', error: error, stackTrace: stackTrace);
    notifications.showError(t.global.forms.error);
  }
}

/// Replaces all the data by the profile chosen by the user, after [confirm]
/// (null when there is nothing to lose). Returns the message to show.
Future<String?> importProfile(
  BuildContext context, {
  required Future<bool> Function(
    BuildContext context,
    String question,
    String action,
  )? confirm,
}) async {
  final cubit = context.read<ProfileCubit>();
  final profile = await cubit.pickProfile();
  if (profile == null) {
    return null;
  }
  if (confirm != null) {
    final current = await cubit.countFillUps();
    if (!context.mounted ||
        !await confirm(
          context,
          t.settings.data.importConfirm(
            date: profile.exportedAt.toFormattedString(),
            count: profile.fillUps.length,
            current: current,
          ),
          t.settings.data.replace,
        )) {
      return null;
    }
  }
  await cubit.restore(profile);
  return t.settings.data.profileImported;
}

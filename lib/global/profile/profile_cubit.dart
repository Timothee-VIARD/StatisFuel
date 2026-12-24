import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:statisfuel/global/profile/profile.dart';
import 'package:statisfuel/global/profile/profile_files.dart';
import 'package:statisfuel/global/region/cubit/region_cubit.dart';
import 'package:statisfuel/global/theme/cubit/theme_cubit.dart';
import 'package:statisfuel/repositories/consumption/implementation.dart';

/// Exports, replaces and deletes the data of the app. The state is a revision
/// number: when it changes, the pages must load their data again.
class ProfileCubit extends Cubit<int> {
  final ConsumptionRepository repository;
  final ProfileFiles files;
  final RegionCubit regionCubit;
  final ThemeCubit themeCubit;

  ProfileCubit({
    required this.repository,
    required this.files,
    required this.regionCubit,
    required this.themeCubit,
  }) : super(0);

  Future<int> countFillUps() async =>
      (await repository.getConsumptions()).length;

  /// False when the user cancels.
  Future<bool> exportProfile() async {
    final preferences = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final profile = Profile(
      exportedAt: now,
      fillUps: await repository.getConsumptions(),
      preferences: {
        for (final key in preferences.getKeys())
          if (preferences.get(key) case final value?) key: value,
      },
    );
    final date = DateFormat('yyyy-MM-dd').format(now);
    return files.save('statisfuel_profile_$date.json', profile.encode());
  }

  /// Null when the user cancels. Nothing is changed before [restore].
  Future<Profile?> pickProfile() async {
    final content = await files.pick();
    return content == null ? null : Profile.decode(content);
  }

  /// Replaces all the data by [profile].
  Future<void> restore(Profile profile) async {
    // First: if it fails, everything is kept.
    await repository.replaceAllConsumptions(profile.fillUps);
    await _replacePreferences(profile.preferences);
  }

  Future<void> exportFillUps() => repository.exportToCsv();

  Future<({int added, int skipped})> importFillUps() async {
    final result = await repository.importFromCsv();
    emit(state + 1);
    return result;
  }

  Future<void> deleteFillUps() async {
    await repository.deleteAllConsumptions();
    emit(state + 1);
  }

  /// Back to the first launch.
  Future<void> reset() async {
    await repository.deleteAllConsumptions();
    await _replacePreferences(const {});
  }

  Future<void> _replacePreferences(Map<String, Object> values) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
    for (final MapEntry(:key, :value) in values.entries) {
      await switch (value) {
        final String value => preferences.setString(key, value),
        final bool value => preferences.setBool(key, value),
        final int value => preferences.setInt(key, value),
        final double value => preferences.setDouble(key, value),
        final List<String> value => preferences.setStringList(key, value),
        _ => Future.value(false),
      };
    }
    regionCubit.reload();
    await themeCubit.reload();
    emit(state + 1);
  }
}

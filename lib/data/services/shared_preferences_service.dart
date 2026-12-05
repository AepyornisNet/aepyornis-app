import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static const _syncHealthConnect = 'SYNC_HEALTH_CONNECT';
  static const _legacySyncPedometer = 'SYNC_PEDOMETER';
  static const _autoSyncHealthMeasurements = 'AUTO_SYNC_HEALTH_MEASUREMENTS';
  static const _autoSyncGarminMeasurements = 'AUTO_SYNC_GARMIN_MEASUREMENTS';
  static const _readWorkoutIds = 'READ_WORKOUT_IDS';

  Future<void> setSyncHealthConnect(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_syncHealthConnect, value);
    await prefs.remove(_legacySyncPedometer);
  }

  Future<bool> getSyncHealthConnect() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(_syncHealthConnect)) {
      return prefs.getBool(_syncHealthConnect) ?? true;
    }
    return prefs.getBool(_legacySyncPedometer) ?? true;
  }

  Future<void> setAutoSyncHealthMeasurements(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_autoSyncHealthMeasurements, value);
  }

  Future<bool> getAutoSyncHealthMeasurements() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_autoSyncHealthMeasurements) ?? false;
  }

  Future<void> setAutoSyncGarminMeasurements(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_autoSyncGarminMeasurements, value);
  }

  Future<bool> getAutoSyncGarminMeasurements() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_autoSyncGarminMeasurements) ?? false;
  }

  Future<Set<String>> getReadWorkoutIds() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_readWorkoutIds) ?? const []).toSet();
  }

  Future<void> markWorkoutAsRead(String workoutKey) async {
    await markWorkoutsAsRead([workoutKey]);
  }

  Future<void> markWorkoutsAsRead(Iterable<String> workoutKeys) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = (prefs.getStringList(_readWorkoutIds) ?? const []).toSet();
    existing.addAll(workoutKeys);
    await prefs.setStringList(_readWorkoutIds, existing.toList());
  }

  @Deprecated('Use setSyncHealthConnect instead')
  Future<void> setSyncPedometer(bool value) => setSyncHealthConnect(value);

  @Deprecated('Use getSyncHealthConnect instead')
  Future<bool> getSyncPedometer() => getSyncHealthConnect();
}

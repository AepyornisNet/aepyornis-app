import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static const _syncHealthConnect = 'SYNC_HEALTH_CONNECT';
  static const _legacySyncPedometer = 'SYNC_PEDOMETER';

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

  @Deprecated('Use setSyncHealthConnect instead')
  Future<void> setSyncPedometer(bool value) => setSyncHealthConnect(value);

  @Deprecated('Use getSyncHealthConnect instead')
  Future<bool> getSyncPedometer() => getSyncHealthConnect();
}

import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';

abstract class AuthRepository extends ChangeNotifier {
  /// Returns true when the user is logged in.
  /// Returns [Future] because it will load a stored auth state the first time.
  Future<bool> get isAuthenticated;

  User? get currentUser;

  String? get currentServerUrl;

  Future<List<String>> getKnownServerUrls();

  Future<Result<void>> loginWithOAuth({required String serverUrl});

  Future<Result<void>> logout();

  Future<Result<User>> getProfile();

  Future<Result<User>> updateProfile(Map<String, dynamic> payload);

  Future<Result<int>> applyMetricPreferences({
    required bool purgeDisabledData,
  });

  Future<Result<bool>> enableActivityPub();

  Future<Result<String>> refreshWorkouts();
}

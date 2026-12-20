import 'dart:io';

import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/data/services/oauth_service.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';

import 'auth_repository.dart';

class AuthRepositoryRemote extends AuthRepository {
  AuthRepositoryRemote({
    required ApiClient apiClient,
    required OAuthService oauthService,
    required AuthStorageService authStorageService,
  })  : _apiClient = apiClient,
        _oauthService = oauthService,
        _authStorageService = authStorageService {
    apiClient.authHeaderProvider = _authHeaderProvider;
    apiClient.apiUrlProvider = _apiUrlProvider;
    apiClient.onUnauthorizedRefresh = _handleUnauthorizedRefresh;
  }

  final ApiClient _apiClient;
  final OAuthService _oauthService;
  final AuthStorageService _authStorageService;

  bool? _isAuthenticated;
  String? _authToken;
  String? _url;
  User? _currentUser;

  @override
  User? get currentUser => _currentUser;

  @override
  String? get currentServerUrl => _url;

  @override
  Future<List<String>> getKnownServerUrls() =>
      _authStorageService.getKnownServerUrls();

  @override
  Future<bool> get isAuthenticated async {
    if (_isAuthenticated != null) {
      return _isAuthenticated!;
    }

    final url = await _authStorageService.getActiveServerUrl();
    if (url == null) {
      return false;
    }

    final tokens = await _authStorageService.getTokens(url);
    if (tokens == null) {
      return false;
    }

    _url = url;
    _authToken = tokens.accessToken;

    if (tokens.expiresAt
        .isBefore(DateTime.now().add(const Duration(seconds: 30)))) {
      try {
        final refreshed =
            await _oauthService.refreshAccessToken(serverUrl: url);
        _authToken = refreshed.accessToken;
      } on OAuthInvalidGrantException {
        _clearInMemorySession();
        _isAuthenticated = false;
        return false;
      } catch (_) {
        // Proceed and let _fetchUser / offline fallback decide.
      }
    }

    try {
      _isAuthenticated = await _fetchUser();
    } catch (_) {
      _isAuthenticated = true;
    }

    return _isAuthenticated ?? false;
  }

  @override
  Future<Result<void>> loginWithOAuth({required String serverUrl}) async {
    try {
      final normalizedUrl = AuthStorageService.normalizeServerUrl(serverUrl);
      final tokens = await _oauthService.authorize(normalizedUrl);
      _url = normalizedUrl;
      _authToken = tokens.accessToken;

      if (await _fetchUser()) {
        _isAuthenticated = true;
        notifyListeners();
        return const Success(0);
      } else {
        _clearInMemorySession();
        return Failure(Exception('Failed to fetch user profile'));
      }
    } on Exception catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _oauthService.logout(serverUrl: _url);
      _clearInMemorySession();
      _url = null;
      _isAuthenticated = false;
      notifyListeners();
      return const Success(0);
    } on Exception catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  Future<bool> _handleUnauthorizedRefresh() async {
    try {
      final newTokens = await _oauthService.refreshAccessToken(serverUrl: _url);
      _authToken = newTokens.accessToken;
      return true;
    } on OAuthInvalidGrantException {
      _clearInMemorySession();
      _isAuthenticated = false;
      notifyListeners();
      return false;
    } catch (_) {
      return false;
    }
  }

  void _clearInMemorySession() {
    _authToken = null;
    _currentUser = null;
  }

  @override
  Future<Result<User>> getProfile() async {
    final result = await _apiClient.getProfile();
    if (result.isSuccess()) {
      final nextUser = result.getOrNull();
      if (_currentUser != nextUser) {
        _currentUser = nextUser;
        notifyListeners();
      }
    }
    return result;
  }

  @override
  Future<Result<User>> updateProfile(Map<String, dynamic> payload) async {
    final result = await _apiClient.updateProfile(payload);
    if (result.isSuccess()) {
      _currentUser = result.getOrNull();
      notifyListeners();
    }
    return result;
  }

  @override
  Future<Result<int>> applyMetricPreferences({
    required bool purgeDisabledData,
  }) {
    return _apiClient.applyMetricPreferences(
      purgeDisabledData: purgeDisabledData,
    );
  }

  @override
  Future<Result<bool>> enableActivityPub() async {
    final res = await _apiClient.enableActivityPub();
    if (res.isSuccess()) {
      await getProfile();
    }
    return res;
  }

  @override
  Future<Result<User>> updateActivityPubSettings({
    bool? activityPub,
    bool? manuallyApprovesFollowers,
    String? bio,
  }) async {
    final res = await _apiClient.updateActivityPubSettings(
      activityPub: activityPub,
      manuallyApprovesFollowers: manuallyApprovesFollowers,
      bio: bio,
    );
    if (res.isSuccess()) {
      _currentUser = res.getOrNull();
      notifyListeners();
    }
    return res;
  }

  @override
  Future<Result<User>> uploadProfileAvatar(
    List<int> bytes,
    String filename,
  ) async {
    final res = await _apiClient.uploadProfileAvatar(bytes, filename);
    if (res.isSuccess()) {
      _currentUser = res.getOrNull();
      notifyListeners();
    }
    return res;
  }

  @override
  Future<Result<User>> deleteProfileAvatar() async {
    final res = await _apiClient.deleteProfileAvatar();
    if (res.isSuccess()) {
      _currentUser = res.getOrNull();
      notifyListeners();
    }
    return res;
  }

  @override
  Future<Result<String>> refreshWorkouts() {
    return _apiClient.refreshWorkouts();
  }

  Future<bool> _fetchUser() async {
    final result = await _apiClient.whoAmI();

    if (result.isError()) {
      final e = result.exceptionOrNull();
      if (e is HttpException && e.message == 'Unauthorized') {
        return false;
      }

      throw e ?? Exception('Unknown error');
    }

    _currentUser = result.getOrNull();
    return true;
  }

  String? _authHeaderProvider() =>
      _authToken != null ? 'Bearer $_authToken' : null;

  String? _apiUrlProvider() => _url;
}

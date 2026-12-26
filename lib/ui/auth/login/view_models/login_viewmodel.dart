import 'dart:convert';
import 'package:command_it/command_it.dart';
import 'package:http/http.dart' as http;
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';
import 'package:aepyornis_app/domain/models/app_info/app_info.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel({
    required AuthRepository authRepository,
    http.Client? httpClient,
  })  : _authRepository = authRepository,
        _httpClient = httpClient ?? http.Client() {
    login = Command.createAsync(_login, initialValue: null);
  }

  final AuthRepository _authRepository;
  final http.Client _httpClient;

  late Command<String, Result<void>?> login;

  AppInfo? _serverInfo;
  AppInfo? get serverInfo => _serverInfo;

  String? _serverInfoUrl;
  String? get serverInfoUrl => _serverInfoUrl;

  bool _isLoadingServerInfo = false;
  bool get isLoadingServerInfo => _isLoadingServerInfo;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  int _serverInfoSeq = 0;

  void setErrorMessage(String? message) {
    if (message != _errorMessage) {
      _errorMessage = message;
      notifyListeners();
    }
  }

  void clearError() => setErrorMessage(null);

  Future<List<String>> loadKnownServers() =>
      _authRepository.getKnownServerUrls();

  String normalizeServerUrl(String rawUrl) =>
      AuthStorageService.normalizeServerUrl(rawUrl);

  /// Fetches public `/api/v2/app-info` from [rawUrl] to preview the instance's
  /// `instance_name` and `instance_description`. Silently clears metadata on failure.
  Future<AppInfo?> fetchServerInfo(String rawUrl) async {
    final normalized = normalizeServerUrl(rawUrl);
    final uri = Uri.tryParse(normalized);
    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      _serverInfo = null;
      _serverInfoUrl = null;
      _isLoadingServerInfo = false;
      notifyListeners();
      return null;
    }

    if (_serverInfoUrl == normalized && _serverInfo != null) {
      return _serverInfo;
    }

    final seq = ++_serverInfoSeq;
    _isLoadingServerInfo = true;
    notifyListeners();

    try {
      final response = await _httpClient
          .get(Uri.parse('$normalized/api/v2/app-info'))
          .timeout(const Duration(seconds: 5));
      if (seq != _serverInfoSeq) return _serverInfo;

      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        final results =
            decoded is Map<String, dynamic> ? decoded['results'] : null;
        if (results is Map<String, dynamic>) {
          _serverInfo = AppInfo.fromJson(results);
          _serverInfoUrl = normalized;
          _isLoadingServerInfo = false;
          notifyListeners();
          return _serverInfo;
        }
      }
    } catch (_) {
      // Public server preview is best-effort; ignore offline/unreachable errors.
    }

    if (seq != _serverInfoSeq) return _serverInfo;
    _serverInfo = null;
    _serverInfoUrl = null;
    _isLoadingServerInfo = false;
    notifyListeners();
    return null;
  }

  Future<Result<void>> _login(String serverUrl) async {
    _errorMessage = null;
    notifyListeners();
    return _authRepository.loginWithOAuth(
      serverUrl: normalizeServerUrl(serverUrl),
    );
  }
}

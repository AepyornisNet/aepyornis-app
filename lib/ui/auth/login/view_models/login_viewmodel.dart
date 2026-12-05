import 'package:flutter_command/flutter_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/auth_storage_service.dart';

class LoginViewModel {
  LoginViewModel({required AuthRepository authRepository})
      : _authRepository = authRepository {
    login = Command.createAsync(_login, initialValue: null);
  }

  final AuthRepository _authRepository;

  late Command<String, Result<void>?> login;

  Future<List<String>> loadKnownServers() =>
      _authRepository.getKnownServerUrls();

  String normalizeServerUrl(String rawUrl) =>
      AuthStorageService.normalizeServerUrl(rawUrl);

  Future<Result<void>> _login(String serverUrl) async {
    return _authRepository.loginWithOAuth(
      serverUrl: normalizeServerUrl(serverUrl),
    );
  }
}

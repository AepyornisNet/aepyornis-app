import 'package:flutter/foundation.dart';
import 'package:flutter_command/flutter_command.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/oauth_service.dart';
import 'package:aepyornis_app/domain/models/hammerhead/hammerhead_connection.dart';

class HammerheadSettingsViewModel extends ChangeNotifier {
  HammerheadSettingsViewModel({
    required ApiClient apiClient,
    WebAuthLauncher? webAuthLauncher,
  })  : _apiClient = apiClient,
        _webAuthLauncher = webAuthLauncher ?? _defaultWebAuthLauncher {
    loadConnection = Command.createAsyncNoParam(
      _loadConnection,
      initialValue: null,
    );
    connect = Command.createAsyncNoParam(_connect, initialValue: null);
    disconnect = Command.createAsyncNoParam(_disconnect, initialValue: null);
    loadConnection.execute();
  }

  static Future<String> _defaultWebAuthLauncher({
    required String url,
    required String callbackUrlScheme,
  }) {
    return FlutterWebAuth2.authenticate(
      url: url,
      callbackUrlScheme: callbackUrlScheme,
    );
  }

  final ApiClient _apiClient;
  final WebAuthLauncher _webAuthLauncher;

  HammerheadConnection _connection =
      const HammerheadConnection(connected: false);
  HammerheadConnection get connection => _connection;

  late Command<void, Result<HammerheadConnection>?> loadConnection;
  late Command<void, Result<HammerheadConnection>?> connect;
  late Command<void, Result<String>?> disconnect;

  Future<Result<HammerheadConnection>> _loadConnection() async {
    final result = await _apiClient.getHammerheadConnection();
    result.fold(
      (conn) {
        _connection = conn;
        notifyListeners();
      },
      (_) {},
    );
    return result;
  }

  Future<Result<HammerheadConnection>> _connect() async {
    try {
      final connectRes = await _apiClient.connectHammerhead(
        returnTo: 'aepyornis://hammerhead',
      );
      if (connectRes.isError()) {
        return Failure(
          connectRes.exceptionOrNull() ??
              Exception('Failed to start Hammerhead connection'),
        );
      }

      final authorizeUrl = connectRes.getOrThrow();
      final callbackUrl = await _webAuthLauncher(
        url: authorizeUrl,
        callbackUrlScheme: 'aepyornis',
      );

      final callbackUri = Uri.parse(callbackUrl);
      final status = callbackUri.queryParameters['hammerhead'] ?? '';
      if (status != 'connected' && status != 'reconnected') {
        return Failure(
          Exception(
            status.isNotEmpty
                ? 'Hammerhead connection failed ($status)'
                : 'Hammerhead connection failed',
          ),
        );
      }

      return await _loadConnection();
    } on Exception catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(Exception(e.toString()));
    }
  }

  Future<Result<String>> _disconnect() async {
    final res = await _apiClient.disconnectHammerhead();
    if (res.isSuccess()) {
      _connection = const HammerheadConnection(connected: false);
      notifyListeners();
    }
    return res;
  }
}

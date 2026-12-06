import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/follow_request/follow_request.dart';

class FollowersViewModel extends ChangeNotifier {
  FollowersViewModel({
    required AuthRepository authRepository,
    required ApiClient apiClient,
  })  : _authRepository = authRepository,
        _apiClient = apiClient {
    loadRequests = Command.createAsyncNoParam(_loadRequests, initialValue: []);
    acceptRequest = Command.createAsync(_acceptRequest, initialValue: null);
  }

  final AuthRepository _authRepository;
  final ApiClient _apiClient;

  late Command<void, List<FollowRequest>> loadRequests;
  late Command<int, Result<FollowRequest>?> acceptRequest;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool get isActivityPubEnabled =>
      _authRepository.currentUser?.activityPub ?? false;

  List<FollowRequest> requests = [];
  final Set<int> acceptingIds = {};

  Future<List<FollowRequest>> _loadRequests() async {
    _isLoading = true;
    notifyListeners();

    try {
      final profileRes = await _authRepository.getProfile();
      final enabled =
          profileRes.getOrNull()?.activityPub ?? isActivityPubEnabled;
      if (!enabled) {
        requests = [];
        return requests;
      }

      final res = await _apiClient.getFollowRequests();
      res.fold(
        (list) => requests = list,
        (_) {},
      );
      return requests;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Result<FollowRequest>> _acceptRequest(int id) async {
    if (acceptingIds.contains(id)) {
      return Failure(Exception('Already accepting'));
    }

    acceptingIds.add(id);
    notifyListeners();

    final res = await _apiClient.acceptFollowRequest(id);
    acceptingIds.remove(id);
    if (res.isSuccess()) {
      requests.removeWhere((r) => r.id == id);
    }
    notifyListeners();
    return res;
  }
}

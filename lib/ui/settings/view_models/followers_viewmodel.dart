import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/follow_request/follow_request.dart';
import 'package:aepyornis_app/domain/models/social/following_entry.dart';
import 'package:aepyornis_app/domain/models/social/profile_block.dart';

class FollowersViewModel extends ChangeNotifier {
  FollowersViewModel({
    required AuthRepository authRepository,
    required ApiClient apiClient,
  })  : _authRepository = authRepository,
        _apiClient = apiClient {
    loadRequests = Command.createAsyncNoParam(_loadRequests, initialValue: []);
    acceptRequest = Command.createAsync(_acceptRequest, initialValue: null);
    rejectRequest = Command.createAsync(_rejectRequest, initialValue: null);
  }

  final AuthRepository _authRepository;
  final ApiClient _apiClient;

  late Command<void, List<FollowRequest>> loadRequests;
  late Command<int, Result<FollowRequest>?> acceptRequest;
  late Command<int, Result<FollowRequest>?> rejectRequest;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool isLoadingFollowers = false;
  bool isLoadingFollowing = false;
  bool isLoadingBlocks = false;

  bool _activityPubEnabled = false;
  bool get isActivityPubEnabled =>
      _activityPubEnabled ||
      (_authRepository.currentUser?.activityPub ?? false);

  List<FollowRequest> requests = [];
  List<FollowRequest> followers = [];
  List<FollowingEntry> following = [];
  List<ProfileBlock> blocks = [];

  String followersQuery = '';
  String followingQuery = '';
  int _followersPage = 1;
  int _followersTotalPages = 1;
  int _followingPage = 1;
  int _followingTotalPages = 1;

  bool get hasMoreFollowers => _followersPage < _followersTotalPages;
  bool get hasMoreFollowing => _followingPage < _followingTotalPages;

  final Set<int> acceptingIds = {};
  final Set<int> rejectingIds = {};
  final Set<int> removingFollowerIds = {};
  final Set<String> unfollowingHandles = {};
  final Set<int> deletingBlockIds = {};

  String? resolveUrl(String? path) => _apiClient.resolveUrl(path);
  Map<String, String>? headersForUrl(String? url) =>
      _apiClient.headersForUrl(url);

  Future<void> loadAll() async {
    await loadRequests.runAsync();
    if (isActivityPubEnabled) {
      await Future.wait([
        loadFollowers(),
        loadFollowing(),
        loadBlocks(),
      ]);
    }
  }

  Future<List<FollowRequest>> _loadRequests() async {
    _isLoading = true;
    notifyListeners();

    try {
      final profileRes = await _authRepository.getProfile();
      _activityPubEnabled = profileRes.getOrNull()?.activityPub ??
          (_authRepository.currentUser?.activityPub ?? false);
      if (!_activityPubEnabled) {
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
      loadFollowers();
    }
    notifyListeners();
    return res;
  }

  Future<Result<FollowRequest>> _rejectRequest(int id) async {
    if (rejectingIds.contains(id)) {
      return Failure(Exception('Already rejecting'));
    }

    rejectingIds.add(id);
    notifyListeners();

    final res = await _apiClient.rejectFollowRequest(id);
    rejectingIds.remove(id);
    if (res.isSuccess()) {
      requests.removeWhere((r) => r.id == id);
    }
    notifyListeners();
    return res;
  }

  Future<void> loadFollowers({String? query}) async {
    if (query != null) {
      followersQuery = query.trim();
    }
    _followersPage = 1;
    _followersTotalPages = 1;
    isLoadingFollowers = true;
    notifyListeners();

    final res = await _apiClient.getFollowers(
      page: 1,
      perPage: 25,
      q: followersQuery.isEmpty ? null : followersQuery,
    );
    res.fold(
      (page) {
        followers = page.items;
        _followersTotalPages = page.totalPages;
      },
      (_) {},
    );
    isLoadingFollowers = false;
    notifyListeners();
  }

  Future<void> loadMoreFollowers() async {
    if (isLoadingFollowers || !hasMoreFollowers) return;
    isLoadingFollowers = true;
    notifyListeners();
    final nextPage = _followersPage + 1;
    final res = await _apiClient.getFollowers(
      page: nextPage,
      perPage: 25,
      q: followersQuery.isEmpty ? null : followersQuery,
    );
    res.fold(
      (page) {
        followers = [...followers, ...page.items];
        _followersPage = nextPage;
        _followersTotalPages = page.totalPages;
      },
      (_) {},
    );
    isLoadingFollowers = false;
    notifyListeners();
  }

  Future<Result<void>> removeFollower(int id) async {
    if (removingFollowerIds.contains(id)) {
      return Failure(Exception('Already removing'));
    }
    removingFollowerIds.add(id);
    notifyListeners();
    final res = await _apiClient.removeFollower(id);
    removingFollowerIds.remove(id);
    if (res.isSuccess()) {
      followers.removeWhere((f) => f.id == id);
    }
    notifyListeners();
    return res;
  }

  Future<void> loadFollowing({String? query}) async {
    if (query != null) {
      followingQuery = query.trim();
    }
    _followingPage = 1;
    _followingTotalPages = 1;
    isLoadingFollowing = true;
    notifyListeners();

    final res = await _apiClient.getFollowing(
      page: 1,
      perPage: 25,
      q: followingQuery.isEmpty ? null : followingQuery,
    );
    res.fold(
      (page) {
        following = page.items;
        _followingTotalPages = page.totalPages;
      },
      (_) {},
    );
    isLoadingFollowing = false;
    notifyListeners();
  }

  Future<void> loadMoreFollowing() async {
    if (isLoadingFollowing || !hasMoreFollowing) return;
    isLoadingFollowing = true;
    notifyListeners();
    final nextPage = _followingPage + 1;
    final res = await _apiClient.getFollowing(
      page: nextPage,
      perPage: 25,
      q: followingQuery.isEmpty ? null : followingQuery,
    );
    res.fold(
      (page) {
        following = [...following, ...page.items];
        _followingPage = nextPage;
        _followingTotalPages = page.totalPages;
      },
      (_) {},
    );
    isLoadingFollowing = false;
    notifyListeners();
  }

  Future<Result<void>> unfollowEntry(FollowingEntry entry) async {
    final handle = entry.profile?.handle.trim().isNotEmpty == true
        ? entry.profile!.handle.trim()
        : (entry.profile?.username.trim() ?? '');
    if (handle.isEmpty || unfollowingHandles.contains(handle)) {
      return Failure(Exception('Missing handle'));
    }
    unfollowingHandles.add(handle);
    notifyListeners();
    final res = await _apiClient.unfollowUserByHandle(handle);
    unfollowingHandles.remove(handle);
    if (res.isSuccess()) {
      following.removeWhere((f) => f.id == entry.id);
    }
    notifyListeners();
    return res;
  }

  Future<void> loadBlocks() async {
    isLoadingBlocks = true;
    notifyListeners();
    final res = await _apiClient.getBlocks();
    res.fold(
      (list) => blocks = list,
      (_) {},
    );
    isLoadingBlocks = false;
    notifyListeners();
  }

  Future<Result<void>> deleteBlock(int id) async {
    if (deletingBlockIds.contains(id)) {
      return Failure(Exception('Already removing'));
    }
    deletingBlockIds.add(id);
    notifyListeners();
    final res = await _apiClient.deleteBlock(id);
    deletingBlockIds.remove(id);
    if (res.isSuccess()) {
      blocks.removeWhere((b) => b.id == id);
    }
    notifyListeners();
    return res;
  }
}

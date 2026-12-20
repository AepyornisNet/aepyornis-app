import 'package:flutter/foundation.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';

class UserSearchViewModel extends ChangeNotifier {
  UserSearchViewModel({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  bool isLoading = false;
  String? errorMessage;
  String lastQuery = '';
  List<ActivityPubProfileSummary> results = [];
  final Set<String> togglingFollowHandles = {};

  String? resolveUrl(String? path) => _apiClient.resolveUrl(path);
  Map<String, String>? headersForUrl(String? url) =>
      _apiClient.headersForUrl(url);

  Future<void> search(String query) async {
    final trimmed = query.trim();
    lastQuery = trimmed;
    if (trimmed.isEmpty) {
      results = [];
      errorMessage = null;
      notifyListeners();
      return;
    }

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final res = await _apiClient.searchProfiles(trimmed);
    res.fold(
      (list) => results = list,
      (err) {
        results = [];
        errorMessage = err.toString();
      },
    );

    isLoading = false;
    notifyListeners();
  }

  Future<String?> toggleFollow(ActivityPubProfileSummary profile) async {
    final handle =
        profile.handle.isNotEmpty ? profile.handle : profile.username;
    if (handle.isEmpty || togglingFollowHandles.contains(handle)) return null;

    togglingFollowHandles.add(handle);
    notifyListeners();

    String? errMessage;
    if (profile.isApprovedFollow || profile.isPendingFollow) {
      final res = await _apiClient.unfollowUserByHandle(handle);
      res.fold(
        (_) => _replaceProfile(
          profile.copyWith(isFollowing: false, followStatus: 'none'),
        ),
        (err) => errMessage = err.toString(),
      );
    } else {
      final res = await _apiClient.followUserByHandle(handle);
      res.fold(
        (data) {
          final status = (data['follow_status'] as String?) ??
              (data['approved'] == false ? 'pending' : 'approved');
          _replaceProfile(
            profile.copyWith(
              isFollowing: status == 'approved',
              followStatus: status,
            ),
          );
        },
        (err) => errMessage = err.toString(),
      );
    }

    togglingFollowHandles.remove(handle);
    notifyListeners();
    return errMessage;
  }

  void _replaceProfile(ActivityPubProfileSummary updated) {
    final idx = results.indexWhere((r) => r.handle == updated.handle);
    if (idx >= 0) {
      results = List.of(results)..[idx] = updated;
    }
  }
}

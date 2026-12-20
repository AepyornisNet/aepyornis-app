import 'package:flutter/foundation.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';
import 'package:aepyornis_app/domain/models/social/profile_block.dart';

class UserProfileViewModel extends ChangeNotifier {
  UserProfileViewModel({
    required ApiClient apiClient,
    required this.handle,
  }) : _apiClient = apiClient;

  final ApiClient _apiClient;
  final String handle;

  ActivityPubProfileSummary? profile;
  List<RouteSegmentDetail> routeSegments = [];
  List<ProfileBlock> _blocks = [];

  bool isLoading = true;
  bool isLoadingSegments = false;
  bool isUpdatingFollow = false;
  bool isUpdatingModeration = false;
  String? errorMessage;

  String? resolveUrl(String? path) => _apiClient.resolveUrl(path);
  Map<String, String>? headersForUrl(String? url) =>
      _apiClient.headersForUrl(url);

  Future<void> load() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final res = await _apiClient.getUserProfileSummary(handle: handle);
    res.fold(
      (summary) => profile = summary,
      (err) => errorMessage = err.toString(),
    );

    isLoading = false;
    notifyListeners();

    if (profile != null) {
      await Future.wait([
        _loadRouteSegments(),
        _loadBlocks(),
      ]);
    }
  }

  Future<void> _loadRouteSegments() async {
    final targetHandle =
        profile?.handle.isNotEmpty == true ? profile!.handle : handle;
    isLoadingSegments = true;
    notifyListeners();

    final res = await _apiClient.getRouteSegments(
      filters: RouteSegmentFilterParams(handle: targetHandle),
      page: 1,
      perPage: 25,
    );
    res.fold(
      (page) => routeSegments = page.items,
      (_) {},
    );

    isLoadingSegments = false;
    notifyListeners();
  }

  Future<void> _loadBlocks() async {
    final res = await _apiClient.getBlocks();
    res.fold(
      (list) => _blocks = list,
      (_) {},
    );
  }

  Future<String?> toggleFollow() async {
    final current = profile;
    if (current == null || isUpdatingFollow) return null;
    final targetHandle =
        current.handle.isNotEmpty ? current.handle : current.username;
    if (targetHandle.isEmpty) return null;

    isUpdatingFollow = true;
    notifyListeners();

    String? errMessage;
    if (current.isApprovedFollow || current.isPendingFollow) {
      final res = await _apiClient.unfollowUserByHandle(targetHandle);
      res.fold(
        (_) {
          profile = current.copyWith(
            isFollowing: false,
            followStatus: 'none',
            followersCount:
                current.isApprovedFollow && current.followersCount > 0
                    ? current.followersCount - 1
                    : current.followersCount,
          );
        },
        (err) => errMessage = err.toString(),
      );
    } else {
      final res = await _apiClient.followUserByHandle(targetHandle);
      res.fold(
        (data) {
          final status = (data['follow_status'] as String?) ??
              (data['approved'] == false ? 'pending' : 'approved');
          profile = current.copyWith(
            isFollowing: status == 'approved',
            followStatus: status,
            followersCount: status == 'approved'
                ? current.followersCount + 1
                : current.followersCount,
          );
        },
        (err) => errMessage = err.toString(),
      );
    }

    isUpdatingFollow = false;
    notifyListeners();
    return errMessage;
  }

  Future<String?> toggleBlockType(String blockType) async {
    final current = profile;
    if (current == null || isUpdatingModeration) return null;
    final currentlyActive =
        blockType == 'block' ? current.isBlocked : current.isMuted;

    isUpdatingModeration = true;
    notifyListeners();

    String? errMessage;
    if (currentlyActive) {
      ProfileBlock? existing;
      for (final b in _blocks) {
        if (b.blockType == blockType &&
            (b.blockedProfileId == current.id ||
                b.profile?.handle == current.handle)) {
          existing = b;
          break;
        }
      }
      if (existing == null) {
        await _loadBlocks();
        for (final b in _blocks) {
          if (b.blockType == blockType &&
              (b.blockedProfileId == current.id ||
                  b.profile?.handle == current.handle)) {
            existing = b;
            break;
          }
        }
      }
      if (existing != null) {
        final res = await _apiClient.deleteBlock(existing.id);
        res.fold(
          (_) {
            _blocks.removeWhere((b) => b.id == existing!.id);
            profile = current.copyWith(
              isBlocked: blockType == 'block' ? false : current.isBlocked,
              isMuted: blockType == 'mute' ? false : current.isMuted,
            );
          },
          (err) => errMessage = err.toString(),
        );
      }
    } else {
      final res = await _apiClient.createBlock(
        profileId: current.id > 0 ? current.id : null,
        handle: current.handle.isNotEmpty ? current.handle : null,
        blockType: blockType,
      );
      res.fold(
        (created) {
          _blocks = [..._blocks, created];
          profile = current.copyWith(
            isBlocked: blockType == 'block' ? true : current.isBlocked,
            isMuted: blockType == 'mute' ? true : current.isMuted,
          );
        },
        (err) => errMessage = err.toString(),
      );
    }

    isUpdatingModeration = false;
    notifyListeners();
    return errMessage;
  }
}

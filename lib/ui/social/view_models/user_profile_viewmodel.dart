import 'package:flutter/foundation.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/statistics/statistics_repository.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';
import 'package:aepyornis_app/domain/models/social/profile_block.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/statistics/totals.dart';
import 'package:aepyornis_app/domain/models/user_summary/user_summary.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';

class UserProfileViewModel extends ChangeNotifier {
  UserProfileViewModel({
    required ApiClient apiClient,
    required this.handle,
    WorkoutRepository? workoutRepository,
    StatisticsRepository? statisticsRepository,
    AuthRepository? authRepository,
  })  : _apiClient = apiClient,
        _workoutRepository = workoutRepository,
        _statisticsRepository = statisticsRepository,
        _authRepository = authRepository;

  final ApiClient _apiClient;
  final WorkoutRepository? _workoutRepository;
  final StatisticsRepository? _statisticsRepository;
  final AuthRepository? _authRepository;
  final String handle;

  static const int _workoutPageSize = 10;

  ActivityPubProfileSummary? profile;
  List<RouteSegmentDetail> routeSegments = [];
  List<ProfileBlock> _blocks = [];
  List<Workout> workouts = [];
  List<Totals> totals = [];
  List<WorkoutRecord> records = [];
  List<UserSummary> followers = [];
  List<UserSummary> following = [];

  bool isLoading = true;
  bool isLoadingSegments = false;
  bool isLoadingMoreSegments = false;
  bool hasMoreSegments = false;
  int _segmentsPage = 1;
  bool isLoadingWorkouts = false;
  bool isLoadingMoreWorkouts = false;
  bool hasMoreWorkouts = true;
  bool isLoadingStats = false;
  bool isLoadingFollowers = false;
  bool isLoadingMoreFollowers = false;
  bool hasMoreFollowers = false;
  int _followersPage = 1;
  bool _followersLoaded = false;
  bool isLoadingFollowing = false;
  bool isLoadingMoreFollowing = false;
  bool hasMoreFollowing = false;
  int _followingPage = 1;
  bool _followingLoaded = false;
  bool isUpdatingFollow = false;
  bool isUpdatingModeration = false;
  String? errorMessage;

  final Map<int, List<WorkoutReply>> workoutReplies = {};
  final Map<int, bool> loadingReplies = {};
  final Map<int, bool> likingState = {};
  final Map<int, bool> replyingState = {};

  String? resolveUrl(String? path) => _apiClient.resolveUrl(path);
  Map<String, String>? headersForUrl(String? url) =>
      _apiClient.headersForUrl(url);

  String get _targetHandle =>
      profile?.handle.isNotEmpty == true ? profile!.handle : handle;

  bool isOwnWorkout(Workout workout) {
    final current = _authRepository?.currentUser;
    if (current != null) {
      if (workout.userID != null && current.id != null) {
        return workout.userID == current.id;
      }
      if (workout.user != null &&
          current.id != null &&
          workout.user!.id != null) {
        return workout.user!.id == current.id;
      }
      if (workout.user != null && current.username.isNotEmpty) {
        return workout.user!.username == current.username;
      }
    }
    return profile?.isOwn ?? false;
  }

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
      _followersLoaded = false;
      _followingLoaded = false;
      followers = [];
      following = [];
      final tasks = <Future<void>>[
        _loadWorkouts(reset: true),
        _loadRouteSegments(reset: true),
        _loadBlocks(),
      ];
      if (!profile!.isExternal) {
        tasks.add(_loadStats());
      } else {
        totals = [];
        records = [];
      }
      await Future.wait(tasks);
    }
  }

  Future<void> _loadWorkouts({required bool reset}) async {
    if (reset) {
      isLoadingWorkouts = true;
      hasMoreWorkouts = true;
      workouts = [];
      notifyListeners();
    } else {
      if (isLoadingWorkouts || isLoadingMoreWorkouts || !hasMoreWorkouts) {
        return;
      }
      isLoadingMoreWorkouts = true;
      notifyListeners();
    }

    final offset = reset ? 0 : workouts.length;
    final repo = _workoutRepository;
    final res = repo != null
        ? await repo.getRecentWorkouts(
            limit: _workoutPageSize,
            offset: offset,
            handle: _targetHandle,
          )
        : await _apiClient.getRecentWorkouts(
            limit: _workoutPageSize,
            offset: offset,
            handle: _targetHandle,
          );

    res.fold(
      (items) {
        if (reset) {
          workouts = items;
        } else {
          workouts = [...workouts, ...items];
        }
        hasMoreWorkouts = items.length >= _workoutPageSize;
      },
      (_) {
        hasMoreWorkouts = false;
      },
    );

    isLoadingWorkouts = false;
    isLoadingMoreWorkouts = false;
    notifyListeners();
  }

  Future<void> loadMoreWorkouts() => _loadWorkouts(reset: false);

  Future<void> _loadStats() async {
    isLoadingStats = true;
    notifyListeners();

    final statsRepo = _statisticsRepository;
    final targetHandle = _targetHandle;

    final totalsFuture = statsRepo != null
        ? statsRepo.getTotals(handle: targetHandle)
        : _apiClient.getTotals(handle: targetHandle);
    final recordsFuture = statsRepo != null
        ? statsRepo.getRecords(handle: targetHandle)
        : _apiClient.getRecords(handle: targetHandle);

    final results = await Future.wait([totalsFuture, recordsFuture]);
    (results[0] as dynamic).fold(
      (List<Totals> list) => totals = list,
      (_) => totals = [],
    );
    (results[1] as dynamic).fold(
      (List<WorkoutRecord> list) => records = list,
      (_) => records = [],
    );

    isLoadingStats = false;
    notifyListeners();
  }

  Future<void> _loadRouteSegments({required bool reset}) async {
    if (reset) {
      isLoadingSegments = true;
      _segmentsPage = 1;
      hasMoreSegments = false;
      routeSegments = [];
      notifyListeners();
    } else {
      if (isLoadingSegments || isLoadingMoreSegments || !hasMoreSegments) {
        return;
      }
      isLoadingMoreSegments = true;
      notifyListeners();
    }

    final pageToLoad = reset ? 1 : _segmentsPage + 1;
    final res = await _apiClient.getRouteSegments(
      filters: RouteSegmentFilterParams(handle: _targetHandle),
      page: pageToLoad,
      perPage: 25,
    );
    res.fold(
      (page) {
        routeSegments = reset ? page.items : [...routeSegments, ...page.items];
        _segmentsPage = page.page;
        hasMoreSegments = page.page < page.totalPages;
      },
      (_) {
        hasMoreSegments = false;
      },
    );

    isLoadingSegments = false;
    isLoadingMoreSegments = false;
    notifyListeners();
  }

  Future<void> loadMoreSegments() => _loadRouteSegments(reset: false);

  Future<void> ensureFollowersLoaded() async {
    if (_followersLoaded || isLoadingFollowers) return;
    await _loadFollowers(reset: true);
  }

  Future<void> loadMoreFollowers() => _loadFollowers(reset: false);

  Future<void> _loadFollowers({required bool reset}) async {
    if (reset) {
      isLoadingFollowers = true;
      _followersPage = 1;
      hasMoreFollowers = false;
      followers = [];
      notifyListeners();
    } else {
      if (isLoadingFollowers || isLoadingMoreFollowers || !hasMoreFollowers) {
        return;
      }
      isLoadingMoreFollowers = true;
      notifyListeners();
    }

    final pageToLoad = reset ? 1 : _followersPage + 1;
    final res = await _apiClient.getUserFollowers(
      handle: _targetHandle,
      page: pageToLoad,
      perPage: 20,
    );
    res.fold(
      (page) {
        followers = reset ? page.items : [...followers, ...page.items];
        _followersPage = page.page;
        hasMoreFollowers = page.page < page.totalPages;
        _followersLoaded = true;
      },
      (_) {
        hasMoreFollowers = false;
      },
    );

    isLoadingFollowers = false;
    isLoadingMoreFollowers = false;
    notifyListeners();
  }

  Future<void> ensureFollowingLoaded() async {
    if (_followingLoaded || isLoadingFollowing) return;
    await _loadFollowing(reset: true);
  }

  Future<void> loadMoreFollowing() => _loadFollowing(reset: false);

  Future<void> _loadFollowing({required bool reset}) async {
    if (reset) {
      isLoadingFollowing = true;
      _followingPage = 1;
      hasMoreFollowing = false;
      following = [];
      notifyListeners();
    } else {
      if (isLoadingFollowing || isLoadingMoreFollowing || !hasMoreFollowing) {
        return;
      }
      isLoadingMoreFollowing = true;
      notifyListeners();
    }

    final pageToLoad = reset ? 1 : _followingPage + 1;
    final res = await _apiClient.getUserFollowing(
      handle: _targetHandle,
      page: pageToLoad,
      perPage: 20,
    );
    res.fold(
      (page) {
        following = reset ? page.items : [...following, ...page.items];
        _followingPage = page.page;
        hasMoreFollowing = page.page < page.totalPages;
        _followingLoaded = true;
      },
      (_) {
        hasMoreFollowing = false;
      },
    );

    isLoadingFollowing = false;
    isLoadingMoreFollowing = false;
    notifyListeners();
  }

  Future<void> _loadBlocks() async {
    final res = await _apiClient.getBlocks();
    res.fold(
      (list) => _blocks = list,
      (_) {},
    );
  }

  Future<void> toggleLike(Workout workout) async {
    if (workout.id == null || likingState[workout.id] == true) return;
    final id = workout.id!;
    likingState[id] = true;
    notifyListeners();

    final repo = _workoutRepository;
    final result = workout.likedByMe
        ? (repo != null
            ? await repo.unlikeWorkout(id)
            : await _apiClient.unlikeWorkout(id))
        : (repo != null
            ? await repo.likeWorkout(id)
            : await _apiClient.likeWorkout(id));

    result.fold(
      (res) {
        final liked = res['liked'] == true;
        final likesCount = (res['likes_count'] as num?)?.toInt() ??
            (liked
                ? workout.likesCount + 1
                : (workout.likesCount > 0 ? workout.likesCount - 1 : 0));
        final index = workouts.indexWhere((w) => w.id == id);
        if (index >= 0) {
          workouts = List.of(workouts)
            ..[index] = workouts[index].copyWith(
              likedByMe: liked,
              likesCount: likesCount,
            );
        }
      },
      (_) {},
    );

    likingState[id] = false;
    notifyListeners();
  }

  Future<void> loadReplies(int workoutId) async {
    loadingReplies[workoutId] = true;
    notifyListeners();

    final repo = _workoutRepository;
    final result = repo != null
        ? await repo.getWorkoutReplies(workoutId)
        : await _apiClient.getWorkoutReplies(workoutId);
    result.fold(
      (replies) => workoutReplies[workoutId] = replies,
      (_) => workoutReplies[workoutId] = [],
    );

    loadingReplies[workoutId] = false;
    notifyListeners();
  }

  Future<bool> postReply(int workoutId, String content) async {
    if (content.trim().isEmpty || replyingState[workoutId] == true) {
      return false;
    }

    replyingState[workoutId] = true;
    notifyListeners();

    final repo = _workoutRepository;
    final result = repo != null
        ? await repo.createReply(workoutId, content.trim())
        : await _apiClient.createReply(workoutId, content.trim());
    var success = false;

    result.fold(
      (newReply) {
        final currentReplies = workoutReplies[workoutId] ?? [];
        workoutReplies[workoutId] = [newReply, ...currentReplies];
        final index = workouts.indexWhere((w) => w.id == workoutId);
        if (index >= 0) {
          workouts = List.of(workouts)
            ..[index] = workouts[index].copyWith(
              repliesCount: workouts[index].repliesCount + 1,
            );
        }
        success = true;
      },
      (_) => success = false,
    );

    replyingState[workoutId] = false;
    notifyListeners();
    return success;
  }

  bool canEditReply(WorkoutReply reply) {
    final currentId = _authRepository?.currentUser?.id;
    if (currentId == null) return false;
    return reply.userId == currentId || reply.user?.isOwn == true;
  }

  bool canDeleteReply(Workout workout, WorkoutReply reply) {
    if (canEditReply(reply)) return true;
    if (isOwnWorkout(workout)) return true;
    return _authRepository?.currentUser?.admin ?? false;
  }

  Future<bool> updateReply(int workoutId, int replyId, String content) async {
    if (content.trim().isEmpty) return false;
    final repo = _workoutRepository;
    final res = repo != null
        ? await repo.updateReply(workoutId, replyId, content.trim())
        : await _apiClient.updateWorkoutReply(
            workoutId, replyId, content.trim());
    var ok = false;
    res.fold(
      (updated) {
        final list = workoutReplies[workoutId];
        if (list != null) {
          final idx = list.indexWhere((r) => r.id == replyId);
          if (idx >= 0) {
            workoutReplies[workoutId] = List.of(list)..[idx] = updated;
          }
        }
        ok = true;
      },
      (_) {},
    );
    notifyListeners();
    return ok;
  }

  Future<bool> deleteReply(int workoutId, int replyId) async {
    final repo = _workoutRepository;
    final res = repo != null
        ? await repo.deleteReply(workoutId, replyId)
        : await _apiClient.deleteWorkoutReply(workoutId, replyId);
    var ok = false;
    res.fold(
      (_) {
        final list = workoutReplies[workoutId];
        if (list != null) {
          workoutReplies[workoutId] =
              list.where((r) => r.id != replyId).toList();
        }
        final idx = workouts.indexWhere((w) => w.id == workoutId);
        if (idx >= 0 && workouts[idx].repliesCount > 0) {
          workouts = List.of(workouts)
            ..[idx] = workouts[idx].copyWith(
              repliesCount: workouts[idx].repliesCount - 1,
            );
        }
        ok = true;
      },
      (_) {},
    );
    notifyListeners();
    return ok;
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

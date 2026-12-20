import 'package:command_it/command_it.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/app_info/app_info.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_like/workout_like.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';

class WorkoutDetailViewModel extends ChangeNotifier {
  WorkoutDetailViewModel({
    required WorkoutRepository workoutRepository,
    AuthRepository? authRepository,
    ApiClient? apiClient,
  })  : _workoutRepository = workoutRepository,
        _authRepository = authRepository,
        _apiClient = apiClient {
    loadWorkout = Command.createAsync(
      _loadWorkout,
      initialValue: null,
    );
  }

  final WorkoutRepository _workoutRepository;
  final AuthRepository? _authRepository;
  final ApiClient? _apiClient;

  Workout? _workout;
  Workout? get workout => _workout;

  AppInfo? _appInfo;
  bool get canRepublish {
    final w = _workout;
    final user = _authRepository?.currentUser;
    if (w == null || w.isRemote || !isCurrentOwner) return false;
    if (_appInfo != null && !_appInfo!.activityPubActive) return false;
    if (user == null || !user.activityPub) return false;
    return w.visibility != null && w.visibility!.isNotEmpty;
  }

  bool get isCurrentOwner =>
      _workout != null && _workout!.isOwnedBy(_authRepository?.currentUser);

  bool get isOwnReplyAllowed => _authRepository?.currentUser != null;

  List<WorkoutReply> replies = [];
  bool isLoadingReplies = false;
  bool isSubmittingReply = false;

  List<WorkoutLike> likes = [];
  bool isLoadingLikes = false;

  bool isTogglingLike = false;
  bool isUploadingPhotos = false;
  bool isRepublishing = false;
  final Set<int> deletingAttachmentIds = {};

  late Command<int, Result<void>?> loadWorkout;

  String? resolveUrl(String? path) => _apiClient?.resolveUrl(path) ?? path;
  Map<String, String>? headersForUrl(String? url) =>
      _apiClient?.headersForUrl(url);

  bool canEditReply(WorkoutReply reply) {
    final currentId = _authRepository?.currentUser?.id;
    if (currentId == null) return false;
    return reply.userId == currentId || reply.user?.isOwn == true;
  }

  bool canDeleteReply(WorkoutReply reply) {
    if (canEditReply(reply)) return true;
    if (isCurrentOwner) return true;
    return _authRepository?.currentUser?.admin ?? false;
  }

  Future<Result<void>> _loadWorkout(int id) async {
    if (_apiClient != null && _appInfo == null) {
      final infoRes = await _apiClient.getAppInfo();
      infoRes.fold((info) => _appInfo = info, (_) {});
    }

    final result = await _workoutRepository.getOne(id);
    if (result.isError()) {
      return Failure(
        result.exceptionOrNull() ?? Exception('Failed to fetch workout'),
      );
    }

    _workout = result.getOrThrow();
    notifyListeners();
    loadReplies();
    return const Success(0);
  }

  Future<void> loadReplies() async {
    final id = _workout?.id;
    if (id == null) return;
    isLoadingReplies = true;
    notifyListeners();

    final res = await _workoutRepository.getWorkoutReplies(id);
    res.fold(
      (list) => replies = list,
      (_) {},
    );
    isLoadingReplies = false;
    notifyListeners();
  }

  Future<bool> createReply(String content) async {
    final id = _workout?.id;
    if (id == null || content.trim().isEmpty || isSubmittingReply) {
      return false;
    }
    isSubmittingReply = true;
    notifyListeners();

    var ok = false;
    final res = await _workoutRepository.createReply(id, content.trim());
    res.fold(
      (reply) {
        replies = [reply, ...replies];
        if (_workout != null) {
          _workout = _workout!.copyWith(
            repliesCount: _workout!.repliesCount + 1,
          );
        }
        ok = true;
      },
      (_) {},
    );

    isSubmittingReply = false;
    notifyListeners();
    return ok;
  }

  Future<bool> updateReply(int replyId, String content) async {
    final id = _workout?.id;
    if (id == null || content.trim().isEmpty) return false;

    final res =
        await _workoutRepository.updateReply(id, replyId, content.trim());
    var ok = false;
    res.fold(
      (updated) {
        final idx = replies.indexWhere((r) => r.id == replyId);
        if (idx >= 0) {
          replies = List.of(replies)..[idx] = updated;
        }
        ok = true;
      },
      (_) {},
    );
    notifyListeners();
    return ok;
  }

  Future<bool> deleteReply(int replyId) async {
    final id = _workout?.id;
    if (id == null) return false;

    final res = await _workoutRepository.deleteReply(id, replyId);
    var ok = false;
    res.fold(
      (_) {
        replies = replies.where((r) => r.id != replyId).toList();
        if (_workout != null && _workout!.repliesCount > 0) {
          _workout = _workout!.copyWith(
            repliesCount: _workout!.repliesCount - 1,
          );
        }
        ok = true;
      },
      (_) {},
    );
    notifyListeners();
    return ok;
  }

  Future<void> toggleLike() async {
    final w = _workout;
    if (w?.id == null || isTogglingLike) return;

    isTogglingLike = true;
    notifyListeners();

    final res = w!.likedByMe
        ? await _workoutRepository.unlikeWorkout(w.id!)
        : await _workoutRepository.likeWorkout(w.id!);

    res.fold(
      (data) {
        final liked = data['liked'] == true;
        final likesCount = (data['likes_count'] as num?)?.toInt() ??
            (liked
                ? w.likesCount + 1
                : (w.likesCount > 0 ? w.likesCount - 1 : 0));
        _workout = w.copyWith(likedByMe: liked, likesCount: likesCount);
      },
      (_) {},
    );

    isTogglingLike = false;
    notifyListeners();
  }

  Future<void> loadLikes() async {
    final id = _workout?.id;
    if (id == null) return;
    isLoadingLikes = true;
    notifyListeners();

    final res = await _workoutRepository.getWorkoutLikes(id);
    res.fold(
      (list) => likes = list,
      (_) {},
    );
    isLoadingLikes = false;
    notifyListeners();
  }

  Future<Result<void>> uploadPhotos(List<PlatformFile> files) async {
    final w = _workout;
    if (w?.id == null || files.isEmpty || isUploadingPhotos) {
      return Failure(Exception('Cannot upload photos'));
    }

    isUploadingPhotos = true;
    notifyListeners();

    final res =
        await _workoutRepository.uploadWorkoutAttachments(w!.id!, files);
    res.fold(
      (updatedAttachments) {
        _workout = w.copyWith(attachments: updatedAttachments);
        _workoutRepository.addWorkout(_workout!);
      },
      (_) {},
    );

    isUploadingPhotos = false;
    notifyListeners();
    return res.map((_) => const Success(0));
  }

  Future<bool> deletePhoto(int attachmentId) async {
    final w = _workout;
    if (w?.id == null || deletingAttachmentIds.contains(attachmentId)) {
      return false;
    }

    deletingAttachmentIds.add(attachmentId);
    notifyListeners();

    var deleted = false;
    final res = await _workoutRepository.deleteWorkoutAttachment(
      w!.id!,
      attachmentId,
    );
    res.fold(
      (updatedAttachments) {
        _workout = w.copyWith(attachments: updatedAttachments);
        _workoutRepository.addWorkout(_workout!);
        deleted = true;
      },
      (_) {},
    );

    deletingAttachmentIds.remove(attachmentId);
    notifyListeners();
    return deleted;
  }

  Future<Result<String>> republishToActivityPub() async {
    final id = _workout?.id;
    if (id == null || isRepublishing) {
      return Failure(Exception('No workout loaded'));
    }
    isRepublishing = true;
    notifyListeners();

    final res = await _workoutRepository.republishWorkout(id);
    if (res.isSuccess() && _workout != null) {
      _workout = _workout!.copyWith(activityPubPublished: true);
    }

    isRepublishing = false;
    notifyListeners();
    return res;
  }

  Future<Result<void>> deleteWorkout() async {
    if (_workout?.id == null) {
      return Failure(Exception('No workout loaded'));
    }
    if (!isCurrentOwner) {
      return Failure(Exception('Cannot delete another user\'s workout'));
    }
    return _workoutRepository.deleteWorkout(_workout!.id!);
  }

  Future<Result<Workout>> toggleLock() async {
    if (_workout?.id == null) {
      return Failure(Exception('No workout loaded'));
    }
    if (!isCurrentOwner) {
      return Failure(Exception('Cannot lock another user\'s workout'));
    }
    final result = await _workoutRepository.toggleWorkoutLock(_workout!.id!);
    if (result.isSuccess()) {
      _workout = result.getOrThrow();
      notifyListeners();
      loadWorkout.run(_workout!.id!);
    }
    return result;
  }

  Future<Result<void>> refreshWorkout() async {
    if (_workout?.id == null) {
      return Failure(Exception('No workout loaded'));
    }
    if (!isCurrentOwner) {
      return Failure(Exception('Cannot refresh another user\'s workout'));
    }
    final result = await _workoutRepository.refreshWorkout(_workout!.id!);
    if (result.isSuccess()) {
      loadWorkout.run(_workout!.id!);
    }
    return result;
  }
}

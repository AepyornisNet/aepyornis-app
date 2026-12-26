import 'package:command_it/command_it.dart';
import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';

class RouteSegmentDetailViewModel extends ChangeNotifier {
  RouteSegmentDetailViewModel({
    required ApiClient apiClient,
    required this.segmentId,
    AuthRepository? authRepository,
  })  : _apiClient = apiClient,
        _authRepository = authRepository {
    loadSegment = Command.createAsyncNoParam(_loadSegment, initialValue: null);
    toggleLike = Command.createAsyncNoParam(_toggleLike, initialValue: null);
    downloadGpx = Command.createAsyncNoParam(_downloadGpx, initialValue: null);
    updateSegment = Command.createAsync(_updateSegment, initialValue: null);
    refreshSegment =
        Command.createAsyncNoParam(_refreshSegment, initialValue: null);
    findMatches = Command.createAsyncNoParam(_findMatches, initialValue: null);
    deleteSegment =
        Command.createAsyncNoParam(_deleteSegment, initialValue: null);
  }

  final ApiClient _apiClient;
  final AuthRepository? _authRepository;
  final int segmentId;

  String? resolveUrl(String? path) => _apiClient.resolveUrl(path);
  Map<String, String>? headersForUrl(String? url) =>
      _apiClient.headersForUrl(url);

  bool canDeleteReply(WorkoutReply reply) {
    final currentId = _authRepository?.currentUser?.id;
    if (currentId != null &&
        (reply.userId == currentId || reply.user?.isOwn == true)) {
      return true;
    }
    final seg = segment;
    if (seg != null && seg.canEdit) return true;
    return _authRepository?.currentUser?.admin ?? false;
  }

  late Command<void, Result<RouteSegmentDetail>?> loadSegment;
  late Command<void, Result<void>?> toggleLike;
  late Command<void, Result<Uint8List>?> downloadGpx;
  late Command<Map<String, dynamic>, Result<RouteSegmentDetail>?> updateSegment;
  late Command<void, Result<String>?> refreshSegment;
  late Command<void, Result<String>?> findMatches;
  late Command<void, Result<void>?> deleteSegment;

  RouteSegmentDetail? segment;
  List<RouteSegmentMatch> matches = [];
  List<WorkoutReply> replies = [];
  String matchesSort = 'best';
  bool isLoading = true;
  bool isLoadingMatches = false;
  bool isLoadingMoreMatches = false;
  bool isLoadingReplies = false;
  bool isSubmittingReply = false;
  int _matchesPage = 1;
  int _matchesTotalPages = 1;
  bool get hasMoreMatches => _matchesPage < _matchesTotalPages;
  String? errorMessage;

  Future<Result<RouteSegmentDetail>> _loadSegment() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final res = await _apiClient.getRouteSegment(segmentId);
    res.fold(
      (detail) {
        segment = detail;
      },
      (err) {
        errorMessage = err.toString();
      },
    );

    isLoading = false;
    notifyListeners();

    if (res.isSuccess()) {
      await Future.wait([
        loadMatches(sort: matchesSort),
        loadReplies(),
      ]);
    }

    return res;
  }

  Future<void> loadReplies() async {
    isLoadingReplies = true;
    notifyListeners();
    final res = await _apiClient.getRouteSegmentReplies(segmentId);
    res.fold(
      (page) => replies = page.items,
      (_) {},
    );
    isLoadingReplies = false;
    notifyListeners();
  }

  Future<bool> createReply(String content) async {
    if (content.trim().isEmpty || isSubmittingReply) return false;
    isSubmittingReply = true;
    notifyListeners();

    var ok = false;
    final res = await _apiClient.createRouteSegmentReply(
      segmentId,
      content.trim(),
    );
    res.fold(
      (reply) {
        replies = [reply, ...replies];
        if (segment != null) {
          segment = segment!.copyWith(repliesCount: segment!.repliesCount + 1);
        }
        ok = true;
      },
      (_) {},
    );

    isSubmittingReply = false;
    notifyListeners();
    return ok;
  }

  Future<bool> deleteReply(int replyId) async {
    final res = await _apiClient.deleteRouteSegmentReply(segmentId, replyId);
    var ok = false;
    res.fold(
      (_) {
        replies = replies.where((r) => r.id != replyId).toList();
        if (segment != null && segment!.repliesCount > 0) {
          segment = segment!.copyWith(repliesCount: segment!.repliesCount - 1);
        }
        ok = true;
      },
      (_) {},
    );
    notifyListeners();
    return ok;
  }

  Future<void> loadMatches({String sort = 'best'}) async {
    matchesSort = sort;
    _matchesPage = 1;
    _matchesTotalPages = 1;
    isLoadingMatches = true;
    notifyListeners();

    final res = await _apiClient.getRouteSegmentMatches(
      segmentId,
      page: 1,
      perPage: 20,
      sort: sort,
    );
    res.fold(
      (data) {
        matches = data.items;
        _matchesTotalPages = data.totalPages;
      },
      (_) {},
    );

    isLoadingMatches = false;
    notifyListeners();
  }

  Future<void> loadMoreMatches() async {
    if (isLoadingMatches || isLoadingMoreMatches || !hasMoreMatches) {
      return;
    }

    isLoadingMoreMatches = true;
    notifyListeners();

    final nextPage = _matchesPage + 1;
    final res = await _apiClient.getRouteSegmentMatches(
      segmentId,
      page: nextPage,
      perPage: 20,
      sort: matchesSort,
    );
    res.fold(
      (data) {
        matches = [...matches, ...data.items];
        _matchesPage = nextPage;
        _matchesTotalPages = data.totalPages;
      },
      (_) {},
    );

    isLoadingMoreMatches = false;
    notifyListeners();
  }

  Future<Result<void>> _toggleLike() async {
    final seg = segment;
    if (seg == null) return Failure(Exception('Not loaded'));

    final res = await _apiClient.setRouteSegmentLike(
      segmentId,
      like: !seg.hasLiked,
    );
    res.fold(
      (data) {
        segment = seg.copyWith(
          hasLiked: data.liked,
          likeCount: data.likeCount,
        );
        notifyListeners();
      },
      (_) {},
    );
    return res.map((_) => const Success(0));
  }

  Future<Result<Uint8List>> _downloadGpx() {
    return _apiClient.downloadRouteSegment(segmentId);
  }

  Future<Result<RouteSegmentDetail>> _updateSegment(
    Map<String, dynamic> payload,
  ) async {
    final res = await _apiClient.updateRouteSegment(segmentId, payload);
    if (res.isSuccess()) {
      await _loadSegment();
    }
    return res;
  }

  Future<Result<String>> _refreshSegment() async {
    final res = await _apiClient.refreshRouteSegment(segmentId);
    if (res.isSuccess()) {
      await _loadSegment();
    }
    return res;
  }

  Future<Result<String>> _findMatches() async {
    final res = await _apiClient.findRouteSegmentMatches(segmentId);
    if (res.isSuccess()) {
      await _loadSegment();
    }
    return res;
  }

  Future<Result<void>> _deleteSegment() {
    return _apiClient.deleteRouteSegment(segmentId);
  }
}

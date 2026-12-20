import 'package:flutter_test/flutter_test.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/api/model/paginated_result.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_detail.dart';
import 'package:aepyornis_app/domain/models/route_segment/route_segment_map.dart';
import 'package:aepyornis_app/domain/models/social/activitypub_profile_summary.dart';
import 'package:aepyornis_app/domain/models/social/profile_block.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/statistics/totals.dart';
import 'package:aepyornis_app/domain/models/user_summary/user_summary.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/ui/social/view_models/user_profile_viewmodel.dart';

class _FakeApiClient extends Fake implements ApiClient {
  _FakeApiClient({required this.profile});

  final ActivityPubProfileSummary profile;
  int totalsCalls = 0;
  int recordsCalls = 0;
  int followersCalls = 0;
  int followingCalls = 0;
  final List<String?> workoutHandles = [];
  final List<int> workoutOffsets = [];

  @override
  String? resolveUrl(String? path) => path;

  @override
  Map<String, String>? headersForUrl(String? url) => null;

  @override
  Future<Result<ActivityPubProfileSummary>> getUserProfileSummary({
    String? handle,
  }) async =>
      Success(profile);

  @override
  Future<Result<List<Workout>>> getRecentWorkouts({
    int limit = 10,
    int offset = 0,
    String scope = 'following',
    String? handle,
  }) async {
    workoutHandles.add(handle);
    workoutOffsets.add(offset);
    if (offset > 0) return const Success([]);
    return Success(
      List.generate(
        limit,
        (i) => Workout(
          id: i + 1,
          name: 'Run ${i + 1}',
          date: DateTime.utc(2026, 12, 1, 8, 0),
          type: WorkoutType.running_,
        ),
      ),
    );
  }

  @override
  Future<Result<PaginatedResult<RouteSegmentDetail>>> getRouteSegments({
    RouteSegmentFilterParams? filters,
    int page = 1,
    int perPage = 25,
  }) async =>
      const Success(
        PaginatedResult<RouteSegmentDetail>(
          items: <RouteSegmentDetail>[],
          totalCount: 0,
          page: 1,
          perPage: 25,
          totalPages: 1,
        ),
      );

  @override
  Future<Result<PaginatedResult<UserSummary>>> getUserFollowers({
    String? handle,
    int page = 1,
    int perPage = 20,
  }) async {
    followersCalls++;
    return Success(
      PaginatedResult<UserSummary>(
        items: [
          UserSummary(
            id: page,
            username: 'follower$page',
            name: 'Follower $page',
            handle: '@follower$page@example.com',
          ),
        ],
        totalCount: 2,
        page: page,
        perPage: perPage,
        totalPages: 2,
      ),
    );
  }

  @override
  Future<Result<PaginatedResult<UserSummary>>> getUserFollowing({
    String? handle,
    int page = 1,
    int perPage = 20,
  }) async {
    followingCalls++;
    return Success(
      PaginatedResult<UserSummary>(
        items: [
          UserSummary(
            id: page + 10,
            username: 'following$page',
            name: 'Following $page',
            handle: '@following$page@example.com',
          ),
        ],
        totalCount: 1,
        page: page,
        perPage: perPage,
        totalPages: 1,
      ),
    );
  }

  @override
  Future<Result<List<ProfileBlock>>> getBlocks({String? blockType}) async =>
      const Success(<ProfileBlock>[]);

  @override
  Future<Result<List<Totals>>> getTotals({String? handle}) async {
    totalsCalls++;
    return const Success([
      Totals(
        workoutType: 'running',
        workouts: 12,
        distance: 105400,
        duration: 36000,
        up: 1200,
      ),
    ]);
  }

  @override
  Future<Result<List<WorkoutRecord>>> getRecords({String? handle}) async {
    recordsCalls++;
    return const Success([
      WorkoutRecord(
        workoutType: 'running',
        distance: RecordEntry(value: 21100, workoutId: 42),
      ),
    ]);
  }
}

void main() {
  test('Totals.fromJson parses backend payload', () {
    final total = Totals.fromJson({
      'workout_type': 'cycling',
      'workouts': 5,
      'distance': 123456.7,
      'duration': 7200,
      'up': 850.5,
      'down': 840.0,
    });

    expect(total.workoutType, 'cycling');
    expect(total.workouts, 5);
    expect(total.distance, 123456.7);
    expect(total.duration, 7200);
    expect(total.up, 850.5);
    expect(total.down, 840.0);
  });

  test('UserProfileViewModel loads workouts, totals and records for local user',
      () async {
    final client = _FakeApiClient(
      profile: const ActivityPubProfileSummary(
        id: 1,
        username: 'alice',
        name: 'Alice',
        handle: '@alice@example.com',
        actorUrl: 'https://example.com/ap/users/alice',
        isExternal: false,
      ),
    );
    final vm = UserProfileViewModel(
      apiClient: client,
      handle: '@alice@example.com',
    );

    await vm.load();

    expect(vm.profile?.username, 'alice');
    expect(vm.workouts.length, 10);
    expect(vm.hasMoreWorkouts, isTrue);
    expect(client.workoutHandles, ['@alice@example.com']);
    expect(client.totalsCalls, 1);
    expect(client.recordsCalls, 1);
    expect(vm.totals.length, 1);
    expect(vm.records.length, 1);

    await vm.loadMoreWorkouts();
    expect(client.workoutOffsets, [0, 10]);
    expect(vm.hasMoreWorkouts, isFalse);

    await vm.ensureFollowersLoaded();
    expect(client.followersCalls, 1);
    expect(vm.followers.length, 1);
    expect(vm.hasMoreFollowers, isTrue);

    await vm.loadMoreFollowers();
    expect(client.followersCalls, 2);
    expect(vm.followers.length, 2);
    expect(vm.hasMoreFollowers, isFalse);

    await vm.ensureFollowingLoaded();
    expect(client.followingCalls, 1);
    expect(vm.following.length, 1);
    expect(vm.hasMoreFollowing, isFalse);
  });

  test('UserProfileViewModel skips totals and records for external user',
      () async {
    final client = _FakeApiClient(
      profile: const ActivityPubProfileSummary(
        id: 0,
        username: 'bob',
        name: 'Bob',
        handle: '@bob@remote.social',
        actorUrl: 'https://remote.social/users/bob',
        isExternal: true,
      ),
    );
    final vm = UserProfileViewModel(
      apiClient: client,
      handle: '@bob@remote.social',
    );

    await vm.load();

    expect(vm.workouts.length, 10);
    expect(client.totalsCalls, 0);
    expect(client.recordsCalls, 0);
    expect(vm.totals, isEmpty);
    expect(vm.records, isEmpty);
  });
}

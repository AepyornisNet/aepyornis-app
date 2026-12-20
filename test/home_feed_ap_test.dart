import 'package:flutter_test/flutter_test.dart';
import 'package:result_dart/result_dart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/health_connect/health_connect_service.dart';
import 'package:aepyornis_app/data/services/shared_preferences_service.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/ui/home/view_models/home_viewmodel.dart';

class _FakeAuthRepo extends AuthRepository {
  @override
  User? get currentUser => const User(id: 1, username: 'alice');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeMeasurementRepo implements MeasurementRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHealthConnectService extends HealthConnectService {}

class _FakeWorkoutRepo implements WorkoutRepository {
  final List<String> calls = [];
  List<Workout> feedWorkouts = [];

  @override
  Future<Result<List<Workout>>> getRecentWorkouts({
    int limit = 10,
    int offset = 0,
    String scope = 'following',
    String? handle,
  }) async =>
      Success(offset == 0 ? feedWorkouts : []);

  @override
  Future<Result<Map<String, dynamic>>> likeWorkout(int workoutId) async {
    calls.add('like:$workoutId');
    return Success({'workout_id': workoutId, 'likes_count': 1, 'liked': true});
  }

  @override
  Future<Result<Map<String, dynamic>>> unlikeWorkout(int workoutId) async {
    calls.add('unlike:$workoutId');
    return Success({'workout_id': workoutId, 'likes_count': 0, 'liked': false});
  }

  @override
  Future<Result<WorkoutReply>> updateReply(
      int workoutId, int replyId, String content) async {
    calls.add('updateReply:$workoutId:$replyId');
    return Success(WorkoutReply(id: replyId, userId: 1, content: content));
  }

  @override
  Future<Result<void>> deleteReply(int workoutId, int replyId) async {
    calls.add('deleteReply:$workoutId:$replyId');
    return const Success(0);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeApiClient extends ApiClient {
  Future<Result<List<T>>> _empty<T>() async => Success(<T>[]);

  @override
  dynamic noSuchMethod(Invocation invocation) => _empty<Never>();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('HomeViewModel AP social interactions', () {
    test('toggleLike calls likeWorkout then unlikeWorkout', () async {
      final workoutRepo = _FakeWorkoutRepo()
        ..feedWorkouts = [
          Workout(
            id: 10,
            userID: 2,
            date: DateTime.utc(2026, 12, 20),
            name: 'Remote Ride',
            type: WorkoutType.cycling_,
            isRemote: true,
            likedByMe: false,
            likesCount: 0,
          ),
        ];

      final vm = HomeViewModel(
        authRepository: _FakeAuthRepo(),
        measurementRepository: _FakeMeasurementRepo(),
        sharedPreferencesService: SharedPreferencesService(),
        healthConnectService: _FakeHealthConnectService(),
        workoutRepository: workoutRepo,
        apiClient: _FakeApiClient(),
      );

      await vm.loadInitialFeed();
      expect(vm.workouts.first.likedByMe, isFalse);

      await vm.toggleLike(vm.workouts.first);
      expect(workoutRepo.calls, ['like:10']);
      expect(vm.workouts.first.likedByMe, isTrue);
      expect(vm.workouts.first.likesCount, 1);

      await vm.toggleLike(vm.workouts.first);
      expect(workoutRepo.calls, ['like:10', 'unlike:10']);
      expect(vm.workouts.first.likedByMe, isFalse);
      expect(vm.workouts.first.likesCount, 0);
    });
  });
}

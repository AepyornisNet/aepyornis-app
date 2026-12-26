import 'package:flutter_test/flutter_test.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/ui/workout/create/view_models/workout_create_viewmodel.dart';

class _FakeAuthRepo extends Fake implements AuthRepository {
  _FakeAuthRepo(this._user);
  final User _user;

  @override
  User? get currentUser => _user;
}

class _FakeWorkoutRepo extends Fake implements WorkoutRepository {
  _FakeWorkoutRepo(this._workout);
  final Workout _workout;
  Map<String, dynamic>? lastUpdatePayload;

  @override
  Future<Result<List<Equipment>>> getEquipment() async => const Success([]);

  @override
  Future<Result<Workout>> getOne(int id) async => Success(_workout);

  @override
  Future<Result<Workout>> updateWorkout(
    int id,
    Map<String, dynamic> data,
  ) async {
    lastUpdatePayload = data;
    return Success(_workout);
  }
}

void main() {
  group('Workout Form Purge Confirmation (ab82926c)', () {
    test('showPurgeOption only activates when disabling previously stored data',
        () async {
      final workout = Workout.fromJson({
        'id': 12,
        'user_id': 1,
        'name': 'Morning Ride',
        'date': '2026-12-20T08:00:00Z',
        'type': 'cycling',
        'has_file': true,
        'store_original_file': true,
        'metric_preferences': {
          'heart-rate': {'store': true, 'visibility': ''},
          'power': {'store': false, 'visibility': 'public'},
        },
      });

      final repo = _FakeWorkoutRepo(workout);
      final vm = WorkoutCreateViewModel(
        workoutRepository: repo,
        authRepository: _FakeAuthRepo(const User(id: 1)),
      );

      await vm.loadWorkoutForEdit(12);

      // Initially nothing newly disabled -> purge option hidden
      expect(vm.hasOriginalFile, isTrue);
      expect(vm.willPurgeOriginalFile, isFalse);
      expect(vm.newlyDisabledMetricKeys, isEmpty);
      expect(vm.showPurgeOption, isFalse);

      // Submit without disabling anything -> purge_disabled_data omitted
      await vm.submitManualWorkout();
      expect(
          repo.lastUpdatePayload?.containsKey('purge_disabled_data'), isFalse);

      // Disabling a previously stored metric enables purge option
      vm.setMetricStore('heart-rate', false);
      expect(vm.newlyDisabledMetricKeys, ['heart-rate']);
      expect(vm.showPurgeOption, isTrue);

      // Also disabling storeOriginalFile sets willPurgeOriginalFile
      vm.setStoreOriginalFile(false);
      expect(vm.willPurgeOriginalFile, isTrue);
      expect(vm.showPurgeOption, isTrue);

      vm.setPurgeDisabledData(true);
      await vm.submitManualWorkout();
      expect(repo.lastUpdatePayload?['purge_disabled_data'], isTrue);
      expect(repo.lastUpdatePayload?['store_original_file'], isFalse);

      // Re-enabling both resets purge option and flag
      vm.setMetricStore('heart-rate', true);
      vm.setStoreOriginalFile(true);
      expect(vm.showPurgeOption, isFalse);
      expect(vm.purgeDisabledData, isFalse);
    });
  });
}

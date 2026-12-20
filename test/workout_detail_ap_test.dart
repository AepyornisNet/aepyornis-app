import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/data/repositories/workout/workout_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/data/services/app_platform_file.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_attachment/workout_attachment.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';
import 'package:aepyornis_app/ui/workout/detail/view_models/workout_detail_viewmodel.dart';

class _FakeAuthRepo extends AuthRepository {
  _FakeAuthRepo(this._user);

  final User _user;

  @override
  User? get currentUser => _user;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeWorkoutRepo implements WorkoutRepository {
  _FakeWorkoutRepo(this.workout);

  Workout workout;

  @override
  Future<Result<Workout>> getOne(int id) async => Success(workout);

  @override
  Future<Result<List<WorkoutReply>>> getWorkoutReplies(int workoutId) async =>
      const Success([]);

  @override
  Future<Result<List<WorkoutAttachment>>> uploadWorkoutAttachments(
    int workoutId,
    List<PlatformFile> files,
  ) async {
    return Success([
      const WorkoutAttachment(
        id: 50,
        kind: 'image',
        filename: 'photo.jpg',
        order: 1,
        url: '/api/v2/workouts/uuid/attachments/50?v=1',
      ),
    ]);
  }

  @override
  Future<Result<List<WorkoutAttachment>>> deleteWorkoutAttachment(
    int workoutId,
    int attachmentId,
  ) async =>
      const Success([]);

  @override
  Future<Result<String>> republishWorkout(int workoutId) async =>
      const Success('Workout republished to ActivityPub');

  @override
  void addWorkout(Workout workout) {
    this.workout = workout;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('WorkoutDetailViewModel AP & photos', () {
    ApiClient makeAppInfoClient({required bool apActive}) {
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v2/app-info') {
          return http.Response(
            jsonEncode({
              'results': {'activity_pub_active': apActive}
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });
      return ApiClient(httpClient: mockHttp)
        ..apiUrlProvider = (() => 'https://fit.example.com');
    }

    test('denies ownership and republish for remote workouts', () async {
      final remote = Workout(
        id: 5,
        userID: 1,
        date: DateTime.utc(2026, 12, 20),
        name: 'Remote Run',
        type: WorkoutType.running_,
        visibility: 'public',
        isRemote: true,
        remoteUrl: 'https://other.example/workouts/5',
      );
      final vm = WorkoutDetailViewModel(
        workoutRepository: _FakeWorkoutRepo(remote),
        authRepository: _FakeAuthRepo(
            const User(id: 1, username: 'alice', activityPub: true)),
        apiClient: makeAppInfoClient(apActive: true),
      );

      await vm.loadWorkout.runAsync(5);
      expect(vm.isCurrentOwner, isFalse);
      expect(vm.canRepublish, isFalse);
    });

    test(
        'allows republish, photo upload/delete, and reply permissions for owner',
        () async {
      final local = Workout(
        id: 6,
        userID: 1,
        date: DateTime.utc(2026, 12, 20),
        name: 'Local Run',
        type: WorkoutType.running_,
        visibility: 'public',
      );
      final vm = WorkoutDetailViewModel(
        workoutRepository: _FakeWorkoutRepo(local),
        authRepository: _FakeAuthRepo(
            const User(id: 1, username: 'alice', activityPub: true)),
        apiClient: makeAppInfoClient(apActive: true),
      );

      await vm.loadWorkout.runAsync(6);
      expect(vm.isCurrentOwner, isTrue);
      expect(vm.canRepublish, isTrue);

      final repRes = await vm.republishToActivityPub();
      expect(repRes.isSuccess(), isTrue);
      expect(vm.workout?.activityPubPublished, isTrue);

      final upRes = await vm.uploadPhotos([
        AppPlatformFile(
          name: 'photo.jpg',
          size: 3,
          bytes: Uint8List.fromList([1, 2, 3]),
        ),
      ]);
      expect(upRes.isSuccess(), isTrue);
      expect(vm.workout?.photoAttachments, hasLength(1));

      final deleted = await vm.deletePhoto(50);
      expect(deleted, isTrue);
      expect(vm.workout?.photoAttachments, isEmpty);

      const ownReply = WorkoutReply(id: 1, userId: 1, content: 'Mine');
      const otherReply = WorkoutReply(id: 2, userId: 99, content: 'Theirs');
      expect(vm.canEditReply(ownReply), isTrue);
      expect(vm.canEditReply(otherReply), isFalse);
      expect(vm.canDeleteReply(otherReply), isTrue);
    });
  });
}

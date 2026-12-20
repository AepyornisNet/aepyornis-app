import 'package:flutter_test/flutter_test.dart';
import 'package:aepyornis_app/domain/models/user/user.dart';
import 'package:aepyornis_app/domain/models/user_summary/user_summary.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_attachment/workout_attachment.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type.dart';

void main() {
  group('Workout AP & Attachment helpers', () {
    test('Workout.fromJson parses AP fields and separates attachments by kind',
        () {
      final workout = Workout.fromJson({
        'id': 42,
        'public_uuid': '11111111-2222-3333-4444-555555555555',
        'date': '2026-12-20T10:00:00Z',
        'name': 'Federated Trail Run',
        'type': 'running',
        'activity_pub_published': true,
        'is_remote': true,
        'remote_url': 'https://remote.example/workouts/99',
        'attachments': [
          {
            'id': 10,
            'kind': 'image',
            'filename': 'photo2.jpg',
            'order': 2,
            'url': '/api/v2/workouts/1111/attachments/10?v=2',
          },
          {
            'id': 11,
            'kind': 'route_image',
            'filename': 'route.png',
            'order': 0,
            'url': '/api/v2/workouts/1111/attachments/11?v=1',
          },
          {
            'id': 12,
            'kind': 'image',
            'filename': 'photo1.jpg',
            'order': 1,
            'url': '/api/v2/workouts/1111/attachments/12?v=3',
          },
        ],
      });

      expect(workout.publicUUID, '11111111-2222-3333-4444-555555555555');
      expect(workout.activityPubPublished, isTrue);
      expect(workout.isRemote, isTrue);
      expect(workout.remoteUrl, 'https://remote.example/workouts/99');
      expect(workout.apiRef, '11111111-2222-3333-4444-555555555555');
      expect(workout.routeImageAttachment?.id, 11);
      expect(workout.photoAttachments.map((p) => p.id).toList(), [12, 10]);
      expect(workout.routeImageAttachment?.isRouteImage, isTrue);
      expect(workout.photoAttachments.first.isPhoto, isTrue);
    });

    test(
        'WorkoutOwnership.isOwnedBy denies remote, external, and unknown owners',
        () {
      const localOwner = User(id: 7, username: 'alice');
      const otherUser = User(id: 8, username: 'bob');

      final remoteWorkout = Workout(
        id: 1,
        userID: 7,
        date: DateTime.utc(2026, 12, 20),
        name: 'Remote',
        type: WorkoutType.running_,
        isRemote: true,
      );
      expect(remoteWorkout.isOwnedBy(localOwner), isFalse);

      final externalAuthorWorkout = Workout(
        id: 2,
        userID: 7,
        user: const UserSummary(id: 7, isExternal: true),
        date: DateTime.utc(2026, 12, 20),
        name: 'External',
        type: WorkoutType.running_,
      );
      expect(externalAuthorWorkout.isOwnedBy(localOwner), isFalse);

      final ownerlessWorkout = Workout(
        id: 3,
        date: DateTime.utc(2026, 12, 20),
        name: 'Ownerless',
        type: WorkoutType.running_,
      );
      expect(ownerlessWorkout.isOwnedBy(localOwner), isFalse);
      expect(ownerlessWorkout.isOwnedBy(null), isFalse);

      final ownedWorkout = Workout(
        id: 4,
        userID: 7,
        date: DateTime.utc(2026, 12, 20),
        name: 'Mine',
        type: WorkoutType.running_,
      );
      expect(ownedWorkout.isOwnedBy(localOwner), isTrue);
      expect(ownedWorkout.isOwnedBy(otherUser), isFalse);
    });
  });
}

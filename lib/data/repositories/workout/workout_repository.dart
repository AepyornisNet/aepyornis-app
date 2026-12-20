import 'package:file_picker/file_picker.dart';
import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/domain/models/equipment/equipment.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/domain/models/workout_attachment/workout_attachment.dart';
import 'package:aepyornis_app/domain/models/workout_like/workout_like.dart';
import 'package:aepyornis_app/domain/models/workout_reply/workout_reply.dart';

abstract class WorkoutRepository {
  // Returns cached workouts if available
  List<Workout>? get cachedWorkouts;

  // Returns all [Workout]s
  Future<Result<List<Workout>>> getAll();

  // Fetches a single page of workouts for lazy loading
  Future<Result<List<Workout>>> getWorkoutsPage({int page = 1, int limit = 20});

  // Returns all [Workout]s
  Future<Result<Workout>> getOne(int id);

  // Fetches the full [Workout] list from the server and updates the local cache
  Future<Result<void>> updateWorkouts();

  // Adds a newly created or uploaded [Workout] to local repository cache
  void addWorkout(Workout workout);

  // Returns recent workouts for social feed
  Future<Result<List<Workout>>> getRecentWorkouts({
    int limit = 10,
    int offset = 0,
    String scope = 'following',
    String? handle,
  });

  // Likes a workout
  Future<Result<Map<String, dynamic>>> likeWorkout(int workoutId);

  // Unlikes a workout (and sends ActivityPub Undo for remote workouts)
  Future<Result<Map<String, dynamic>>> unlikeWorkout(int workoutId);

  // Fetches users who liked a workout
  Future<Result<List<WorkoutLike>>> getWorkoutLikes(int workoutId);

  // Fetches replies/comments for a workout
  Future<Result<List<WorkoutReply>>> getWorkoutReplies(int workoutId);

  // Posts a new reply/comment for a workout
  Future<Result<WorkoutReply>> createReply(int workoutId, String content);

  // Updates an existing reply/comment
  Future<Result<WorkoutReply>> updateReply(
      int workoutId, int replyId, String content);

  // Deletes a reply/comment
  Future<Result<void>> deleteReply(int workoutId, int replyId);

  // Republishes a workout to ActivityPub
  Future<Result<String>> republishWorkout(int workoutId);

  // Uploads photo attachments to a workout
  Future<Result<List<WorkoutAttachment>>> uploadWorkoutAttachments(
    int workoutId,
    List<PlatformFile> files,
  );

  // Deletes a photo attachment from a workout
  Future<Result<List<WorkoutAttachment>>> deleteWorkoutAttachment(
    int workoutId,
    int attachmentId,
  );

  // Creates a manual workout
  Future<Result<Workout>> createWorkoutManual(Map<String, dynamic> data);

  // Uploads one or more workout files (.fit, .gpx, .tcx, .zip)
  Future<Result<List<Workout>>> uploadWorkoutFiles({
    required List<PlatformFile> files,
    String? type,
    String? notes,
  });

  // Fetches available equipment
  Future<Result<List<Equipment>>> getEquipment();

  // Updates an existing workout
  Future<Result<Workout>> updateWorkout(int id, Map<String, dynamic> data);

  // Deletes a workout
  Future<Result<void>> deleteWorkout(int id);

  // Toggles lock state for a workout
  Future<Result<Workout>> toggleWorkoutLock(int id);

  // Refreshes processing for a workout with file
  Future<Result<void>> refreshWorkout(int id);
}

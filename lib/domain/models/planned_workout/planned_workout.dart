import 'package:freezed_annotation/freezed_annotation.dart';

part 'planned_workout.freezed.dart';
part 'planned_workout.g.dart';

@freezed
abstract class PlannedWorkout with _$PlannedWorkout {
  const factory PlannedWorkout({
    String? name,
    String? description,
    String? sport,
    @JsonKey(name: 'sub_sport') String? subSport,
    int? ftp,
    @JsonKey(name: 'max_heart_rate') int? maxHeartRate,
    @JsonKey(name: 'threshold_heart_rate') int? thresholdHeartRate,
    PlannedWorkoutCompliance? compliance,
    @Default([]) List<PlannedWorkoutStepExecution> steps,
  }) = _PlannedWorkout;

  factory PlannedWorkout.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutFromJson(json);
}

@freezed
abstract class PlannedWorkoutCompliance with _$PlannedWorkoutCompliance {
  const factory PlannedWorkoutCompliance({
    @JsonKey(name: 'in_target_percent') @Default(0.0) double inTargetPercent,
    @JsonKey(name: 'below_target_percent')
    @Default(0.0)
    double belowTargetPercent,
    @JsonKey(name: 'above_target_percent')
    @Default(0.0)
    double aboveTargetPercent,
    @JsonKey(name: 'total_targeted_duration')
    @Default(0.0)
    double totalTargetedDuration,
    @JsonKey(name: 'targeted_steps_count') @Default(0) int targetedStepsCount,
    @JsonKey(name: 'completed_steps_count') @Default(0) int completedStepsCount,
  }) = _PlannedWorkoutCompliance;

  factory PlannedWorkoutCompliance.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutComplianceFromJson(json);
}

@freezed
abstract class PlannedWorkoutTarget with _$PlannedWorkoutTarget {
  const factory PlannedWorkoutTarget({
    required String type,
    String? unit,
    int? zone,
    double? low,
    double? high,
    @JsonKey(name: 'resolved_low') double? resolvedLow,
    @JsonKey(name: 'resolved_high') double? resolvedHigh,
    @JsonKey(name: 'resolved_unit') String? resolvedUnit,
  }) = _PlannedWorkoutTarget;

  factory PlannedWorkoutTarget.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutTargetFromJson(json);
}

@freezed
abstract class PlannedWorkoutStepExecution with _$PlannedWorkoutStepExecution {
  const factory PlannedWorkoutStepExecution({
    required int index,
    @JsonKey(name: 'step_index') @Default(0) int stepIndex,
    String? name,
    String? notes,
    String? intensity,
    @JsonKey(name: 'duration_type') @Default('open') String durationType,
    @JsonKey(name: 'planned_duration') double? plannedDuration,
    @JsonKey(name: 'planned_distance') double? plannedDistance,
    PlannedWorkoutTarget? target,
    @JsonKey(name: 'secondary_target') PlannedWorkoutTarget? secondaryTarget,
    @JsonKey(name: 'start_index') int? startIndex,
    @JsonKey(name: 'end_index') int? endIndex,
    @JsonKey(name: 'start_time') String? startTime,
    @JsonKey(name: 'end_time') String? endTime,
    @JsonKey(name: 'actual_duration') @Default(0.0) double actualDuration,
    @JsonKey(name: 'actual_distance') @Default(0.0) double actualDistance,
    @JsonKey(name: 'actual_average') double? actualAverage,
    @Default('open') String status,
    @JsonKey(name: 'in_target_percent') double? inTargetPercent,
    @JsonKey(name: 'below_target_percent') double? belowTargetPercent,
    @JsonKey(name: 'above_target_percent') double? aboveTargetPercent,
  }) = _PlannedWorkoutStepExecution;

  factory PlannedWorkoutStepExecution.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutStepExecutionFromJson(json);
}

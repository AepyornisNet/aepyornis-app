// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'planned_workout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlannedWorkout _$PlannedWorkoutFromJson(Map<String, dynamic> json) =>
    _PlannedWorkout(
      name: json['name'] as String?,
      description: json['description'] as String?,
      sport: json['sport'] as String?,
      subSport: json['sub_sport'] as String?,
      ftp: (json['ftp'] as num?)?.toInt(),
      maxHeartRate: (json['max_heart_rate'] as num?)?.toInt(),
      thresholdHeartRate: (json['threshold_heart_rate'] as num?)?.toInt(),
      compliance: json['compliance'] == null
          ? null
          : PlannedWorkoutCompliance.fromJson(
              json['compliance'] as Map<String, dynamic>),
      steps: (json['steps'] as List<dynamic>?)
              ?.map((e) => PlannedWorkoutStepExecution.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PlannedWorkoutToJson(_PlannedWorkout instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'sport': instance.sport,
      'sub_sport': instance.subSport,
      'ftp': instance.ftp,
      'max_heart_rate': instance.maxHeartRate,
      'threshold_heart_rate': instance.thresholdHeartRate,
      'compliance': instance.compliance,
      'steps': instance.steps,
    };

_PlannedWorkoutCompliance _$PlannedWorkoutComplianceFromJson(
        Map<String, dynamic> json) =>
    _PlannedWorkoutCompliance(
      inTargetPercent: (json['in_target_percent'] as num?)?.toDouble() ?? 0.0,
      belowTargetPercent:
          (json['below_target_percent'] as num?)?.toDouble() ?? 0.0,
      aboveTargetPercent:
          (json['above_target_percent'] as num?)?.toDouble() ?? 0.0,
      totalTargetedDuration:
          (json['total_targeted_duration'] as num?)?.toDouble() ?? 0.0,
      targetedStepsCount: (json['targeted_steps_count'] as num?)?.toInt() ?? 0,
      completedStepsCount:
          (json['completed_steps_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PlannedWorkoutComplianceToJson(
        _PlannedWorkoutCompliance instance) =>
    <String, dynamic>{
      'in_target_percent': instance.inTargetPercent,
      'below_target_percent': instance.belowTargetPercent,
      'above_target_percent': instance.aboveTargetPercent,
      'total_targeted_duration': instance.totalTargetedDuration,
      'targeted_steps_count': instance.targetedStepsCount,
      'completed_steps_count': instance.completedStepsCount,
    };

_PlannedWorkoutTarget _$PlannedWorkoutTargetFromJson(
        Map<String, dynamic> json) =>
    _PlannedWorkoutTarget(
      type: json['type'] as String,
      unit: json['unit'] as String?,
      zone: (json['zone'] as num?)?.toInt(),
      low: (json['low'] as num?)?.toDouble(),
      high: (json['high'] as num?)?.toDouble(),
      resolvedLow: (json['resolved_low'] as num?)?.toDouble(),
      resolvedHigh: (json['resolved_high'] as num?)?.toDouble(),
      resolvedUnit: json['resolved_unit'] as String?,
    );

Map<String, dynamic> _$PlannedWorkoutTargetToJson(
        _PlannedWorkoutTarget instance) =>
    <String, dynamic>{
      'type': instance.type,
      'unit': instance.unit,
      'zone': instance.zone,
      'low': instance.low,
      'high': instance.high,
      'resolved_low': instance.resolvedLow,
      'resolved_high': instance.resolvedHigh,
      'resolved_unit': instance.resolvedUnit,
    };

_PlannedWorkoutStepExecution _$PlannedWorkoutStepExecutionFromJson(
        Map<String, dynamic> json) =>
    _PlannedWorkoutStepExecution(
      index: (json['index'] as num).toInt(),
      stepIndex: (json['step_index'] as num?)?.toInt() ?? 0,
      name: json['name'] as String?,
      notes: json['notes'] as String?,
      intensity: json['intensity'] as String?,
      durationType: json['duration_type'] as String? ?? 'open',
      plannedDuration: (json['planned_duration'] as num?)?.toDouble(),
      plannedDistance: (json['planned_distance'] as num?)?.toDouble(),
      target: json['target'] == null
          ? null
          : PlannedWorkoutTarget.fromJson(
              json['target'] as Map<String, dynamic>),
      secondaryTarget: json['secondary_target'] == null
          ? null
          : PlannedWorkoutTarget.fromJson(
              json['secondary_target'] as Map<String, dynamic>),
      startIndex: (json['start_index'] as num?)?.toInt(),
      endIndex: (json['end_index'] as num?)?.toInt(),
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      actualDuration: (json['actual_duration'] as num?)?.toDouble() ?? 0.0,
      actualDistance: (json['actual_distance'] as num?)?.toDouble() ?? 0.0,
      actualAverage: (json['actual_average'] as num?)?.toDouble(),
      status: json['status'] as String? ?? 'open',
      inTargetPercent: (json['in_target_percent'] as num?)?.toDouble(),
      belowTargetPercent: (json['below_target_percent'] as num?)?.toDouble(),
      aboveTargetPercent: (json['above_target_percent'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$PlannedWorkoutStepExecutionToJson(
        _PlannedWorkoutStepExecution instance) =>
    <String, dynamic>{
      'index': instance.index,
      'step_index': instance.stepIndex,
      'name': instance.name,
      'notes': instance.notes,
      'intensity': instance.intensity,
      'duration_type': instance.durationType,
      'planned_duration': instance.plannedDuration,
      'planned_distance': instance.plannedDistance,
      'target': instance.target,
      'secondary_target': instance.secondaryTarget,
      'start_index': instance.startIndex,
      'end_index': instance.endIndex,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'actual_duration': instance.actualDuration,
      'actual_distance': instance.actualDistance,
      'actual_average': instance.actualAverage,
      'status': instance.status,
      'in_target_percent': instance.inTargetPercent,
      'below_target_percent': instance.belowTargetPercent,
      'above_target_percent': instance.aboveTargetPercent,
    };

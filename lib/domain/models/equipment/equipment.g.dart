// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentUsageStats _$EquipmentUsageStatsFromJson(Map<String, dynamic> json) =>
    _EquipmentUsageStats(
      workouts: (json['workouts'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
      repetitions: (json['repetitions'] as num?)?.toInt() ?? 0,
      lastUsedAt: json['last_used_at'] as String?,
    );

Map<String, dynamic> _$EquipmentUsageStatsToJson(
        _EquipmentUsageStats instance) =>
    <String, dynamic>{
      'workouts': instance.workouts,
      'distance': instance.distance,
      'duration_seconds': instance.durationSeconds,
      'repetitions': instance.repetitions,
      'last_used_at': instance.lastUsedAt,
    };

_Equipment _$EquipmentFromJson(Map<String, dynamic> json) => _Equipment(
      id: (json['id'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      active: json['active'] as bool? ?? true,
      defaultFor: (json['default_for'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      description: json['description'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      usage: json['usage'] == null
          ? null
          : EquipmentUsageStats.fromJson(json['usage'] as Map<String, dynamic>),
      name: json['name'] as String,
      userID: (json['userID'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$EquipmentToJson(_Equipment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'active': instance.active,
      'default_for': instance.defaultFor,
      'description': instance.description,
      'notes': instance.notes,
      'usage': instance.usage,
      'name': instance.name,
      'userID': instance.userID,
    };

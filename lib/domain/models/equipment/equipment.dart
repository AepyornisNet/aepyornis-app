import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment.freezed.dart';
part 'equipment.g.dart';

@freezed
abstract class EquipmentUsageStats with _$EquipmentUsageStats {
  const factory EquipmentUsageStats({
    @Default(0) int workouts,
    @Default(0.0) double distance,
    @JsonKey(name: 'duration_seconds') @Default(0.0) double durationSeconds,
    @Default(0) int repetitions,
    @JsonKey(name: 'last_used_at') String? lastUsedAt,
  }) = _EquipmentUsageStats;

  factory EquipmentUsageStats.fromJson(Map<String, dynamic> json) =>
      _$EquipmentUsageStatsFromJson(json);
}

@freezed
abstract class Equipment with _$Equipment {
  const factory Equipment({
    int? id,
    String? createdAt,
    String? updatedAt,

    /* Whether this equipment is active */
    @Default(true) bool active,

    /* Which workout types to add this equipment by default */
    @JsonKey(name: 'default_for') @Default([]) List<String> defaultFor,

    /* More information about the equipment */
    @Default('') String description,

    /* Additional free-form notes */
    @Default('') String notes,

    /* Usage statistics populated by detail/list responses */
    EquipmentUsageStats? usage,

    /* The name of the gear */
    required String name,
    @Default(0) int userID,
  }) = _Equipment;

  factory Equipment.fromJson(Map<String, dynamic> json) =>
      _$EquipmentFromJson(_normalizeEquipmentJson(json));
}

Map<String, dynamic> _normalizeEquipmentJson(Map<String, dynamic> json) {
  final normalized = Map<String, dynamic>.from(json);

  void copyKey(String target, String source) {
    if (!normalized.containsKey(target) && json.containsKey(source)) {
      normalized[target] = json[source];
    }
  }

  copyKey('createdAt', 'created_at');
  copyKey('updatedAt', 'updated_at');
  copyKey('userID', 'user_id');
  copyKey('userID', 'profile_id');

  if (normalized['description'] == null) {
    normalized['description'] = '';
  }
  if (normalized['notes'] == null) {
    normalized['notes'] = '';
  }
  if (normalized['default_for'] == null) {
    normalized['default_for'] = const <String>[];
  }

  return normalized;
}

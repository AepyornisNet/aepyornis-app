// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'heatmap_track.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HeatmapTrack _$HeatmapTrackFromJson(Map<String, dynamic> json) =>
    _HeatmapTrack(
      id: (json['id'] as num).toInt(),
      publicUuid: json['public_uuid'] as String?,
      name: json['name'] as String? ?? '',
      type: json['type'] as String? ?? '',
      subType: json['sub_type'] as String?,
      date: DateTime.parse(json['date'] as String),
      totalDistance: (json['total_distance'] as num?)?.toDouble() ?? 0.0,
      totalDuration: (json['total_duration'] as num?)?.toInt() ?? 0,
      polyline: json['polyline'] as String? ?? '',
    );

Map<String, dynamic> _$HeatmapTrackToJson(_HeatmapTrack instance) =>
    <String, dynamic>{
      'id': instance.id,
      'public_uuid': instance.publicUuid,
      'name': instance.name,
      'type': instance.type,
      'sub_type': instance.subType,
      'date': instance.date.toIso8601String(),
      'total_distance': instance.totalDistance,
      'total_duration': instance.totalDuration,
      'polyline': instance.polyline,
    };

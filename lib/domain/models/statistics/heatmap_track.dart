import 'package:freezed_annotation/freezed_annotation.dart';

part 'heatmap_track.freezed.dart';
part 'heatmap_track.g.dart';

@freezed
abstract class HeatmapTrack with _$HeatmapTrack {
  const factory HeatmapTrack({
    required int id,
    @JsonKey(name: 'public_uuid') String? publicUuid,
    @Default('') String name,
    @Default('') String type,
    @JsonKey(name: 'sub_type') String? subType,
    required DateTime date,
    @JsonKey(name: 'total_distance') @Default(0.0) double totalDistance,
    @JsonKey(name: 'total_duration') @Default(0) int totalDuration,
    @Default('') String polyline,
  }) = _HeatmapTrack;

  factory HeatmapTrack.fromJson(Map<String, dynamic> json) =>
      _$HeatmapTrackFromJson(json);
}

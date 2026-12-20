import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_attachment.freezed.dart';
part 'workout_attachment.g.dart';

@freezed
abstract class WorkoutAttachment with _$WorkoutAttachment {
  const factory WorkoutAttachment({
    int? id,
    String? kind,
    String? filename,
    @JsonKey(name: 'content_type') String? contentType,
    int? order,
    String? url,
  }) = _WorkoutAttachment;

  factory WorkoutAttachment.fromJson(Map<String, dynamic> json) =>
      _$WorkoutAttachmentFromJson(json);
}

extension WorkoutAttachmentKindX on WorkoutAttachment {
  static const String kindRouteImage = 'route_image';
  static const String kindImage = 'image';

  bool get isRouteImage => kind == kindRouteImage;
  bool get isPhoto => kind == kindImage;
}

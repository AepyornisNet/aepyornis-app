import 'package:freezed_annotation/freezed_annotation.dart';

part 'follow_request.freezed.dart';
part 'follow_request.g.dart';

@freezed
abstract class FollowRequest with _$FollowRequest {
  const factory FollowRequest({
    required int id,
    @JsonKey(name: 'actor_iri') @Default('') String actorIri,
    @JsonKey(name: 'created_at') @Default('') String createdAt,
  }) = _FollowRequest;

  factory FollowRequest.fromJson(Map<String, dynamic> json) =>
      _$FollowRequestFromJson(json);
}

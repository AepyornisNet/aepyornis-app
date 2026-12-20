import 'package:freezed_annotation/freezed_annotation.dart';

part 'follow_request.freezed.dart';
part 'follow_request.g.dart';

@freezed
abstract class FollowRequest with _$FollowRequest {
  const factory FollowRequest({
    required int id,
    @JsonKey(name: 'profile_id') int? profileId,
    @Default('') String username,
    @JsonKey(name: 'display_name') @Default('') String displayName,
    @Default('') String handle,
    @JsonKey(name: 'actor_iri') @Default('') String actorIri,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'is_external') @Default(false) bool isExternal,
    @JsonKey(name: 'created_at') @Default('') String createdAt,
  }) = _FollowRequest;

  factory FollowRequest.fromJson(Map<String, dynamic> json) =>
      _$FollowRequestFromJson(json);
}

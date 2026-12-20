// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FollowRequest _$FollowRequestFromJson(Map<String, dynamic> json) =>
    _FollowRequest(
      id: (json['id'] as num).toInt(),
      profileId: (json['profile_id'] as num?)?.toInt(),
      username: json['username'] as String? ?? '',
      displayName: json['display_name'] as String? ?? '',
      handle: json['handle'] as String? ?? '',
      actorIri: json['actor_iri'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      isExternal: json['is_external'] as bool? ?? false,
      createdAt: json['created_at'] as String? ?? '',
    );

Map<String, dynamic> _$FollowRequestToJson(_FollowRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile_id': instance.profileId,
      'username': instance.username,
      'display_name': instance.displayName,
      'handle': instance.handle,
      'actor_iri': instance.actorIri,
      'avatar_url': instance.avatarUrl,
      'is_external': instance.isExternal,
      'created_at': instance.createdAt,
    };

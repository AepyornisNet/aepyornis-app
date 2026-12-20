// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
      id: (json['id'] as num?)?.toInt(),
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      active: json['active'] as bool? ?? false,
      admin: json['admin'] as bool? ?? false,
      activityPub: json['activity_pub'] as bool? ?? false,
      manuallyApprovesFollowers:
          json['manually_approves_followers'] as bool? ?? false,
      bio: json['bio'] as String? ?? "",
      actorIri: json['actor_iri'] as String?,
      hasApKeys: json['has_ap_keys'] as bool? ?? false,
      publicKeyFingerprint: json['public_key_fingerprint'] as String?,
      hasPassword: json['has_password'] as bool? ?? true,
      workoutsCount: (json['workouts_count'] as num?)?.toInt() ?? 0,
      lastVersion: json['lastVersion'] as String? ?? "",
      name: json['name'] as String? ?? "",
      email: json['email'] as String?,
      birthdate: json['birthdate'] as String?,
      profile: json['profile'] == null
          ? null
          : Profile.fromJson(json['profile'] as Map<String, dynamic>),
      username: json['username'] as String? ?? "",
      iconUrl: json['icon_url'] as String?,
      domain: json['domain'] as String?,
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      'active': instance.active,
      'admin': instance.admin,
      'activity_pub': instance.activityPub,
      'manually_approves_followers': instance.manuallyApprovesFollowers,
      'bio': instance.bio,
      'actor_iri': instance.actorIri,
      'has_ap_keys': instance.hasApKeys,
      'public_key_fingerprint': instance.publicKeyFingerprint,
      'has_password': instance.hasPassword,
      'workouts_count': instance.workoutsCount,
      'lastVersion': instance.lastVersion,
      'name': instance.name,
      'email': instance.email,
      'birthdate': instance.birthdate,
      'profile': instance.profile,
      'username': instance.username,
      'icon_url': instance.iconUrl,
      'domain': instance.domain,
    };

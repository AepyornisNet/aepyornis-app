import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:aepyornis_app/domain/models/profile/profile.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    int? id,
    String? createdAt,
    String? updatedAt,

    /* Whether the user is active */
    @Default(false) bool active,

    /* Whether the user is an admin */
    @Default(false) bool admin,

    /* Whether ActivityPub is enabled for this account */
    @JsonKey(name: 'activity_pub') @Default(false) bool activityPub,

    /* Whether new ActivityPub followers require manual approval */
    @JsonKey(name: 'manually_approves_followers')
    @Default(false)
    bool manuallyApprovesFollowers,

    /* User bio / ActivityPub summary */
    @Default("") String bio,

    /* Local ActivityPub actor IRI */
    @JsonKey(name: 'actor_iri') String? actorIri,

    /* Whether ActivityPub keys are generated */
    @JsonKey(name: 'has_ap_keys') @Default(false) bool hasApKeys,

    /* SHA-256 fingerprint of the ActivityPub public key */
    @JsonKey(name: 'public_key_fingerprint') String? publicKeyFingerprint,

    /* Whether the user has a local password configured */
    @JsonKey(name: 'has_password') @Default(true) bool hasPassword,

    /* Total workouts count */
    @JsonKey(name: 'workouts_count') @Default(0) int workoutsCount,

    /* Which version of the app the user has last seen and acknowledged */
    @Default("") String lastVersion,

    /* The user's name */
    @Default("") String name,

    /* The user's email */
    String? email,

    /* The user's birthdate (ISO date string) */
    String? birthdate,

    /* The user's profile settings */
    Profile? profile,

    /* The user's username */
    @Default("") String username,

    /* Optional user avatar URL */
    @JsonKey(name: 'icon_url') String? iconUrl,

    /* Optional ActivityPub domain */
    String? domain,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) =>
      _$UserFromJson(_normalizeUserJson(json));
}

Map<String, dynamic> _normalizeUserJson(Map<String, dynamic> json) {
  final normalized = Map<String, dynamic>.from(json);
  if (normalized['profile'] == null ||
      normalized['profile'] is! Map<String, dynamic>) {
    normalized.remove('profile');
  }
  return normalized;
}

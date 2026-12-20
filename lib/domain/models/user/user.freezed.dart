// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {
  int? get id;
  String? get createdAt;
  String? get updatedAt;
  bool get active;
  bool get admin;
  @JsonKey(name: 'activity_pub')
  bool get activityPub;
  @JsonKey(name: 'manually_approves_followers')
  bool get manuallyApprovesFollowers;
  String get bio;
  @JsonKey(name: 'actor_iri')
  String? get actorIri;
  @JsonKey(name: 'has_ap_keys')
  bool get hasApKeys;
  @JsonKey(name: 'public_key_fingerprint')
  String? get publicKeyFingerprint;
  @JsonKey(name: 'has_password')
  bool get hasPassword;
  @JsonKey(name: 'workouts_count')
  int get workoutsCount;
  String get lastVersion;
  String get name;
  String? get email;
  String? get birthdate;
  Profile? get profile;
  String get username;
  @JsonKey(name: 'icon_url')
  String? get iconUrl;
  String? get domain;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCopyWith<User> get copyWith =>
      _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as User;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is User &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            (identical(other.admin, _this.admin) ||
                other.admin == _this.admin) &&
            (identical(other.activityPub, _this.activityPub) ||
                other.activityPub == _this.activityPub) &&
            (identical(other.manuallyApprovesFollowers,
                    _this.manuallyApprovesFollowers) ||
                other.manuallyApprovesFollowers ==
                    _this.manuallyApprovesFollowers) &&
            (identical(other.bio, _this.bio) || other.bio == _this.bio) &&
            (identical(other.actorIri, _this.actorIri) ||
                other.actorIri == _this.actorIri) &&
            (identical(other.hasApKeys, _this.hasApKeys) ||
                other.hasApKeys == _this.hasApKeys) &&
            (identical(
                    other.publicKeyFingerprint, _this.publicKeyFingerprint) ||
                other.publicKeyFingerprint == _this.publicKeyFingerprint) &&
            (identical(other.hasPassword, _this.hasPassword) ||
                other.hasPassword == _this.hasPassword) &&
            (identical(other.workoutsCount, _this.workoutsCount) ||
                other.workoutsCount == _this.workoutsCount) &&
            (identical(other.lastVersion, _this.lastVersion) ||
                other.lastVersion == _this.lastVersion) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.email, _this.email) ||
                other.email == _this.email) &&
            (identical(other.birthdate, _this.birthdate) ||
                other.birthdate == _this.birthdate) &&
            (identical(other.profile, _this.profile) ||
                other.profile == _this.profile) &&
            (identical(other.username, _this.username) ||
                other.username == _this.username) &&
            (identical(other.iconUrl, _this.iconUrl) ||
                other.iconUrl == _this.iconUrl) &&
            (identical(other.domain, _this.domain) ||
                other.domain == _this.domain));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as User;
    return Object.hashAll([
      runtimeType,
      _this.id,
      _this.createdAt,
      _this.updatedAt,
      _this.active,
      _this.admin,
      _this.activityPub,
      _this.manuallyApprovesFollowers,
      _this.bio,
      _this.actorIri,
      _this.hasApKeys,
      _this.publicKeyFingerprint,
      _this.hasPassword,
      _this.workoutsCount,
      _this.lastVersion,
      _this.name,
      _this.email,
      _this.birthdate,
      _this.profile,
      _this.username,
      _this.iconUrl,
      _this.domain
    ]);
  }

  @override
  String toString() {
    final _this = this as User;
    return 'User(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, active: ${_this.active}, admin: ${_this.admin}, activityPub: ${_this.activityPub}, manuallyApprovesFollowers: ${_this.manuallyApprovesFollowers}, bio: ${_this.bio}, actorIri: ${_this.actorIri}, hasApKeys: ${_this.hasApKeys}, publicKeyFingerprint: ${_this.publicKeyFingerprint}, hasPassword: ${_this.hasPassword}, workoutsCount: ${_this.workoutsCount}, lastVersion: ${_this.lastVersion}, name: ${_this.name}, email: ${_this.email}, birthdate: ${_this.birthdate}, profile: ${_this.profile}, username: ${_this.username}, iconUrl: ${_this.iconUrl}, domain: ${_this.domain})';
  }
}

/// @nodoc
abstract mixin class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) _then) =
      _$UserCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      String? createdAt,
      String? updatedAt,
      bool active,
      bool admin,
      @JsonKey(name: 'activity_pub') bool activityPub,
      @JsonKey(name: 'manually_approves_followers')
      bool manuallyApprovesFollowers,
      String bio,
      @JsonKey(name: 'actor_iri') String? actorIri,
      @JsonKey(name: 'has_ap_keys') bool hasApKeys,
      @JsonKey(name: 'public_key_fingerprint') String? publicKeyFingerprint,
      @JsonKey(name: 'has_password') bool hasPassword,
      @JsonKey(name: 'workouts_count') int workoutsCount,
      String lastVersion,
      String name,
      String? email,
      String? birthdate,
      Profile? profile,
      String username,
      @JsonKey(name: 'icon_url') String? iconUrl,
      String? domain});

  $ProfileCopyWith<$Res>? get profile;
}

/// @nodoc
class _$UserCopyWithImpl<$Res> implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? active = null,
    Object? admin = null,
    Object? activityPub = null,
    Object? manuallyApprovesFollowers = null,
    Object? bio = null,
    Object? actorIri = freezed,
    Object? hasApKeys = null,
    Object? publicKeyFingerprint = freezed,
    Object? hasPassword = null,
    Object? workoutsCount = null,
    Object? lastVersion = null,
    Object? name = null,
    Object? email = freezed,
    Object? birthdate = freezed,
    Object? profile = freezed,
    Object? username = null,
    Object? iconUrl = freezed,
    Object? domain = freezed,
  }) {
    return _then(User(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      active: null == active
          ? _self.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
      admin: null == admin
          ? _self.admin
          : admin // ignore: cast_nullable_to_non_nullable
              as bool,
      activityPub: null == activityPub
          ? _self.activityPub
          : activityPub // ignore: cast_nullable_to_non_nullable
              as bool,
      manuallyApprovesFollowers: null == manuallyApprovesFollowers
          ? _self.manuallyApprovesFollowers
          : manuallyApprovesFollowers // ignore: cast_nullable_to_non_nullable
              as bool,
      bio: null == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      actorIri: freezed == actorIri
          ? _self.actorIri
          : actorIri // ignore: cast_nullable_to_non_nullable
              as String?,
      hasApKeys: null == hasApKeys
          ? _self.hasApKeys
          : hasApKeys // ignore: cast_nullable_to_non_nullable
              as bool,
      publicKeyFingerprint: freezed == publicKeyFingerprint
          ? _self.publicKeyFingerprint
          : publicKeyFingerprint // ignore: cast_nullable_to_non_nullable
              as String?,
      hasPassword: null == hasPassword
          ? _self.hasPassword
          : hasPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      workoutsCount: null == workoutsCount
          ? _self.workoutsCount
          : workoutsCount // ignore: cast_nullable_to_non_nullable
              as int,
      lastVersion: null == lastVersion
          ? _self.lastVersion
          : lastVersion // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      birthdate: freezed == birthdate
          ? _self.birthdate
          : birthdate // ignore: cast_nullable_to_non_nullable
              as String?,
      profile: freezed == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as Profile?,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      iconUrl: freezed == iconUrl
          ? _self.iconUrl
          : iconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      domain: freezed == domain
          ? _self.domain
          : domain // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
      return null;
    }

    return $ProfileCopyWith<$Res>(_self.profile!, (value) {
      return _then(_self.copyWith(profile: value));
    });
  }
}

/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_User value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_User value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_User value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            int? id,
            String? createdAt,
            String? updatedAt,
            bool active,
            bool admin,
            @JsonKey(name: 'activity_pub') bool activityPub,
            @JsonKey(name: 'manually_approves_followers')
            bool manuallyApprovesFollowers,
            String bio,
            @JsonKey(name: 'actor_iri') String? actorIri,
            @JsonKey(name: 'has_ap_keys') bool hasApKeys,
            @JsonKey(name: 'public_key_fingerprint')
            String? publicKeyFingerprint,
            @JsonKey(name: 'has_password') bool hasPassword,
            @JsonKey(name: 'workouts_count') int workoutsCount,
            String lastVersion,
            String name,
            String? email,
            String? birthdate,
            Profile? profile,
            String username,
            @JsonKey(name: 'icon_url') String? iconUrl,
            String? domain)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(
            _that.id,
            _that.createdAt,
            _that.updatedAt,
            _that.active,
            _that.admin,
            _that.activityPub,
            _that.manuallyApprovesFollowers,
            _that.bio,
            _that.actorIri,
            _that.hasApKeys,
            _that.publicKeyFingerprint,
            _that.hasPassword,
            _that.workoutsCount,
            _that.lastVersion,
            _that.name,
            _that.email,
            _that.birthdate,
            _that.profile,
            _that.username,
            _that.iconUrl,
            _that.domain);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            int? id,
            String? createdAt,
            String? updatedAt,
            bool active,
            bool admin,
            @JsonKey(name: 'activity_pub') bool activityPub,
            @JsonKey(name: 'manually_approves_followers')
            bool manuallyApprovesFollowers,
            String bio,
            @JsonKey(name: 'actor_iri') String? actorIri,
            @JsonKey(name: 'has_ap_keys') bool hasApKeys,
            @JsonKey(name: 'public_key_fingerprint')
            String? publicKeyFingerprint,
            @JsonKey(name: 'has_password') bool hasPassword,
            @JsonKey(name: 'workouts_count') int workoutsCount,
            String lastVersion,
            String name,
            String? email,
            String? birthdate,
            Profile? profile,
            String username,
            @JsonKey(name: 'icon_url') String? iconUrl,
            String? domain)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User():
        return $default(
            _that.id,
            _that.createdAt,
            _that.updatedAt,
            _that.active,
            _that.admin,
            _that.activityPub,
            _that.manuallyApprovesFollowers,
            _that.bio,
            _that.actorIri,
            _that.hasApKeys,
            _that.publicKeyFingerprint,
            _that.hasPassword,
            _that.workoutsCount,
            _that.lastVersion,
            _that.name,
            _that.email,
            _that.birthdate,
            _that.profile,
            _that.username,
            _that.iconUrl,
            _that.domain);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            int? id,
            String? createdAt,
            String? updatedAt,
            bool active,
            bool admin,
            @JsonKey(name: 'activity_pub') bool activityPub,
            @JsonKey(name: 'manually_approves_followers')
            bool manuallyApprovesFollowers,
            String bio,
            @JsonKey(name: 'actor_iri') String? actorIri,
            @JsonKey(name: 'has_ap_keys') bool hasApKeys,
            @JsonKey(name: 'public_key_fingerprint')
            String? publicKeyFingerprint,
            @JsonKey(name: 'has_password') bool hasPassword,
            @JsonKey(name: 'workouts_count') int workoutsCount,
            String lastVersion,
            String name,
            String? email,
            String? birthdate,
            Profile? profile,
            String username,
            @JsonKey(name: 'icon_url') String? iconUrl,
            String? domain)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _User() when $default != null:
        return $default(
            _that.id,
            _that.createdAt,
            _that.updatedAt,
            _that.active,
            _that.admin,
            _that.activityPub,
            _that.manuallyApprovesFollowers,
            _that.bio,
            _that.actorIri,
            _that.hasApKeys,
            _that.publicKeyFingerprint,
            _that.hasPassword,
            _that.workoutsCount,
            _that.lastVersion,
            _that.name,
            _that.email,
            _that.birthdate,
            _that.profile,
            _that.username,
            _that.iconUrl,
            _that.domain);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _User implements User {
  const _User(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.active = false,
      this.admin = false,
      @JsonKey(name: 'activity_pub') this.activityPub = false,
      @JsonKey(name: 'manually_approves_followers')
      this.manuallyApprovesFollowers = false,
      this.bio = "",
      @JsonKey(name: 'actor_iri') this.actorIri,
      @JsonKey(name: 'has_ap_keys') this.hasApKeys = false,
      @JsonKey(name: 'public_key_fingerprint') this.publicKeyFingerprint,
      @JsonKey(name: 'has_password') this.hasPassword = true,
      @JsonKey(name: 'workouts_count') this.workoutsCount = 0,
      this.lastVersion = "",
      this.name = "",
      this.email,
      this.birthdate,
      this.profile,
      this.username = "",
      @JsonKey(name: 'icon_url') this.iconUrl,
      this.domain});
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  @override
  final int? id;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  @override
  @JsonKey()
  final bool active;
  @override
  @JsonKey()
  final bool admin;
  @override
  @JsonKey(name: 'activity_pub')
  final bool activityPub;
  @override
  @JsonKey(name: 'manually_approves_followers')
  final bool manuallyApprovesFollowers;
  @override
  @JsonKey()
  final String bio;
  @override
  @JsonKey(name: 'actor_iri')
  final String? actorIri;
  @override
  @JsonKey(name: 'has_ap_keys')
  final bool hasApKeys;
  @override
  @JsonKey(name: 'public_key_fingerprint')
  final String? publicKeyFingerprint;
  @override
  @JsonKey(name: 'has_password')
  final bool hasPassword;
  @override
  @JsonKey(name: 'workouts_count')
  final int workoutsCount;
  @override
  @JsonKey()
  final String lastVersion;
  @override
  @JsonKey()
  final String name;
  @override
  final String? email;
  @override
  final String? birthdate;
  @override
  final Profile? profile;
  @override
  @JsonKey()
  final String username;
  @override
  @JsonKey(name: 'icon_url')
  final String? iconUrl;
  @override
  final String? domain;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserCopyWith<_User> get copyWith =>
      __$UserCopyWithImpl<_User>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.admin, admin) || other.admin == admin) &&
            (identical(other.activityPub, activityPub) ||
                other.activityPub == activityPub) &&
            (identical(other.manuallyApprovesFollowers,
                    manuallyApprovesFollowers) ||
                other.manuallyApprovesFollowers == manuallyApprovesFollowers) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.actorIri, actorIri) ||
                other.actorIri == actorIri) &&
            (identical(other.hasApKeys, hasApKeys) ||
                other.hasApKeys == hasApKeys) &&
            (identical(other.publicKeyFingerprint, publicKeyFingerprint) ||
                other.publicKeyFingerprint == publicKeyFingerprint) &&
            (identical(other.hasPassword, hasPassword) ||
                other.hasPassword == hasPassword) &&
            (identical(other.workoutsCount, workoutsCount) ||
                other.workoutsCount == workoutsCount) &&
            (identical(other.lastVersion, lastVersion) ||
                other.lastVersion == lastVersion) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.birthdate, birthdate) ||
                other.birthdate == birthdate) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl) &&
            (identical(other.domain, domain) || other.domain == domain));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hashAll([
      runtimeType,
      id,
      createdAt,
      updatedAt,
      active,
      admin,
      activityPub,
      manuallyApprovesFollowers,
      bio,
      actorIri,
      hasApKeys,
      publicKeyFingerprint,
      hasPassword,
      workoutsCount,
      lastVersion,
      name,
      email,
      birthdate,
      profile,
      username,
      iconUrl,
      domain
    ]);
  }

  @override
  String toString() {
    return 'User(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, active: $active, admin: $admin, activityPub: $activityPub, manuallyApprovesFollowers: $manuallyApprovesFollowers, bio: $bio, actorIri: $actorIri, hasApKeys: $hasApKeys, publicKeyFingerprint: $publicKeyFingerprint, hasPassword: $hasPassword, workoutsCount: $workoutsCount, lastVersion: $lastVersion, name: $name, email: $email, birthdate: $birthdate, profile: $profile, username: $username, iconUrl: $iconUrl, domain: $domain)';
  }
}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) =
      __$UserCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      String? createdAt,
      String? updatedAt,
      bool active,
      bool admin,
      @JsonKey(name: 'activity_pub') bool activityPub,
      @JsonKey(name: 'manually_approves_followers')
      bool manuallyApprovesFollowers,
      String bio,
      @JsonKey(name: 'actor_iri') String? actorIri,
      @JsonKey(name: 'has_ap_keys') bool hasApKeys,
      @JsonKey(name: 'public_key_fingerprint') String? publicKeyFingerprint,
      @JsonKey(name: 'has_password') bool hasPassword,
      @JsonKey(name: 'workouts_count') int workoutsCount,
      String lastVersion,
      String name,
      String? email,
      String? birthdate,
      Profile? profile,
      String username,
      @JsonKey(name: 'icon_url') String? iconUrl,
      String? domain});

  @override
  $ProfileCopyWith<$Res>? get profile;
}

/// @nodoc
class __$UserCopyWithImpl<$Res> implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? active = null,
    Object? admin = null,
    Object? activityPub = null,
    Object? manuallyApprovesFollowers = null,
    Object? bio = null,
    Object? actorIri = freezed,
    Object? hasApKeys = null,
    Object? publicKeyFingerprint = freezed,
    Object? hasPassword = null,
    Object? workoutsCount = null,
    Object? lastVersion = null,
    Object? name = null,
    Object? email = freezed,
    Object? birthdate = freezed,
    Object? profile = freezed,
    Object? username = null,
    Object? iconUrl = freezed,
    Object? domain = freezed,
  }) {
    return _then(_User(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      active: null == active
          ? _self.active
          : active // ignore: cast_nullable_to_non_nullable
              as bool,
      admin: null == admin
          ? _self.admin
          : admin // ignore: cast_nullable_to_non_nullable
              as bool,
      activityPub: null == activityPub
          ? _self.activityPub
          : activityPub // ignore: cast_nullable_to_non_nullable
              as bool,
      manuallyApprovesFollowers: null == manuallyApprovesFollowers
          ? _self.manuallyApprovesFollowers
          : manuallyApprovesFollowers // ignore: cast_nullable_to_non_nullable
              as bool,
      bio: null == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      actorIri: freezed == actorIri
          ? _self.actorIri
          : actorIri // ignore: cast_nullable_to_non_nullable
              as String?,
      hasApKeys: null == hasApKeys
          ? _self.hasApKeys
          : hasApKeys // ignore: cast_nullable_to_non_nullable
              as bool,
      publicKeyFingerprint: freezed == publicKeyFingerprint
          ? _self.publicKeyFingerprint
          : publicKeyFingerprint // ignore: cast_nullable_to_non_nullable
              as String?,
      hasPassword: null == hasPassword
          ? _self.hasPassword
          : hasPassword // ignore: cast_nullable_to_non_nullable
              as bool,
      workoutsCount: null == workoutsCount
          ? _self.workoutsCount
          : workoutsCount // ignore: cast_nullable_to_non_nullable
              as int,
      lastVersion: null == lastVersion
          ? _self.lastVersion
          : lastVersion // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      birthdate: freezed == birthdate
          ? _self.birthdate
          : birthdate // ignore: cast_nullable_to_non_nullable
              as String?,
      profile: freezed == profile
          ? _self.profile
          : profile // ignore: cast_nullable_to_non_nullable
              as Profile?,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      iconUrl: freezed == iconUrl
          ? _self.iconUrl
          : iconUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      domain: freezed == domain
          ? _self.domain
          : domain // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
      return null;
    }

    return $ProfileCopyWith<$Res>(_self.profile!, (value) {
      return _then(_self.copyWith(profile: value));
    });
  }
}

// dart format on

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'follow_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FollowRequest {
  int get id;
  @JsonKey(name: 'profile_id')
  int? get profileId;
  String get username;
  @JsonKey(name: 'display_name')
  String get displayName;
  String get handle;
  @JsonKey(name: 'actor_iri')
  String get actorIri;
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl;
  @JsonKey(name: 'is_external')
  bool get isExternal;
  @JsonKey(name: 'created_at')
  String get createdAt;

  /// Create a copy of FollowRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FollowRequestCopyWith<FollowRequest> get copyWith =>
      _$FollowRequestCopyWithImpl<FollowRequest>(
          this as FollowRequest, _$identity);

  /// Serializes this FollowRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as FollowRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FollowRequest &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.profileId, _this.profileId) ||
                other.profileId == _this.profileId) &&
            (identical(other.username, _this.username) ||
                other.username == _this.username) &&
            (identical(other.displayName, _this.displayName) ||
                other.displayName == _this.displayName) &&
            (identical(other.handle, _this.handle) ||
                other.handle == _this.handle) &&
            (identical(other.actorIri, _this.actorIri) ||
                other.actorIri == _this.actorIri) &&
            (identical(other.avatarUrl, _this.avatarUrl) ||
                other.avatarUrl == _this.avatarUrl) &&
            (identical(other.isExternal, _this.isExternal) ||
                other.isExternal == _this.isExternal) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as FollowRequest;
    return Object.hash(
        runtimeType,
        _this.id,
        _this.profileId,
        _this.username,
        _this.displayName,
        _this.handle,
        _this.actorIri,
        _this.avatarUrl,
        _this.isExternal,
        _this.createdAt);
  }

  @override
  String toString() {
    final _this = this as FollowRequest;
    return 'FollowRequest(id: ${_this.id}, profileId: ${_this.profileId}, username: ${_this.username}, displayName: ${_this.displayName}, handle: ${_this.handle}, actorIri: ${_this.actorIri}, avatarUrl: ${_this.avatarUrl}, isExternal: ${_this.isExternal}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $FollowRequestCopyWith<$Res> {
  factory $FollowRequestCopyWith(
          FollowRequest value, $Res Function(FollowRequest) _then) =
      _$FollowRequestCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'profile_id') int? profileId,
      String username,
      @JsonKey(name: 'display_name') String displayName,
      String handle,
      @JsonKey(name: 'actor_iri') String actorIri,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'is_external') bool isExternal,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class _$FollowRequestCopyWithImpl<$Res>
    implements $FollowRequestCopyWith<$Res> {
  _$FollowRequestCopyWithImpl(this._self, this._then);

  final FollowRequest _self;
  final $Res Function(FollowRequest) _then;

  /// Create a copy of FollowRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? profileId = freezed,
    Object? username = null,
    Object? displayName = null,
    Object? handle = null,
    Object? actorIri = null,
    Object? avatarUrl = freezed,
    Object? isExternal = null,
    Object? createdAt = null,
  }) {
    return _then(FollowRequest(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      profileId: freezed == profileId
          ? _self.profileId
          : profileId // ignore: cast_nullable_to_non_nullable
              as int?,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      handle: null == handle
          ? _self.handle
          : handle // ignore: cast_nullable_to_non_nullable
              as String,
      actorIri: null == actorIri
          ? _self.actorIri
          : actorIri // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isExternal: null == isExternal
          ? _self.isExternal
          : isExternal // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [FollowRequest].
extension FollowRequestPatterns on FollowRequest {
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
    TResult Function(_FollowRequest value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FollowRequest() when $default != null:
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
    TResult Function(_FollowRequest value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FollowRequest():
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
    TResult? Function(_FollowRequest value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FollowRequest() when $default != null:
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
            int id,
            @JsonKey(name: 'profile_id') int? profileId,
            String username,
            @JsonKey(name: 'display_name') String displayName,
            String handle,
            @JsonKey(name: 'actor_iri') String actorIri,
            @JsonKey(name: 'avatar_url') String? avatarUrl,
            @JsonKey(name: 'is_external') bool isExternal,
            @JsonKey(name: 'created_at') String createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FollowRequest() when $default != null:
        return $default(
            _that.id,
            _that.profileId,
            _that.username,
            _that.displayName,
            _that.handle,
            _that.actorIri,
            _that.avatarUrl,
            _that.isExternal,
            _that.createdAt);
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
            int id,
            @JsonKey(name: 'profile_id') int? profileId,
            String username,
            @JsonKey(name: 'display_name') String displayName,
            String handle,
            @JsonKey(name: 'actor_iri') String actorIri,
            @JsonKey(name: 'avatar_url') String? avatarUrl,
            @JsonKey(name: 'is_external') bool isExternal,
            @JsonKey(name: 'created_at') String createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FollowRequest():
        return $default(
            _that.id,
            _that.profileId,
            _that.username,
            _that.displayName,
            _that.handle,
            _that.actorIri,
            _that.avatarUrl,
            _that.isExternal,
            _that.createdAt);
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
            int id,
            @JsonKey(name: 'profile_id') int? profileId,
            String username,
            @JsonKey(name: 'display_name') String displayName,
            String handle,
            @JsonKey(name: 'actor_iri') String actorIri,
            @JsonKey(name: 'avatar_url') String? avatarUrl,
            @JsonKey(name: 'is_external') bool isExternal,
            @JsonKey(name: 'created_at') String createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FollowRequest() when $default != null:
        return $default(
            _that.id,
            _that.profileId,
            _that.username,
            _that.displayName,
            _that.handle,
            _that.actorIri,
            _that.avatarUrl,
            _that.isExternal,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FollowRequest implements FollowRequest {
  const _FollowRequest(
      {required this.id,
      @JsonKey(name: 'profile_id') this.profileId,
      this.username = '',
      @JsonKey(name: 'display_name') this.displayName = '',
      this.handle = '',
      @JsonKey(name: 'actor_iri') this.actorIri = '',
      @JsonKey(name: 'avatar_url') this.avatarUrl,
      @JsonKey(name: 'is_external') this.isExternal = false,
      @JsonKey(name: 'created_at') this.createdAt = ''});
  factory _FollowRequest.fromJson(Map<String, dynamic> json) =>
      _$FollowRequestFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'profile_id')
  final int? profileId;
  @override
  @JsonKey()
  final String username;
  @override
  @JsonKey(name: 'display_name')
  final String displayName;
  @override
  @JsonKey()
  final String handle;
  @override
  @JsonKey(name: 'actor_iri')
  final String actorIri;
  @override
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @override
  @JsonKey(name: 'is_external')
  final bool isExternal;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;

  /// Create a copy of FollowRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FollowRequestCopyWith<_FollowRequest> get copyWith =>
      __$FollowRequestCopyWithImpl<_FollowRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FollowRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FollowRequest &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.handle, handle) || other.handle == handle) &&
            (identical(other.actorIri, actorIri) ||
                other.actorIri == actorIri) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.isExternal, isExternal) ||
                other.isExternal == isExternal) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, id, profileId, username, displayName,
        handle, actorIri, avatarUrl, isExternal, createdAt);
  }

  @override
  String toString() {
    return 'FollowRequest(id: $id, profileId: $profileId, username: $username, displayName: $displayName, handle: $handle, actorIri: $actorIri, avatarUrl: $avatarUrl, isExternal: $isExternal, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$FollowRequestCopyWith<$Res>
    implements $FollowRequestCopyWith<$Res> {
  factory _$FollowRequestCopyWith(
          _FollowRequest value, $Res Function(_FollowRequest) _then) =
      __$FollowRequestCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'profile_id') int? profileId,
      String username,
      @JsonKey(name: 'display_name') String displayName,
      String handle,
      @JsonKey(name: 'actor_iri') String actorIri,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'is_external') bool isExternal,
      @JsonKey(name: 'created_at') String createdAt});
}

/// @nodoc
class __$FollowRequestCopyWithImpl<$Res>
    implements _$FollowRequestCopyWith<$Res> {
  __$FollowRequestCopyWithImpl(this._self, this._then);

  final _FollowRequest _self;
  final $Res Function(_FollowRequest) _then;

  /// Create a copy of FollowRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? profileId = freezed,
    Object? username = null,
    Object? displayName = null,
    Object? handle = null,
    Object? actorIri = null,
    Object? avatarUrl = freezed,
    Object? isExternal = null,
    Object? createdAt = null,
  }) {
    return _then(_FollowRequest(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      profileId: freezed == profileId
          ? _self.profileId
          : profileId // ignore: cast_nullable_to_non_nullable
              as int?,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      handle: null == handle
          ? _self.handle
          : handle // ignore: cast_nullable_to_non_nullable
              as String,
      actorIri: null == actorIri
          ? _self.actorIri
          : actorIri // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isExternal: null == isExternal
          ? _self.isExternal
          : isExternal // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on

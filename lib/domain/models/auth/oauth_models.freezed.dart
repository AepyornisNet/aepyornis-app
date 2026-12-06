// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'oauth_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OAuthServerMetadata {
  String get issuer;
  @JsonKey(name: 'authorization_endpoint')
  String get authorizationEndpoint;
  @JsonKey(name: 'token_endpoint')
  String get tokenEndpoint;
  @JsonKey(name: 'registration_endpoint')
  String? get registrationEndpoint;
  @JsonKey(name: 'revocation_endpoint')
  String? get revocationEndpoint;
  @JsonKey(name: 'response_types_supported')
  List<String> get responseTypesSupported;
  @JsonKey(name: 'grant_types_supported')
  List<String> get grantTypesSupported;
  @JsonKey(name: 'code_challenge_methods_supported')
  List<String> get codeChallengeMethodsSupported;
  @JsonKey(name: 'token_endpoint_auth_methods_supported')
  List<String> get tokenEndpointAuthMethodsSupported;
  @JsonKey(name: 'scopes_supported')
  List<String> get scopesSupported;

  /// Create a copy of OAuthServerMetadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OAuthServerMetadataCopyWith<OAuthServerMetadata> get copyWith =>
      _$OAuthServerMetadataCopyWithImpl<OAuthServerMetadata>(
          this as OAuthServerMetadata, _$identity);

  /// Serializes this OAuthServerMetadata to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as OAuthServerMetadata;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OAuthServerMetadata &&
            (identical(other.issuer, _this.issuer) ||
                other.issuer == _this.issuer) &&
            (identical(
                    other.authorizationEndpoint, _this.authorizationEndpoint) ||
                other.authorizationEndpoint == _this.authorizationEndpoint) &&
            (identical(other.tokenEndpoint, _this.tokenEndpoint) ||
                other.tokenEndpoint == _this.tokenEndpoint) &&
            (identical(
                    other.registrationEndpoint, _this.registrationEndpoint) ||
                other.registrationEndpoint == _this.registrationEndpoint) &&
            (identical(other.revocationEndpoint, _this.revocationEndpoint) ||
                other.revocationEndpoint == _this.revocationEndpoint) &&
            const DeepCollectionEquality().equals(
                other.responseTypesSupported, _this.responseTypesSupported) &&
            const DeepCollectionEquality()
                .equals(other.grantTypesSupported, _this.grantTypesSupported) &&
            const DeepCollectionEquality().equals(
                other.codeChallengeMethodsSupported,
                _this.codeChallengeMethodsSupported) &&
            const DeepCollectionEquality().equals(
                other.tokenEndpointAuthMethodsSupported,
                _this.tokenEndpointAuthMethodsSupported) &&
            const DeepCollectionEquality()
                .equals(other.scopesSupported, _this.scopesSupported));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as OAuthServerMetadata;
    return Object.hash(
        runtimeType,
        _this.issuer,
        _this.authorizationEndpoint,
        _this.tokenEndpoint,
        _this.registrationEndpoint,
        _this.revocationEndpoint,
        const DeepCollectionEquality().hash(_this.responseTypesSupported),
        const DeepCollectionEquality().hash(_this.grantTypesSupported),
        const DeepCollectionEquality()
            .hash(_this.codeChallengeMethodsSupported),
        const DeepCollectionEquality()
            .hash(_this.tokenEndpointAuthMethodsSupported),
        const DeepCollectionEquality().hash(_this.scopesSupported));
  }

  @override
  String toString() {
    final _this = this as OAuthServerMetadata;
    return 'OAuthServerMetadata(issuer: ${_this.issuer}, authorizationEndpoint: ${_this.authorizationEndpoint}, tokenEndpoint: ${_this.tokenEndpoint}, registrationEndpoint: ${_this.registrationEndpoint}, revocationEndpoint: ${_this.revocationEndpoint}, responseTypesSupported: ${_this.responseTypesSupported}, grantTypesSupported: ${_this.grantTypesSupported}, codeChallengeMethodsSupported: ${_this.codeChallengeMethodsSupported}, tokenEndpointAuthMethodsSupported: ${_this.tokenEndpointAuthMethodsSupported}, scopesSupported: ${_this.scopesSupported})';
  }
}

/// @nodoc
abstract mixin class $OAuthServerMetadataCopyWith<$Res> {
  factory $OAuthServerMetadataCopyWith(
          OAuthServerMetadata value, $Res Function(OAuthServerMetadata) _then) =
      _$OAuthServerMetadataCopyWithImpl;
  @useResult
  $Res call(
      {String issuer,
      @JsonKey(name: 'authorization_endpoint') String authorizationEndpoint,
      @JsonKey(name: 'token_endpoint') String tokenEndpoint,
      @JsonKey(name: 'registration_endpoint') String? registrationEndpoint,
      @JsonKey(name: 'revocation_endpoint') String? revocationEndpoint,
      @JsonKey(name: 'response_types_supported')
      List<String> responseTypesSupported,
      @JsonKey(name: 'grant_types_supported') List<String> grantTypesSupported,
      @JsonKey(name: 'code_challenge_methods_supported')
      List<String> codeChallengeMethodsSupported,
      @JsonKey(name: 'token_endpoint_auth_methods_supported')
      List<String> tokenEndpointAuthMethodsSupported,
      @JsonKey(name: 'scopes_supported') List<String> scopesSupported});
}

/// @nodoc
class _$OAuthServerMetadataCopyWithImpl<$Res>
    implements $OAuthServerMetadataCopyWith<$Res> {
  _$OAuthServerMetadataCopyWithImpl(this._self, this._then);

  final OAuthServerMetadata _self;
  final $Res Function(OAuthServerMetadata) _then;

  /// Create a copy of OAuthServerMetadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? issuer = null,
    Object? authorizationEndpoint = null,
    Object? tokenEndpoint = null,
    Object? registrationEndpoint = freezed,
    Object? revocationEndpoint = freezed,
    Object? responseTypesSupported = null,
    Object? grantTypesSupported = null,
    Object? codeChallengeMethodsSupported = null,
    Object? tokenEndpointAuthMethodsSupported = null,
    Object? scopesSupported = null,
  }) {
    return _then(OAuthServerMetadata(
      issuer: null == issuer
          ? _self.issuer
          : issuer // ignore: cast_nullable_to_non_nullable
              as String,
      authorizationEndpoint: null == authorizationEndpoint
          ? _self.authorizationEndpoint
          : authorizationEndpoint // ignore: cast_nullable_to_non_nullable
              as String,
      tokenEndpoint: null == tokenEndpoint
          ? _self.tokenEndpoint
          : tokenEndpoint // ignore: cast_nullable_to_non_nullable
              as String,
      registrationEndpoint: freezed == registrationEndpoint
          ? _self.registrationEndpoint
          : registrationEndpoint // ignore: cast_nullable_to_non_nullable
              as String?,
      revocationEndpoint: freezed == revocationEndpoint
          ? _self.revocationEndpoint
          : revocationEndpoint // ignore: cast_nullable_to_non_nullable
              as String?,
      responseTypesSupported: null == responseTypesSupported
          ? _self.responseTypesSupported
          : responseTypesSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      grantTypesSupported: null == grantTypesSupported
          ? _self.grantTypesSupported
          : grantTypesSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      codeChallengeMethodsSupported: null == codeChallengeMethodsSupported
          ? _self.codeChallengeMethodsSupported
          : codeChallengeMethodsSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      tokenEndpointAuthMethodsSupported: null ==
              tokenEndpointAuthMethodsSupported
          ? _self.tokenEndpointAuthMethodsSupported
          : tokenEndpointAuthMethodsSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      scopesSupported: null == scopesSupported
          ? _self.scopesSupported
          : scopesSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// Adds pattern-matching-related methods to [OAuthServerMetadata].
extension OAuthServerMetadataPatterns on OAuthServerMetadata {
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
    TResult Function(_OAuthServerMetadata value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OAuthServerMetadata() when $default != null:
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
    TResult Function(_OAuthServerMetadata value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthServerMetadata():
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
    TResult? Function(_OAuthServerMetadata value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthServerMetadata() when $default != null:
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
            String issuer,
            @JsonKey(name: 'authorization_endpoint')
            String authorizationEndpoint,
            @JsonKey(name: 'token_endpoint') String tokenEndpoint,
            @JsonKey(name: 'registration_endpoint')
            String? registrationEndpoint,
            @JsonKey(name: 'revocation_endpoint') String? revocationEndpoint,
            @JsonKey(name: 'response_types_supported')
            List<String> responseTypesSupported,
            @JsonKey(name: 'grant_types_supported')
            List<String> grantTypesSupported,
            @JsonKey(name: 'code_challenge_methods_supported')
            List<String> codeChallengeMethodsSupported,
            @JsonKey(name: 'token_endpoint_auth_methods_supported')
            List<String> tokenEndpointAuthMethodsSupported,
            @JsonKey(name: 'scopes_supported') List<String> scopesSupported)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OAuthServerMetadata() when $default != null:
        return $default(
            _that.issuer,
            _that.authorizationEndpoint,
            _that.tokenEndpoint,
            _that.registrationEndpoint,
            _that.revocationEndpoint,
            _that.responseTypesSupported,
            _that.grantTypesSupported,
            _that.codeChallengeMethodsSupported,
            _that.tokenEndpointAuthMethodsSupported,
            _that.scopesSupported);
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
            String issuer,
            @JsonKey(name: 'authorization_endpoint')
            String authorizationEndpoint,
            @JsonKey(name: 'token_endpoint') String tokenEndpoint,
            @JsonKey(name: 'registration_endpoint')
            String? registrationEndpoint,
            @JsonKey(name: 'revocation_endpoint') String? revocationEndpoint,
            @JsonKey(name: 'response_types_supported')
            List<String> responseTypesSupported,
            @JsonKey(name: 'grant_types_supported')
            List<String> grantTypesSupported,
            @JsonKey(name: 'code_challenge_methods_supported')
            List<String> codeChallengeMethodsSupported,
            @JsonKey(name: 'token_endpoint_auth_methods_supported')
            List<String> tokenEndpointAuthMethodsSupported,
            @JsonKey(name: 'scopes_supported') List<String> scopesSupported)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthServerMetadata():
        return $default(
            _that.issuer,
            _that.authorizationEndpoint,
            _that.tokenEndpoint,
            _that.registrationEndpoint,
            _that.revocationEndpoint,
            _that.responseTypesSupported,
            _that.grantTypesSupported,
            _that.codeChallengeMethodsSupported,
            _that.tokenEndpointAuthMethodsSupported,
            _that.scopesSupported);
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
            String issuer,
            @JsonKey(name: 'authorization_endpoint')
            String authorizationEndpoint,
            @JsonKey(name: 'token_endpoint') String tokenEndpoint,
            @JsonKey(name: 'registration_endpoint')
            String? registrationEndpoint,
            @JsonKey(name: 'revocation_endpoint') String? revocationEndpoint,
            @JsonKey(name: 'response_types_supported')
            List<String> responseTypesSupported,
            @JsonKey(name: 'grant_types_supported')
            List<String> grantTypesSupported,
            @JsonKey(name: 'code_challenge_methods_supported')
            List<String> codeChallengeMethodsSupported,
            @JsonKey(name: 'token_endpoint_auth_methods_supported')
            List<String> tokenEndpointAuthMethodsSupported,
            @JsonKey(name: 'scopes_supported') List<String> scopesSupported)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthServerMetadata() when $default != null:
        return $default(
            _that.issuer,
            _that.authorizationEndpoint,
            _that.tokenEndpoint,
            _that.registrationEndpoint,
            _that.revocationEndpoint,
            _that.responseTypesSupported,
            _that.grantTypesSupported,
            _that.codeChallengeMethodsSupported,
            _that.tokenEndpointAuthMethodsSupported,
            _that.scopesSupported);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _OAuthServerMetadata implements OAuthServerMetadata {
  const _OAuthServerMetadata(
      {required this.issuer,
      @JsonKey(name: 'authorization_endpoint')
      required this.authorizationEndpoint,
      @JsonKey(name: 'token_endpoint') required this.tokenEndpoint,
      @JsonKey(name: 'registration_endpoint') this.registrationEndpoint,
      @JsonKey(name: 'revocation_endpoint') this.revocationEndpoint,
      @JsonKey(name: 'response_types_supported')
      List<String> responseTypesSupported = const [],
      @JsonKey(name: 'grant_types_supported')
      List<String> grantTypesSupported = const [],
      @JsonKey(name: 'code_challenge_methods_supported')
      List<String> codeChallengeMethodsSupported = const [],
      @JsonKey(name: 'token_endpoint_auth_methods_supported')
      List<String> tokenEndpointAuthMethodsSupported = const [],
      @JsonKey(name: 'scopes_supported')
      List<String> scopesSupported = const []})
      : _responseTypesSupported = responseTypesSupported,
        _grantTypesSupported = grantTypesSupported,
        _codeChallengeMethodsSupported = codeChallengeMethodsSupported,
        _tokenEndpointAuthMethodsSupported = tokenEndpointAuthMethodsSupported,
        _scopesSupported = scopesSupported;
  factory _OAuthServerMetadata.fromJson(Map<String, dynamic> json) =>
      _$OAuthServerMetadataFromJson(json);

  @override
  final String issuer;
  @override
  @JsonKey(name: 'authorization_endpoint')
  final String authorizationEndpoint;
  @override
  @JsonKey(name: 'token_endpoint')
  final String tokenEndpoint;
  @override
  @JsonKey(name: 'registration_endpoint')
  final String? registrationEndpoint;
  @override
  @JsonKey(name: 'revocation_endpoint')
  final String? revocationEndpoint;
  final List<String> _responseTypesSupported;
  @override
  @JsonKey(name: 'response_types_supported')
  List<String> get responseTypesSupported {
    if (_responseTypesSupported is EqualUnmodifiableListView)
      return _responseTypesSupported;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_responseTypesSupported);
  }

  final List<String> _grantTypesSupported;
  @override
  @JsonKey(name: 'grant_types_supported')
  List<String> get grantTypesSupported {
    if (_grantTypesSupported is EqualUnmodifiableListView)
      return _grantTypesSupported;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_grantTypesSupported);
  }

  final List<String> _codeChallengeMethodsSupported;
  @override
  @JsonKey(name: 'code_challenge_methods_supported')
  List<String> get codeChallengeMethodsSupported {
    if (_codeChallengeMethodsSupported is EqualUnmodifiableListView)
      return _codeChallengeMethodsSupported;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_codeChallengeMethodsSupported);
  }

  final List<String> _tokenEndpointAuthMethodsSupported;
  @override
  @JsonKey(name: 'token_endpoint_auth_methods_supported')
  List<String> get tokenEndpointAuthMethodsSupported {
    if (_tokenEndpointAuthMethodsSupported is EqualUnmodifiableListView)
      return _tokenEndpointAuthMethodsSupported;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tokenEndpointAuthMethodsSupported);
  }

  final List<String> _scopesSupported;
  @override
  @JsonKey(name: 'scopes_supported')
  List<String> get scopesSupported {
    if (_scopesSupported is EqualUnmodifiableListView) return _scopesSupported;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_scopesSupported);
  }

  /// Create a copy of OAuthServerMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OAuthServerMetadataCopyWith<_OAuthServerMetadata> get copyWith =>
      __$OAuthServerMetadataCopyWithImpl<_OAuthServerMetadata>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OAuthServerMetadataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OAuthServerMetadata &&
            (identical(other.issuer, issuer) || other.issuer == issuer) &&
            (identical(other.authorizationEndpoint, authorizationEndpoint) ||
                other.authorizationEndpoint == authorizationEndpoint) &&
            (identical(other.tokenEndpoint, tokenEndpoint) ||
                other.tokenEndpoint == tokenEndpoint) &&
            (identical(other.registrationEndpoint, registrationEndpoint) ||
                other.registrationEndpoint == registrationEndpoint) &&
            (identical(other.revocationEndpoint, revocationEndpoint) ||
                other.revocationEndpoint == revocationEndpoint) &&
            const DeepCollectionEquality().equals(
                other.responseTypesSupported, _responseTypesSupported) &&
            const DeepCollectionEquality()
                .equals(other.grantTypesSupported, _grantTypesSupported) &&
            const DeepCollectionEquality().equals(
                other.codeChallengeMethodsSupported,
                _codeChallengeMethodsSupported) &&
            const DeepCollectionEquality().equals(
                other.tokenEndpointAuthMethodsSupported,
                _tokenEndpointAuthMethodsSupported) &&
            const DeepCollectionEquality()
                .equals(other.scopesSupported, _scopesSupported));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        issuer,
        authorizationEndpoint,
        tokenEndpoint,
        registrationEndpoint,
        revocationEndpoint,
        const DeepCollectionEquality().hash(_responseTypesSupported),
        const DeepCollectionEquality().hash(_grantTypesSupported),
        const DeepCollectionEquality().hash(_codeChallengeMethodsSupported),
        const DeepCollectionEquality().hash(_tokenEndpointAuthMethodsSupported),
        const DeepCollectionEquality().hash(_scopesSupported));
  }

  @override
  String toString() {
    return 'OAuthServerMetadata(issuer: $issuer, authorizationEndpoint: $authorizationEndpoint, tokenEndpoint: $tokenEndpoint, registrationEndpoint: $registrationEndpoint, revocationEndpoint: $revocationEndpoint, responseTypesSupported: $responseTypesSupported, grantTypesSupported: $grantTypesSupported, codeChallengeMethodsSupported: $codeChallengeMethodsSupported, tokenEndpointAuthMethodsSupported: $tokenEndpointAuthMethodsSupported, scopesSupported: $scopesSupported)';
  }
}

/// @nodoc
abstract mixin class _$OAuthServerMetadataCopyWith<$Res>
    implements $OAuthServerMetadataCopyWith<$Res> {
  factory _$OAuthServerMetadataCopyWith(_OAuthServerMetadata value,
          $Res Function(_OAuthServerMetadata) _then) =
      __$OAuthServerMetadataCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String issuer,
      @JsonKey(name: 'authorization_endpoint') String authorizationEndpoint,
      @JsonKey(name: 'token_endpoint') String tokenEndpoint,
      @JsonKey(name: 'registration_endpoint') String? registrationEndpoint,
      @JsonKey(name: 'revocation_endpoint') String? revocationEndpoint,
      @JsonKey(name: 'response_types_supported')
      List<String> responseTypesSupported,
      @JsonKey(name: 'grant_types_supported') List<String> grantTypesSupported,
      @JsonKey(name: 'code_challenge_methods_supported')
      List<String> codeChallengeMethodsSupported,
      @JsonKey(name: 'token_endpoint_auth_methods_supported')
      List<String> tokenEndpointAuthMethodsSupported,
      @JsonKey(name: 'scopes_supported') List<String> scopesSupported});
}

/// @nodoc
class __$OAuthServerMetadataCopyWithImpl<$Res>
    implements _$OAuthServerMetadataCopyWith<$Res> {
  __$OAuthServerMetadataCopyWithImpl(this._self, this._then);

  final _OAuthServerMetadata _self;
  final $Res Function(_OAuthServerMetadata) _then;

  /// Create a copy of OAuthServerMetadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? issuer = null,
    Object? authorizationEndpoint = null,
    Object? tokenEndpoint = null,
    Object? registrationEndpoint = freezed,
    Object? revocationEndpoint = freezed,
    Object? responseTypesSupported = null,
    Object? grantTypesSupported = null,
    Object? codeChallengeMethodsSupported = null,
    Object? tokenEndpointAuthMethodsSupported = null,
    Object? scopesSupported = null,
  }) {
    return _then(_OAuthServerMetadata(
      issuer: null == issuer
          ? _self.issuer
          : issuer // ignore: cast_nullable_to_non_nullable
              as String,
      authorizationEndpoint: null == authorizationEndpoint
          ? _self.authorizationEndpoint
          : authorizationEndpoint // ignore: cast_nullable_to_non_nullable
              as String,
      tokenEndpoint: null == tokenEndpoint
          ? _self.tokenEndpoint
          : tokenEndpoint // ignore: cast_nullable_to_non_nullable
              as String,
      registrationEndpoint: freezed == registrationEndpoint
          ? _self.registrationEndpoint
          : registrationEndpoint // ignore: cast_nullable_to_non_nullable
              as String?,
      revocationEndpoint: freezed == revocationEndpoint
          ? _self.revocationEndpoint
          : revocationEndpoint // ignore: cast_nullable_to_non_nullable
              as String?,
      responseTypesSupported: null == responseTypesSupported
          ? _self._responseTypesSupported
          : responseTypesSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      grantTypesSupported: null == grantTypesSupported
          ? _self._grantTypesSupported
          : grantTypesSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      codeChallengeMethodsSupported: null == codeChallengeMethodsSupported
          ? _self._codeChallengeMethodsSupported
          : codeChallengeMethodsSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      tokenEndpointAuthMethodsSupported: null ==
              tokenEndpointAuthMethodsSupported
          ? _self._tokenEndpointAuthMethodsSupported
          : tokenEndpointAuthMethodsSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
      scopesSupported: null == scopesSupported
          ? _self._scopesSupported
          : scopesSupported // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
mixin _$OAuthClientRegistration {
  String get serverUrl;
  String get clientId;
  String get redirectUri;
  OAuthServerMetadata get metadata;

  /// Create a copy of OAuthClientRegistration
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OAuthClientRegistrationCopyWith<OAuthClientRegistration> get copyWith =>
      _$OAuthClientRegistrationCopyWithImpl<OAuthClientRegistration>(
          this as OAuthClientRegistration, _$identity);

  /// Serializes this OAuthClientRegistration to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as OAuthClientRegistration;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OAuthClientRegistration &&
            (identical(other.serverUrl, _this.serverUrl) ||
                other.serverUrl == _this.serverUrl) &&
            (identical(other.clientId, _this.clientId) ||
                other.clientId == _this.clientId) &&
            (identical(other.redirectUri, _this.redirectUri) ||
                other.redirectUri == _this.redirectUri) &&
            (identical(other.metadata, _this.metadata) ||
                other.metadata == _this.metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as OAuthClientRegistration;
    return Object.hash(runtimeType, _this.serverUrl, _this.clientId,
        _this.redirectUri, _this.metadata);
  }

  @override
  String toString() {
    final _this = this as OAuthClientRegistration;
    return 'OAuthClientRegistration(serverUrl: ${_this.serverUrl}, clientId: ${_this.clientId}, redirectUri: ${_this.redirectUri}, metadata: ${_this.metadata})';
  }
}

/// @nodoc
abstract mixin class $OAuthClientRegistrationCopyWith<$Res> {
  factory $OAuthClientRegistrationCopyWith(OAuthClientRegistration value,
          $Res Function(OAuthClientRegistration) _then) =
      _$OAuthClientRegistrationCopyWithImpl;
  @useResult
  $Res call(
      {String serverUrl,
      String clientId,
      String redirectUri,
      OAuthServerMetadata metadata});

  $OAuthServerMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class _$OAuthClientRegistrationCopyWithImpl<$Res>
    implements $OAuthClientRegistrationCopyWith<$Res> {
  _$OAuthClientRegistrationCopyWithImpl(this._self, this._then);

  final OAuthClientRegistration _self;
  final $Res Function(OAuthClientRegistration) _then;

  /// Create a copy of OAuthClientRegistration
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? serverUrl = null,
    Object? clientId = null,
    Object? redirectUri = null,
    Object? metadata = null,
  }) {
    return _then(OAuthClientRegistration(
      serverUrl: null == serverUrl
          ? _self.serverUrl
          : serverUrl // ignore: cast_nullable_to_non_nullable
              as String,
      clientId: null == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as String,
      redirectUri: null == redirectUri
          ? _self.redirectUri
          : redirectUri // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: null == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as OAuthServerMetadata,
    ));
  }

  /// Create a copy of OAuthClientRegistration
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OAuthServerMetadataCopyWith<$Res> get metadata {
    return $OAuthServerMetadataCopyWith<$Res>(_self.metadata, (value) {
      return _then(_self.copyWith(metadata: value));
    });
  }
}

/// Adds pattern-matching-related methods to [OAuthClientRegistration].
extension OAuthClientRegistrationPatterns on OAuthClientRegistration {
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
    TResult Function(_OAuthClientRegistration value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OAuthClientRegistration() when $default != null:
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
    TResult Function(_OAuthClientRegistration value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthClientRegistration():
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
    TResult? Function(_OAuthClientRegistration value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthClientRegistration() when $default != null:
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
    TResult Function(String serverUrl, String clientId, String redirectUri,
            OAuthServerMetadata metadata)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OAuthClientRegistration() when $default != null:
        return $default(
            _that.serverUrl, _that.clientId, _that.redirectUri, _that.metadata);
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
    TResult Function(String serverUrl, String clientId, String redirectUri,
            OAuthServerMetadata metadata)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthClientRegistration():
        return $default(
            _that.serverUrl, _that.clientId, _that.redirectUri, _that.metadata);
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
    TResult? Function(String serverUrl, String clientId, String redirectUri,
            OAuthServerMetadata metadata)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OAuthClientRegistration() when $default != null:
        return $default(
            _that.serverUrl, _that.clientId, _that.redirectUri, _that.metadata);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _OAuthClientRegistration implements OAuthClientRegistration {
  const _OAuthClientRegistration(
      {required this.serverUrl,
      required this.clientId,
      required this.redirectUri,
      required this.metadata});
  factory _OAuthClientRegistration.fromJson(Map<String, dynamic> json) =>
      _$OAuthClientRegistrationFromJson(json);

  @override
  final String serverUrl;
  @override
  final String clientId;
  @override
  final String redirectUri;
  @override
  final OAuthServerMetadata metadata;

  /// Create a copy of OAuthClientRegistration
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OAuthClientRegistrationCopyWith<_OAuthClientRegistration> get copyWith =>
      __$OAuthClientRegistrationCopyWithImpl<_OAuthClientRegistration>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OAuthClientRegistrationToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OAuthClientRegistration &&
            (identical(other.serverUrl, serverUrl) ||
                other.serverUrl == serverUrl) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.redirectUri, redirectUri) ||
                other.redirectUri == redirectUri) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, serverUrl, clientId, redirectUri, metadata);
  }

  @override
  String toString() {
    return 'OAuthClientRegistration(serverUrl: $serverUrl, clientId: $clientId, redirectUri: $redirectUri, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class _$OAuthClientRegistrationCopyWith<$Res>
    implements $OAuthClientRegistrationCopyWith<$Res> {
  factory _$OAuthClientRegistrationCopyWith(_OAuthClientRegistration value,
          $Res Function(_OAuthClientRegistration) _then) =
      __$OAuthClientRegistrationCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String serverUrl,
      String clientId,
      String redirectUri,
      OAuthServerMetadata metadata});

  @override
  $OAuthServerMetadataCopyWith<$Res> get metadata;
}

/// @nodoc
class __$OAuthClientRegistrationCopyWithImpl<$Res>
    implements _$OAuthClientRegistrationCopyWith<$Res> {
  __$OAuthClientRegistrationCopyWithImpl(this._self, this._then);

  final _OAuthClientRegistration _self;
  final $Res Function(_OAuthClientRegistration) _then;

  /// Create a copy of OAuthClientRegistration
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? serverUrl = null,
    Object? clientId = null,
    Object? redirectUri = null,
    Object? metadata = null,
  }) {
    return _then(_OAuthClientRegistration(
      serverUrl: null == serverUrl
          ? _self.serverUrl
          : serverUrl // ignore: cast_nullable_to_non_nullable
              as String,
      clientId: null == clientId
          ? _self.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as String,
      redirectUri: null == redirectUri
          ? _self.redirectUri
          : redirectUri // ignore: cast_nullable_to_non_nullable
              as String,
      metadata: null == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as OAuthServerMetadata,
    ));
  }

  /// Create a copy of OAuthClientRegistration
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OAuthServerMetadataCopyWith<$Res> get metadata {
    return $OAuthServerMetadataCopyWith<$Res>(_self.metadata, (value) {
      return _then(_self.copyWith(metadata: value));
    });
  }
}

/// @nodoc
mixin _$AuthTokens {
  String get accessToken;
  String get refreshToken;
  DateTime get expiresAt;
  String get tokenType;
  String? get scope;

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AuthTokensCopyWith<AuthTokens> get copyWith =>
      _$AuthTokensCopyWithImpl<AuthTokens>(this as AuthTokens, _$identity);

  /// Serializes this AuthTokens to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as AuthTokens;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AuthTokens &&
            (identical(other.accessToken, _this.accessToken) ||
                other.accessToken == _this.accessToken) &&
            (identical(other.refreshToken, _this.refreshToken) ||
                other.refreshToken == _this.refreshToken) &&
            (identical(other.expiresAt, _this.expiresAt) ||
                other.expiresAt == _this.expiresAt) &&
            (identical(other.tokenType, _this.tokenType) ||
                other.tokenType == _this.tokenType) &&
            (identical(other.scope, _this.scope) ||
                other.scope == _this.scope));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as AuthTokens;
    return Object.hash(runtimeType, _this.accessToken, _this.refreshToken,
        _this.expiresAt, _this.tokenType, _this.scope);
  }

  @override
  String toString() {
    final _this = this as AuthTokens;
    return 'AuthTokens(accessToken: ${_this.accessToken}, refreshToken: ${_this.refreshToken}, expiresAt: ${_this.expiresAt}, tokenType: ${_this.tokenType}, scope: ${_this.scope})';
  }
}

/// @nodoc
abstract mixin class $AuthTokensCopyWith<$Res> {
  factory $AuthTokensCopyWith(
          AuthTokens value, $Res Function(AuthTokens) _then) =
      _$AuthTokensCopyWithImpl;
  @useResult
  $Res call(
      {String accessToken,
      String refreshToken,
      DateTime expiresAt,
      String tokenType,
      String? scope});
}

/// @nodoc
class _$AuthTokensCopyWithImpl<$Res> implements $AuthTokensCopyWith<$Res> {
  _$AuthTokensCopyWithImpl(this._self, this._then);

  final AuthTokens _self;
  final $Res Function(AuthTokens) _then;

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? expiresAt = null,
    Object? tokenType = null,
    Object? scope = freezed,
  }) {
    return _then(AuthTokens(
      accessToken: null == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      tokenType: null == tokenType
          ? _self.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      scope: freezed == scope
          ? _self.scope
          : scope // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AuthTokens].
extension AuthTokensPatterns on AuthTokens {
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
    TResult Function(_AuthTokens value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthTokens() when $default != null:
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
    TResult Function(_AuthTokens value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthTokens():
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
    TResult? Function(_AuthTokens value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthTokens() when $default != null:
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
    TResult Function(String accessToken, String refreshToken,
            DateTime expiresAt, String tokenType, String? scope)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AuthTokens() when $default != null:
        return $default(_that.accessToken, _that.refreshToken, _that.expiresAt,
            _that.tokenType, _that.scope);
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
    TResult Function(String accessToken, String refreshToken,
            DateTime expiresAt, String tokenType, String? scope)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthTokens():
        return $default(_that.accessToken, _that.refreshToken, _that.expiresAt,
            _that.tokenType, _that.scope);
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
    TResult? Function(String accessToken, String refreshToken,
            DateTime expiresAt, String tokenType, String? scope)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AuthTokens() when $default != null:
        return $default(_that.accessToken, _that.refreshToken, _that.expiresAt,
            _that.tokenType, _that.scope);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AuthTokens implements AuthTokens {
  const _AuthTokens(
      {required this.accessToken,
      required this.refreshToken,
      required this.expiresAt,
      this.tokenType = 'Bearer',
      this.scope});
  factory _AuthTokens.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensFromJson(json);

  @override
  final String accessToken;
  @override
  final String refreshToken;
  @override
  final DateTime expiresAt;
  @override
  @JsonKey()
  final String tokenType;
  @override
  final String? scope;

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AuthTokensCopyWith<_AuthTokens> get copyWith =>
      __$AuthTokensCopyWithImpl<_AuthTokens>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AuthTokensToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AuthTokens &&
            (identical(other.accessToken, accessToken) ||
                other.accessToken == accessToken) &&
            (identical(other.refreshToken, refreshToken) ||
                other.refreshToken == refreshToken) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.tokenType, tokenType) ||
                other.tokenType == tokenType) &&
            (identical(other.scope, scope) || other.scope == scope));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, accessToken, refreshToken, expiresAt, tokenType, scope);
  }

  @override
  String toString() {
    return 'AuthTokens(accessToken: $accessToken, refreshToken: $refreshToken, expiresAt: $expiresAt, tokenType: $tokenType, scope: $scope)';
  }
}

/// @nodoc
abstract mixin class _$AuthTokensCopyWith<$Res>
    implements $AuthTokensCopyWith<$Res> {
  factory _$AuthTokensCopyWith(
          _AuthTokens value, $Res Function(_AuthTokens) _then) =
      __$AuthTokensCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String accessToken,
      String refreshToken,
      DateTime expiresAt,
      String tokenType,
      String? scope});
}

/// @nodoc
class __$AuthTokensCopyWithImpl<$Res> implements _$AuthTokensCopyWith<$Res> {
  __$AuthTokensCopyWithImpl(this._self, this._then);

  final _AuthTokens _self;
  final $Res Function(_AuthTokens) _then;

  /// Create a copy of AuthTokens
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accessToken = null,
    Object? refreshToken = null,
    Object? expiresAt = null,
    Object? tokenType = null,
    Object? scope = freezed,
  }) {
    return _then(_AuthTokens(
      accessToken: null == accessToken
          ? _self.accessToken
          : accessToken // ignore: cast_nullable_to_non_nullable
              as String,
      refreshToken: null == refreshToken
          ? _self.refreshToken
          : refreshToken // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      tokenType: null == tokenType
          ? _self.tokenType
          : tokenType // ignore: cast_nullable_to_non_nullable
              as String,
      scope: freezed == scope
          ? _self.scope
          : scope // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on

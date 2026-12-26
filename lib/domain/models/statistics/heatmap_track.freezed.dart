// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'heatmap_track.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HeatmapTrack {
  int get id;
  @JsonKey(name: 'public_uuid')
  String? get publicUuid;
  String get name;
  String get type;
  @JsonKey(name: 'sub_type')
  String? get subType;
  DateTime get date;
  @JsonKey(name: 'total_distance')
  double get totalDistance;
  @JsonKey(name: 'total_duration')
  int get totalDuration;
  String get polyline;

  /// Create a copy of HeatmapTrack
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HeatmapTrackCopyWith<HeatmapTrack> get copyWith =>
      _$HeatmapTrackCopyWithImpl<HeatmapTrack>(
          this as HeatmapTrack, _$identity);

  /// Serializes this HeatmapTrack to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as HeatmapTrack;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HeatmapTrack &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.publicUuid, _this.publicUuid) ||
                other.publicUuid == _this.publicUuid) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.subType, _this.subType) ||
                other.subType == _this.subType) &&
            (identical(other.date, _this.date) || other.date == _this.date) &&
            (identical(other.totalDistance, _this.totalDistance) ||
                other.totalDistance == _this.totalDistance) &&
            (identical(other.totalDuration, _this.totalDuration) ||
                other.totalDuration == _this.totalDuration) &&
            (identical(other.polyline, _this.polyline) ||
                other.polyline == _this.polyline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as HeatmapTrack;
    return Object.hash(
        runtimeType,
        _this.id,
        _this.publicUuid,
        _this.name,
        _this.type,
        _this.subType,
        _this.date,
        _this.totalDistance,
        _this.totalDuration,
        _this.polyline);
  }

  @override
  String toString() {
    final _this = this as HeatmapTrack;
    return 'HeatmapTrack(id: ${_this.id}, publicUuid: ${_this.publicUuid}, name: ${_this.name}, type: ${_this.type}, subType: ${_this.subType}, date: ${_this.date}, totalDistance: ${_this.totalDistance}, totalDuration: ${_this.totalDuration}, polyline: ${_this.polyline})';
  }
}

/// @nodoc
abstract mixin class $HeatmapTrackCopyWith<$Res> {
  factory $HeatmapTrackCopyWith(
          HeatmapTrack value, $Res Function(HeatmapTrack) _then) =
      _$HeatmapTrackCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'public_uuid') String? publicUuid,
      String name,
      String type,
      @JsonKey(name: 'sub_type') String? subType,
      DateTime date,
      @JsonKey(name: 'total_distance') double totalDistance,
      @JsonKey(name: 'total_duration') int totalDuration,
      String polyline});
}

/// @nodoc
class _$HeatmapTrackCopyWithImpl<$Res> implements $HeatmapTrackCopyWith<$Res> {
  _$HeatmapTrackCopyWithImpl(this._self, this._then);

  final HeatmapTrack _self;
  final $Res Function(HeatmapTrack) _then;

  /// Create a copy of HeatmapTrack
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? publicUuid = freezed,
    Object? name = null,
    Object? type = null,
    Object? subType = freezed,
    Object? date = null,
    Object? totalDistance = null,
    Object? totalDuration = null,
    Object? polyline = null,
  }) {
    return _then(HeatmapTrack(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      publicUuid: freezed == publicUuid
          ? _self.publicUuid
          : publicUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      subType: freezed == subType
          ? _self.subType
          : subType // ignore: cast_nullable_to_non_nullable
              as String?,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalDistance: null == totalDistance
          ? _self.totalDistance
          : totalDistance // ignore: cast_nullable_to_non_nullable
              as double,
      totalDuration: null == totalDuration
          ? _self.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as int,
      polyline: null == polyline
          ? _self.polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [HeatmapTrack].
extension HeatmapTrackPatterns on HeatmapTrack {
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
    TResult Function(_HeatmapTrack value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HeatmapTrack() when $default != null:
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
    TResult Function(_HeatmapTrack value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HeatmapTrack():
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
    TResult? Function(_HeatmapTrack value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HeatmapTrack() when $default != null:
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
            @JsonKey(name: 'public_uuid') String? publicUuid,
            String name,
            String type,
            @JsonKey(name: 'sub_type') String? subType,
            DateTime date,
            @JsonKey(name: 'total_distance') double totalDistance,
            @JsonKey(name: 'total_duration') int totalDuration,
            String polyline)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HeatmapTrack() when $default != null:
        return $default(
            _that.id,
            _that.publicUuid,
            _that.name,
            _that.type,
            _that.subType,
            _that.date,
            _that.totalDistance,
            _that.totalDuration,
            _that.polyline);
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
            @JsonKey(name: 'public_uuid') String? publicUuid,
            String name,
            String type,
            @JsonKey(name: 'sub_type') String? subType,
            DateTime date,
            @JsonKey(name: 'total_distance') double totalDistance,
            @JsonKey(name: 'total_duration') int totalDuration,
            String polyline)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HeatmapTrack():
        return $default(
            _that.id,
            _that.publicUuid,
            _that.name,
            _that.type,
            _that.subType,
            _that.date,
            _that.totalDistance,
            _that.totalDuration,
            _that.polyline);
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
            @JsonKey(name: 'public_uuid') String? publicUuid,
            String name,
            String type,
            @JsonKey(name: 'sub_type') String? subType,
            DateTime date,
            @JsonKey(name: 'total_distance') double totalDistance,
            @JsonKey(name: 'total_duration') int totalDuration,
            String polyline)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HeatmapTrack() when $default != null:
        return $default(
            _that.id,
            _that.publicUuid,
            _that.name,
            _that.type,
            _that.subType,
            _that.date,
            _that.totalDistance,
            _that.totalDuration,
            _that.polyline);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _HeatmapTrack implements HeatmapTrack {
  const _HeatmapTrack(
      {required this.id,
      @JsonKey(name: 'public_uuid') this.publicUuid,
      this.name = '',
      this.type = '',
      @JsonKey(name: 'sub_type') this.subType,
      required this.date,
      @JsonKey(name: 'total_distance') this.totalDistance = 0.0,
      @JsonKey(name: 'total_duration') this.totalDuration = 0,
      this.polyline = ''});
  factory _HeatmapTrack.fromJson(Map<String, dynamic> json) =>
      _$HeatmapTrackFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'public_uuid')
  final String? publicUuid;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String type;
  @override
  @JsonKey(name: 'sub_type')
  final String? subType;
  @override
  final DateTime date;
  @override
  @JsonKey(name: 'total_distance')
  final double totalDistance;
  @override
  @JsonKey(name: 'total_duration')
  final int totalDuration;
  @override
  @JsonKey()
  final String polyline;

  /// Create a copy of HeatmapTrack
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HeatmapTrackCopyWith<_HeatmapTrack> get copyWith =>
      __$HeatmapTrackCopyWithImpl<_HeatmapTrack>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$HeatmapTrackToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HeatmapTrack &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.publicUuid, publicUuid) ||
                other.publicUuid == publicUuid) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.subType, subType) || other.subType == subType) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.totalDistance, totalDistance) ||
                other.totalDistance == totalDistance) &&
            (identical(other.totalDuration, totalDuration) ||
                other.totalDuration == totalDuration) &&
            (identical(other.polyline, polyline) ||
                other.polyline == polyline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, id, publicUuid, name, type, subType, date,
        totalDistance, totalDuration, polyline);
  }

  @override
  String toString() {
    return 'HeatmapTrack(id: $id, publicUuid: $publicUuid, name: $name, type: $type, subType: $subType, date: $date, totalDistance: $totalDistance, totalDuration: $totalDuration, polyline: $polyline)';
  }
}

/// @nodoc
abstract mixin class _$HeatmapTrackCopyWith<$Res>
    implements $HeatmapTrackCopyWith<$Res> {
  factory _$HeatmapTrackCopyWith(
          _HeatmapTrack value, $Res Function(_HeatmapTrack) _then) =
      __$HeatmapTrackCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'public_uuid') String? publicUuid,
      String name,
      String type,
      @JsonKey(name: 'sub_type') String? subType,
      DateTime date,
      @JsonKey(name: 'total_distance') double totalDistance,
      @JsonKey(name: 'total_duration') int totalDuration,
      String polyline});
}

/// @nodoc
class __$HeatmapTrackCopyWithImpl<$Res>
    implements _$HeatmapTrackCopyWith<$Res> {
  __$HeatmapTrackCopyWithImpl(this._self, this._then);

  final _HeatmapTrack _self;
  final $Res Function(_HeatmapTrack) _then;

  /// Create a copy of HeatmapTrack
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? publicUuid = freezed,
    Object? name = null,
    Object? type = null,
    Object? subType = freezed,
    Object? date = null,
    Object? totalDistance = null,
    Object? totalDuration = null,
    Object? polyline = null,
  }) {
    return _then(_HeatmapTrack(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      publicUuid: freezed == publicUuid
          ? _self.publicUuid
          : publicUuid // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      subType: freezed == subType
          ? _self.subType
          : subType // ignore: cast_nullable_to_non_nullable
              as String?,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalDistance: null == totalDistance
          ? _self.totalDistance
          : totalDistance // ignore: cast_nullable_to_non_nullable
              as double,
      totalDuration: null == totalDuration
          ? _self.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as int,
      polyline: null == polyline
          ? _self.polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on

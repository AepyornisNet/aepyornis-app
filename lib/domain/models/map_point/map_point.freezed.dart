// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'map_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MapPoint {
  double get distance;
  int get duration;
  double get elevation;
  Map<String, dynamic> get extraMetrics;
  double get lat;
  double get lng;
  DateTime get time;
  double get totalDistance;
  int get totalDuration;

  /// Create a copy of MapPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MapPointCopyWith<MapPoint> get copyWith =>
      _$MapPointCopyWithImpl<MapPoint>(this as MapPoint, _$identity);

  /// Serializes this MapPoint to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as MapPoint;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MapPoint &&
            (identical(other.distance, _this.distance) ||
                other.distance == _this.distance) &&
            (identical(other.duration, _this.duration) ||
                other.duration == _this.duration) &&
            (identical(other.elevation, _this.elevation) ||
                other.elevation == _this.elevation) &&
            const DeepCollectionEquality()
                .equals(other.extraMetrics, _this.extraMetrics) &&
            (identical(other.lat, _this.lat) || other.lat == _this.lat) &&
            (identical(other.lng, _this.lng) || other.lng == _this.lng) &&
            (identical(other.time, _this.time) || other.time == _this.time) &&
            (identical(other.totalDistance, _this.totalDistance) ||
                other.totalDistance == _this.totalDistance) &&
            (identical(other.totalDuration, _this.totalDuration) ||
                other.totalDuration == _this.totalDuration));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as MapPoint;
    return Object.hash(
        runtimeType,
        _this.distance,
        _this.duration,
        _this.elevation,
        const DeepCollectionEquality().hash(_this.extraMetrics),
        _this.lat,
        _this.lng,
        _this.time,
        _this.totalDistance,
        _this.totalDuration);
  }

  @override
  String toString() {
    final _this = this as MapPoint;
    return 'MapPoint(distance: ${_this.distance}, duration: ${_this.duration}, elevation: ${_this.elevation}, extraMetrics: ${_this.extraMetrics}, lat: ${_this.lat}, lng: ${_this.lng}, time: ${_this.time}, totalDistance: ${_this.totalDistance}, totalDuration: ${_this.totalDuration})';
  }
}

/// @nodoc
abstract mixin class $MapPointCopyWith<$Res> {
  factory $MapPointCopyWith(MapPoint value, $Res Function(MapPoint) _then) =
      _$MapPointCopyWithImpl;
  @useResult
  $Res call(
      {double distance,
      int duration,
      double elevation,
      Map<String, dynamic> extraMetrics,
      double lat,
      double lng,
      DateTime time,
      double totalDistance,
      int totalDuration});
}

/// @nodoc
class _$MapPointCopyWithImpl<$Res> implements $MapPointCopyWith<$Res> {
  _$MapPointCopyWithImpl(this._self, this._then);

  final MapPoint _self;
  final $Res Function(MapPoint) _then;

  /// Create a copy of MapPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? distance = null,
    Object? duration = null,
    Object? elevation = null,
    Object? extraMetrics = null,
    Object? lat = null,
    Object? lng = null,
    Object? time = null,
    Object? totalDistance = null,
    Object? totalDuration = null,
  }) {
    return _then(MapPoint(
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      elevation: null == elevation
          ? _self.elevation
          : elevation // ignore: cast_nullable_to_non_nullable
              as double,
      extraMetrics: null == extraMetrics
          ? _self.extraMetrics
          : extraMetrics // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      lat: null == lat
          ? _self.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _self.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      time: null == time
          ? _self.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalDistance: null == totalDistance
          ? _self.totalDistance
          : totalDistance // ignore: cast_nullable_to_non_nullable
              as double,
      totalDuration: null == totalDuration
          ? _self.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [MapPoint].
extension MapPointPatterns on MapPoint {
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
    TResult Function(_MapPoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MapPoint() when $default != null:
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
    TResult Function(_MapPoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPoint():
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
    TResult? Function(_MapPoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPoint() when $default != null:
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
            double distance,
            int duration,
            double elevation,
            Map<String, dynamic> extraMetrics,
            double lat,
            double lng,
            DateTime time,
            double totalDistance,
            int totalDuration)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MapPoint() when $default != null:
        return $default(
            _that.distance,
            _that.duration,
            _that.elevation,
            _that.extraMetrics,
            _that.lat,
            _that.lng,
            _that.time,
            _that.totalDistance,
            _that.totalDuration);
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
            double distance,
            int duration,
            double elevation,
            Map<String, dynamic> extraMetrics,
            double lat,
            double lng,
            DateTime time,
            double totalDistance,
            int totalDuration)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPoint():
        return $default(
            _that.distance,
            _that.duration,
            _that.elevation,
            _that.extraMetrics,
            _that.lat,
            _that.lng,
            _that.time,
            _that.totalDistance,
            _that.totalDuration);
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
            double distance,
            int duration,
            double elevation,
            Map<String, dynamic> extraMetrics,
            double lat,
            double lng,
            DateTime time,
            double totalDistance,
            int totalDuration)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MapPoint() when $default != null:
        return $default(
            _that.distance,
            _that.duration,
            _that.elevation,
            _that.extraMetrics,
            _that.lat,
            _that.lng,
            _that.time,
            _that.totalDistance,
            _that.totalDuration);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MapPoint extends MapPoint {
  const _MapPoint(
      {required this.distance,
      required this.duration,
      required this.elevation,
      Map<String, dynamic> extraMetrics = const {},
      required this.lat,
      required this.lng,
      required this.time,
      required this.totalDistance,
      required this.totalDuration})
      : _extraMetrics = extraMetrics,
        super._();
  factory _MapPoint.fromJson(Map<String, dynamic> json) =>
      _$MapPointFromJson(json);

  @override
  final double distance;
  @override
  final int duration;
  @override
  final double elevation;
  final Map<String, dynamic> _extraMetrics;
  @override
  @JsonKey()
  Map<String, dynamic> get extraMetrics {
    if (_extraMetrics is EqualUnmodifiableMapView) return _extraMetrics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraMetrics);
  }

  @override
  final double lat;
  @override
  final double lng;
  @override
  final DateTime time;
  @override
  final double totalDistance;
  @override
  final int totalDuration;

  /// Create a copy of MapPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MapPointCopyWith<_MapPoint> get copyWith =>
      __$MapPointCopyWithImpl<_MapPoint>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MapPointToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MapPoint &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.elevation, elevation) ||
                other.elevation == elevation) &&
            const DeepCollectionEquality()
                .equals(other.extraMetrics, _extraMetrics) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.time, time) || other.time == time) &&
            (identical(other.totalDistance, totalDistance) ||
                other.totalDistance == totalDistance) &&
            (identical(other.totalDuration, totalDuration) ||
                other.totalDuration == totalDuration));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        distance,
        duration,
        elevation,
        const DeepCollectionEquality().hash(_extraMetrics),
        lat,
        lng,
        time,
        totalDistance,
        totalDuration);
  }

  @override
  String toString() {
    return 'MapPoint(distance: $distance, duration: $duration, elevation: $elevation, extraMetrics: $extraMetrics, lat: $lat, lng: $lng, time: $time, totalDistance: $totalDistance, totalDuration: $totalDuration)';
  }
}

/// @nodoc
abstract mixin class _$MapPointCopyWith<$Res>
    implements $MapPointCopyWith<$Res> {
  factory _$MapPointCopyWith(_MapPoint value, $Res Function(_MapPoint) _then) =
      __$MapPointCopyWithImpl;
  @override
  @useResult
  $Res call(
      {double distance,
      int duration,
      double elevation,
      Map<String, dynamic> extraMetrics,
      double lat,
      double lng,
      DateTime time,
      double totalDistance,
      int totalDuration});
}

/// @nodoc
class __$MapPointCopyWithImpl<$Res> implements _$MapPointCopyWith<$Res> {
  __$MapPointCopyWithImpl(this._self, this._then);

  final _MapPoint _self;
  final $Res Function(_MapPoint) _then;

  /// Create a copy of MapPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? distance = null,
    Object? duration = null,
    Object? elevation = null,
    Object? extraMetrics = null,
    Object? lat = null,
    Object? lng = null,
    Object? time = null,
    Object? totalDistance = null,
    Object? totalDuration = null,
  }) {
    return _then(_MapPoint(
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int,
      elevation: null == elevation
          ? _self.elevation
          : elevation // ignore: cast_nullable_to_non_nullable
              as double,
      extraMetrics: null == extraMetrics
          ? _self._extraMetrics
          : extraMetrics // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      lat: null == lat
          ? _self.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _self.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      time: null == time
          ? _self.time
          : time // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalDistance: null == totalDistance
          ? _self.totalDistance
          : totalDistance // ignore: cast_nullable_to_non_nullable
              as double,
      totalDuration: null == totalDuration
          ? _self.totalDuration
          : totalDuration // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on

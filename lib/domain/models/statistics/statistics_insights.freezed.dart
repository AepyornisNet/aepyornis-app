// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistics_insights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PeriodSummary {
  int get workouts;
  double get distance;
  @JsonKey(name: 'duration_seconds')
  double get durationSeconds;
  double get up;
  @JsonKey(name: 'active_days')
  int get activeDays;

  /// Create a copy of PeriodSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PeriodSummaryCopyWith<PeriodSummary> get copyWith =>
      _$PeriodSummaryCopyWithImpl<PeriodSummary>(
          this as PeriodSummary, _$identity);

  /// Serializes this PeriodSummary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as PeriodSummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PeriodSummary &&
            (identical(other.workouts, _this.workouts) ||
                other.workouts == _this.workouts) &&
            (identical(other.distance, _this.distance) ||
                other.distance == _this.distance) &&
            (identical(other.durationSeconds, _this.durationSeconds) ||
                other.durationSeconds == _this.durationSeconds) &&
            (identical(other.up, _this.up) || other.up == _this.up) &&
            (identical(other.activeDays, _this.activeDays) ||
                other.activeDays == _this.activeDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PeriodSummary;
    return Object.hash(runtimeType, _this.workouts, _this.distance,
        _this.durationSeconds, _this.up, _this.activeDays);
  }

  @override
  String toString() {
    final _this = this as PeriodSummary;
    return 'PeriodSummary(workouts: ${_this.workouts}, distance: ${_this.distance}, durationSeconds: ${_this.durationSeconds}, up: ${_this.up}, activeDays: ${_this.activeDays})';
  }
}

/// @nodoc
abstract mixin class $PeriodSummaryCopyWith<$Res> {
  factory $PeriodSummaryCopyWith(
          PeriodSummary value, $Res Function(PeriodSummary) _then) =
      _$PeriodSummaryCopyWithImpl;
  @useResult
  $Res call(
      {int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up,
      @JsonKey(name: 'active_days') int activeDays});
}

/// @nodoc
class _$PeriodSummaryCopyWithImpl<$Res>
    implements $PeriodSummaryCopyWith<$Res> {
  _$PeriodSummaryCopyWithImpl(this._self, this._then);

  final PeriodSummary _self;
  final $Res Function(PeriodSummary) _then;

  /// Create a copy of PeriodSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
    Object? activeDays = null,
  }) {
    return _then(PeriodSummary(
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
      activeDays: null == activeDays
          ? _self.activeDays
          : activeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [PeriodSummary].
extension PeriodSummaryPatterns on PeriodSummary {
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
    TResult Function(_PeriodSummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PeriodSummary() when $default != null:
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
    TResult Function(_PeriodSummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PeriodSummary():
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
    TResult? Function(_PeriodSummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PeriodSummary() when $default != null:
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
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up,
            @JsonKey(name: 'active_days') int activeDays)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PeriodSummary() when $default != null:
        return $default(_that.workouts, _that.distance, _that.durationSeconds,
            _that.up, _that.activeDays);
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
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up,
            @JsonKey(name: 'active_days') int activeDays)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PeriodSummary():
        return $default(_that.workouts, _that.distance, _that.durationSeconds,
            _that.up, _that.activeDays);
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
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up,
            @JsonKey(name: 'active_days') int activeDays)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PeriodSummary() when $default != null:
        return $default(_that.workouts, _that.distance, _that.durationSeconds,
            _that.up, _that.activeDays);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PeriodSummary implements PeriodSummary {
  const _PeriodSummary(
      {this.workouts = 0,
      this.distance = 0.0,
      @JsonKey(name: 'duration_seconds') this.durationSeconds = 0.0,
      this.up = 0.0,
      @JsonKey(name: 'active_days') this.activeDays = 0});
  factory _PeriodSummary.fromJson(Map<String, dynamic> json) =>
      _$PeriodSummaryFromJson(json);

  @override
  @JsonKey()
  final int workouts;
  @override
  @JsonKey()
  final double distance;
  @override
  @JsonKey(name: 'duration_seconds')
  final double durationSeconds;
  @override
  @JsonKey()
  final double up;
  @override
  @JsonKey(name: 'active_days')
  final int activeDays;

  /// Create a copy of PeriodSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PeriodSummaryCopyWith<_PeriodSummary> get copyWith =>
      __$PeriodSummaryCopyWithImpl<_PeriodSummary>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PeriodSummaryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PeriodSummary &&
            (identical(other.workouts, workouts) ||
                other.workouts == workouts) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.up, up) || other.up == up) &&
            (identical(other.activeDays, activeDays) ||
                other.activeDays == activeDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, workouts, distance, durationSeconds, up, activeDays);
  }

  @override
  String toString() {
    return 'PeriodSummary(workouts: $workouts, distance: $distance, durationSeconds: $durationSeconds, up: $up, activeDays: $activeDays)';
  }
}

/// @nodoc
abstract mixin class _$PeriodSummaryCopyWith<$Res>
    implements $PeriodSummaryCopyWith<$Res> {
  factory _$PeriodSummaryCopyWith(
          _PeriodSummary value, $Res Function(_PeriodSummary) _then) =
      __$PeriodSummaryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up,
      @JsonKey(name: 'active_days') int activeDays});
}

/// @nodoc
class __$PeriodSummaryCopyWithImpl<$Res>
    implements _$PeriodSummaryCopyWith<$Res> {
  __$PeriodSummaryCopyWithImpl(this._self, this._then);

  final _PeriodSummary _self;
  final $Res Function(_PeriodSummary) _then;

  /// Create a copy of PeriodSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
    Object? activeDays = null,
  }) {
    return _then(_PeriodSummary(
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
      activeDays: null == activeDays
          ? _self.activeDays
          : activeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$DailyActivityPoint {
  String get date;
  int get workouts;
  double get distance;
  @JsonKey(name: 'duration_seconds')
  double get durationSeconds;
  double get up;

  /// Create a copy of DailyActivityPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DailyActivityPointCopyWith<DailyActivityPoint> get copyWith =>
      _$DailyActivityPointCopyWithImpl<DailyActivityPoint>(
          this as DailyActivityPoint, _$identity);

  /// Serializes this DailyActivityPoint to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as DailyActivityPoint;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DailyActivityPoint &&
            (identical(other.date, _this.date) || other.date == _this.date) &&
            (identical(other.workouts, _this.workouts) ||
                other.workouts == _this.workouts) &&
            (identical(other.distance, _this.distance) ||
                other.distance == _this.distance) &&
            (identical(other.durationSeconds, _this.durationSeconds) ||
                other.durationSeconds == _this.durationSeconds) &&
            (identical(other.up, _this.up) || other.up == _this.up));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as DailyActivityPoint;
    return Object.hash(runtimeType, _this.date, _this.workouts, _this.distance,
        _this.durationSeconds, _this.up);
  }

  @override
  String toString() {
    final _this = this as DailyActivityPoint;
    return 'DailyActivityPoint(date: ${_this.date}, workouts: ${_this.workouts}, distance: ${_this.distance}, durationSeconds: ${_this.durationSeconds}, up: ${_this.up})';
  }
}

/// @nodoc
abstract mixin class $DailyActivityPointCopyWith<$Res> {
  factory $DailyActivityPointCopyWith(
          DailyActivityPoint value, $Res Function(DailyActivityPoint) _then) =
      _$DailyActivityPointCopyWithImpl;
  @useResult
  $Res call(
      {String date,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up});
}

/// @nodoc
class _$DailyActivityPointCopyWithImpl<$Res>
    implements $DailyActivityPointCopyWith<$Res> {
  _$DailyActivityPointCopyWithImpl(this._self, this._then);

  final DailyActivityPoint _self;
  final $Res Function(DailyActivityPoint) _then;

  /// Create a copy of DailyActivityPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
  }) {
    return _then(DailyActivityPoint(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [DailyActivityPoint].
extension DailyActivityPointPatterns on DailyActivityPoint {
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
    TResult Function(_DailyActivityPoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailyActivityPoint() when $default != null:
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
    TResult Function(_DailyActivityPoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyActivityPoint():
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
    TResult? Function(_DailyActivityPoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyActivityPoint() when $default != null:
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
            String date,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DailyActivityPoint() when $default != null:
        return $default(_that.date, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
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
            String date,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyActivityPoint():
        return $default(_that.date, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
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
            String date,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DailyActivityPoint() when $default != null:
        return $default(_that.date, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DailyActivityPoint implements DailyActivityPoint {
  const _DailyActivityPoint(
      {required this.date,
      this.workouts = 0,
      this.distance = 0.0,
      @JsonKey(name: 'duration_seconds') this.durationSeconds = 0.0,
      this.up = 0.0});
  factory _DailyActivityPoint.fromJson(Map<String, dynamic> json) =>
      _$DailyActivityPointFromJson(json);

  @override
  final String date;
  @override
  @JsonKey()
  final int workouts;
  @override
  @JsonKey()
  final double distance;
  @override
  @JsonKey(name: 'duration_seconds')
  final double durationSeconds;
  @override
  @JsonKey()
  final double up;

  /// Create a copy of DailyActivityPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DailyActivityPointCopyWith<_DailyActivityPoint> get copyWith =>
      __$DailyActivityPointCopyWithImpl<_DailyActivityPoint>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DailyActivityPointToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DailyActivityPoint &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.workouts, workouts) ||
                other.workouts == workouts) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.up, up) || other.up == up));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, date, workouts, distance, durationSeconds, up);
  }

  @override
  String toString() {
    return 'DailyActivityPoint(date: $date, workouts: $workouts, distance: $distance, durationSeconds: $durationSeconds, up: $up)';
  }
}

/// @nodoc
abstract mixin class _$DailyActivityPointCopyWith<$Res>
    implements $DailyActivityPointCopyWith<$Res> {
  factory _$DailyActivityPointCopyWith(
          _DailyActivityPoint value, $Res Function(_DailyActivityPoint) _then) =
      __$DailyActivityPointCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String date,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up});
}

/// @nodoc
class __$DailyActivityPointCopyWithImpl<$Res>
    implements _$DailyActivityPointCopyWith<$Res> {
  __$DailyActivityPointCopyWithImpl(this._self, this._then);

  final _DailyActivityPoint _self;
  final $Res Function(_DailyActivityPoint) _then;

  /// Create a copy of DailyActivityPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
  }) {
    return _then(_DailyActivityPoint(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$WeekdaySummary {
  int get weekday;
  int get workouts;
  double get distance;
  @JsonKey(name: 'duration_seconds')
  double get durationSeconds;
  double get up;

  /// Create a copy of WeekdaySummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WeekdaySummaryCopyWith<WeekdaySummary> get copyWith =>
      _$WeekdaySummaryCopyWithImpl<WeekdaySummary>(
          this as WeekdaySummary, _$identity);

  /// Serializes this WeekdaySummary to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as WeekdaySummary;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WeekdaySummary &&
            (identical(other.weekday, _this.weekday) ||
                other.weekday == _this.weekday) &&
            (identical(other.workouts, _this.workouts) ||
                other.workouts == _this.workouts) &&
            (identical(other.distance, _this.distance) ||
                other.distance == _this.distance) &&
            (identical(other.durationSeconds, _this.durationSeconds) ||
                other.durationSeconds == _this.durationSeconds) &&
            (identical(other.up, _this.up) || other.up == _this.up));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as WeekdaySummary;
    return Object.hash(runtimeType, _this.weekday, _this.workouts,
        _this.distance, _this.durationSeconds, _this.up);
  }

  @override
  String toString() {
    final _this = this as WeekdaySummary;
    return 'WeekdaySummary(weekday: ${_this.weekday}, workouts: ${_this.workouts}, distance: ${_this.distance}, durationSeconds: ${_this.durationSeconds}, up: ${_this.up})';
  }
}

/// @nodoc
abstract mixin class $WeekdaySummaryCopyWith<$Res> {
  factory $WeekdaySummaryCopyWith(
          WeekdaySummary value, $Res Function(WeekdaySummary) _then) =
      _$WeekdaySummaryCopyWithImpl;
  @useResult
  $Res call(
      {int weekday,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up});
}

/// @nodoc
class _$WeekdaySummaryCopyWithImpl<$Res>
    implements $WeekdaySummaryCopyWith<$Res> {
  _$WeekdaySummaryCopyWithImpl(this._self, this._then);

  final WeekdaySummary _self;
  final $Res Function(WeekdaySummary) _then;

  /// Create a copy of WeekdaySummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekday = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
  }) {
    return _then(WeekdaySummary(
      weekday: null == weekday
          ? _self.weekday
          : weekday // ignore: cast_nullable_to_non_nullable
              as int,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [WeekdaySummary].
extension WeekdaySummaryPatterns on WeekdaySummary {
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
    TResult Function(_WeekdaySummary value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WeekdaySummary() when $default != null:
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
    TResult Function(_WeekdaySummary value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WeekdaySummary():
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
    TResult? Function(_WeekdaySummary value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WeekdaySummary() when $default != null:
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
            int weekday,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WeekdaySummary() when $default != null:
        return $default(_that.weekday, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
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
            int weekday,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WeekdaySummary():
        return $default(_that.weekday, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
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
            int weekday,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WeekdaySummary() when $default != null:
        return $default(_that.weekday, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _WeekdaySummary implements WeekdaySummary {
  const _WeekdaySummary(
      {required this.weekday,
      this.workouts = 0,
      this.distance = 0.0,
      @JsonKey(name: 'duration_seconds') this.durationSeconds = 0.0,
      this.up = 0.0});
  factory _WeekdaySummary.fromJson(Map<String, dynamic> json) =>
      _$WeekdaySummaryFromJson(json);

  @override
  final int weekday;
  @override
  @JsonKey()
  final int workouts;
  @override
  @JsonKey()
  final double distance;
  @override
  @JsonKey(name: 'duration_seconds')
  final double durationSeconds;
  @override
  @JsonKey()
  final double up;

  /// Create a copy of WeekdaySummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WeekdaySummaryCopyWith<_WeekdaySummary> get copyWith =>
      __$WeekdaySummaryCopyWithImpl<_WeekdaySummary>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$WeekdaySummaryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WeekdaySummary &&
            (identical(other.weekday, weekday) || other.weekday == weekday) &&
            (identical(other.workouts, workouts) ||
                other.workouts == workouts) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.up, up) || other.up == up));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, weekday, workouts, distance, durationSeconds, up);
  }

  @override
  String toString() {
    return 'WeekdaySummary(weekday: $weekday, workouts: $workouts, distance: $distance, durationSeconds: $durationSeconds, up: $up)';
  }
}

/// @nodoc
abstract mixin class _$WeekdaySummaryCopyWith<$Res>
    implements $WeekdaySummaryCopyWith<$Res> {
  factory _$WeekdaySummaryCopyWith(
          _WeekdaySummary value, $Res Function(_WeekdaySummary) _then) =
      __$WeekdaySummaryCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int weekday,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up});
}

/// @nodoc
class __$WeekdaySummaryCopyWithImpl<$Res>
    implements _$WeekdaySummaryCopyWith<$Res> {
  __$WeekdaySummaryCopyWithImpl(this._self, this._then);

  final _WeekdaySummary _self;
  final $Res Function(_WeekdaySummary) _then;

  /// Create a copy of WeekdaySummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? weekday = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
  }) {
    return _then(_WeekdaySummary(
      weekday: null == weekday
          ? _self.weekday
          : weekday // ignore: cast_nullable_to_non_nullable
              as int,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$YearlyMonthPoint {
  int get month;
  int get workouts;
  double get distance;
  @JsonKey(name: 'duration_seconds')
  double get durationSeconds;
  double get up;

  /// Create a copy of YearlyMonthPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $YearlyMonthPointCopyWith<YearlyMonthPoint> get copyWith =>
      _$YearlyMonthPointCopyWithImpl<YearlyMonthPoint>(
          this as YearlyMonthPoint, _$identity);

  /// Serializes this YearlyMonthPoint to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as YearlyMonthPoint;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is YearlyMonthPoint &&
            (identical(other.month, _this.month) ||
                other.month == _this.month) &&
            (identical(other.workouts, _this.workouts) ||
                other.workouts == _this.workouts) &&
            (identical(other.distance, _this.distance) ||
                other.distance == _this.distance) &&
            (identical(other.durationSeconds, _this.durationSeconds) ||
                other.durationSeconds == _this.durationSeconds) &&
            (identical(other.up, _this.up) || other.up == _this.up));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as YearlyMonthPoint;
    return Object.hash(runtimeType, _this.month, _this.workouts, _this.distance,
        _this.durationSeconds, _this.up);
  }

  @override
  String toString() {
    final _this = this as YearlyMonthPoint;
    return 'YearlyMonthPoint(month: ${_this.month}, workouts: ${_this.workouts}, distance: ${_this.distance}, durationSeconds: ${_this.durationSeconds}, up: ${_this.up})';
  }
}

/// @nodoc
abstract mixin class $YearlyMonthPointCopyWith<$Res> {
  factory $YearlyMonthPointCopyWith(
          YearlyMonthPoint value, $Res Function(YearlyMonthPoint) _then) =
      _$YearlyMonthPointCopyWithImpl;
  @useResult
  $Res call(
      {int month,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up});
}

/// @nodoc
class _$YearlyMonthPointCopyWithImpl<$Res>
    implements $YearlyMonthPointCopyWith<$Res> {
  _$YearlyMonthPointCopyWithImpl(this._self, this._then);

  final YearlyMonthPoint _self;
  final $Res Function(YearlyMonthPoint) _then;

  /// Create a copy of YearlyMonthPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
  }) {
    return _then(YearlyMonthPoint(
      month: null == month
          ? _self.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [YearlyMonthPoint].
extension YearlyMonthPointPatterns on YearlyMonthPoint {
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
    TResult Function(_YearlyMonthPoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _YearlyMonthPoint() when $default != null:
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
    TResult Function(_YearlyMonthPoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyMonthPoint():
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
    TResult? Function(_YearlyMonthPoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyMonthPoint() when $default != null:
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
            int month,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _YearlyMonthPoint() when $default != null:
        return $default(_that.month, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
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
            int month,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyMonthPoint():
        return $default(_that.month, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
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
            int month,
            int workouts,
            double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds,
            double up)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyMonthPoint() when $default != null:
        return $default(_that.month, _that.workouts, _that.distance,
            _that.durationSeconds, _that.up);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _YearlyMonthPoint implements YearlyMonthPoint {
  const _YearlyMonthPoint(
      {required this.month,
      this.workouts = 0,
      this.distance = 0.0,
      @JsonKey(name: 'duration_seconds') this.durationSeconds = 0.0,
      this.up = 0.0});
  factory _YearlyMonthPoint.fromJson(Map<String, dynamic> json) =>
      _$YearlyMonthPointFromJson(json);

  @override
  final int month;
  @override
  @JsonKey()
  final int workouts;
  @override
  @JsonKey()
  final double distance;
  @override
  @JsonKey(name: 'duration_seconds')
  final double durationSeconds;
  @override
  @JsonKey()
  final double up;

  /// Create a copy of YearlyMonthPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$YearlyMonthPointCopyWith<_YearlyMonthPoint> get copyWith =>
      __$YearlyMonthPointCopyWithImpl<_YearlyMonthPoint>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$YearlyMonthPointToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _YearlyMonthPoint &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.workouts, workouts) ||
                other.workouts == workouts) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.up, up) || other.up == up));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, month, workouts, distance, durationSeconds, up);
  }

  @override
  String toString() {
    return 'YearlyMonthPoint(month: $month, workouts: $workouts, distance: $distance, durationSeconds: $durationSeconds, up: $up)';
  }
}

/// @nodoc
abstract mixin class _$YearlyMonthPointCopyWith<$Res>
    implements $YearlyMonthPointCopyWith<$Res> {
  factory _$YearlyMonthPointCopyWith(
          _YearlyMonthPoint value, $Res Function(_YearlyMonthPoint) _then) =
      __$YearlyMonthPointCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int month,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      double up});
}

/// @nodoc
class __$YearlyMonthPointCopyWithImpl<$Res>
    implements _$YearlyMonthPointCopyWith<$Res> {
  __$YearlyMonthPointCopyWithImpl(this._self, this._then);

  final _YearlyMonthPoint _self;
  final $Res Function(_YearlyMonthPoint) _then;

  /// Create a copy of YearlyMonthPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? month = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? up = null,
  }) {
    return _then(_YearlyMonthPoint(
      month: null == month
          ? _self.month
          : month // ignore: cast_nullable_to_non_nullable
              as int,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
      up: null == up
          ? _self.up
          : up // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$YearlyComparisonSeries {
  int get year;
  List<YearlyMonthPoint> get months;

  /// Create a copy of YearlyComparisonSeries
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $YearlyComparisonSeriesCopyWith<YearlyComparisonSeries> get copyWith =>
      _$YearlyComparisonSeriesCopyWithImpl<YearlyComparisonSeries>(
          this as YearlyComparisonSeries, _$identity);

  /// Serializes this YearlyComparisonSeries to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as YearlyComparisonSeries;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is YearlyComparisonSeries &&
            (identical(other.year, _this.year) || other.year == _this.year) &&
            const DeepCollectionEquality().equals(other.months, _this.months));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as YearlyComparisonSeries;
    return Object.hash(runtimeType, _this.year,
        const DeepCollectionEquality().hash(_this.months));
  }

  @override
  String toString() {
    final _this = this as YearlyComparisonSeries;
    return 'YearlyComparisonSeries(year: ${_this.year}, months: ${_this.months})';
  }
}

/// @nodoc
abstract mixin class $YearlyComparisonSeriesCopyWith<$Res> {
  factory $YearlyComparisonSeriesCopyWith(YearlyComparisonSeries value,
          $Res Function(YearlyComparisonSeries) _then) =
      _$YearlyComparisonSeriesCopyWithImpl;
  @useResult
  $Res call({int year, List<YearlyMonthPoint> months});
}

/// @nodoc
class _$YearlyComparisonSeriesCopyWithImpl<$Res>
    implements $YearlyComparisonSeriesCopyWith<$Res> {
  _$YearlyComparisonSeriesCopyWithImpl(this._self, this._then);

  final YearlyComparisonSeries _self;
  final $Res Function(YearlyComparisonSeries) _then;

  /// Create a copy of YearlyComparisonSeries
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? year = null,
    Object? months = null,
  }) {
    return _then(YearlyComparisonSeries(
      year: null == year
          ? _self.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      months: null == months
          ? _self.months
          : months // ignore: cast_nullable_to_non_nullable
              as List<YearlyMonthPoint>,
    ));
  }
}

/// Adds pattern-matching-related methods to [YearlyComparisonSeries].
extension YearlyComparisonSeriesPatterns on YearlyComparisonSeries {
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
    TResult Function(_YearlyComparisonSeries value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _YearlyComparisonSeries() when $default != null:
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
    TResult Function(_YearlyComparisonSeries value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyComparisonSeries():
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
    TResult? Function(_YearlyComparisonSeries value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyComparisonSeries() when $default != null:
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
    TResult Function(int year, List<YearlyMonthPoint> months)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _YearlyComparisonSeries() when $default != null:
        return $default(_that.year, _that.months);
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
    TResult Function(int year, List<YearlyMonthPoint> months) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyComparisonSeries():
        return $default(_that.year, _that.months);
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
    TResult? Function(int year, List<YearlyMonthPoint> months)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _YearlyComparisonSeries() when $default != null:
        return $default(_that.year, _that.months);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _YearlyComparisonSeries implements YearlyComparisonSeries {
  const _YearlyComparisonSeries(
      {required this.year, List<YearlyMonthPoint> months = const []})
      : _months = months;
  factory _YearlyComparisonSeries.fromJson(Map<String, dynamic> json) =>
      _$YearlyComparisonSeriesFromJson(json);

  @override
  final int year;
  final List<YearlyMonthPoint> _months;
  @override
  @JsonKey()
  List<YearlyMonthPoint> get months {
    if (_months is EqualUnmodifiableListView) return _months;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_months);
  }

  /// Create a copy of YearlyComparisonSeries
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$YearlyComparisonSeriesCopyWith<_YearlyComparisonSeries> get copyWith =>
      __$YearlyComparisonSeriesCopyWithImpl<_YearlyComparisonSeries>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$YearlyComparisonSeriesToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _YearlyComparisonSeries &&
            (identical(other.year, year) || other.year == year) &&
            const DeepCollectionEquality().equals(other.months, _months));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, year, const DeepCollectionEquality().hash(_months));
  }

  @override
  String toString() {
    return 'YearlyComparisonSeries(year: $year, months: $months)';
  }
}

/// @nodoc
abstract mixin class _$YearlyComparisonSeriesCopyWith<$Res>
    implements $YearlyComparisonSeriesCopyWith<$Res> {
  factory _$YearlyComparisonSeriesCopyWith(_YearlyComparisonSeries value,
          $Res Function(_YearlyComparisonSeries) _then) =
      __$YearlyComparisonSeriesCopyWithImpl;
  @override
  @useResult
  $Res call({int year, List<YearlyMonthPoint> months});
}

/// @nodoc
class __$YearlyComparisonSeriesCopyWithImpl<$Res>
    implements _$YearlyComparisonSeriesCopyWith<$Res> {
  __$YearlyComparisonSeriesCopyWithImpl(this._self, this._then);

  final _YearlyComparisonSeries _self;
  final $Res Function(_YearlyComparisonSeries) _then;

  /// Create a copy of YearlyComparisonSeries
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? year = null,
    Object? months = null,
  }) {
    return _then(_YearlyComparisonSeries(
      year: null == year
          ? _self.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      months: null == months
          ? _self._months
          : months // ignore: cast_nullable_to_non_nullable
              as List<YearlyMonthPoint>,
    ));
  }
}

/// @nodoc
mixin _$ActiveEquipmentUsage {
  int get id;
  String get name;
  int get workouts;
  double get distance;
  @JsonKey(name: 'duration_seconds')
  double get durationSeconds;

  /// Create a copy of ActiveEquipmentUsage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActiveEquipmentUsageCopyWith<ActiveEquipmentUsage> get copyWith =>
      _$ActiveEquipmentUsageCopyWithImpl<ActiveEquipmentUsage>(
          this as ActiveEquipmentUsage, _$identity);

  /// Serializes this ActiveEquipmentUsage to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as ActiveEquipmentUsage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActiveEquipmentUsage &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.workouts, _this.workouts) ||
                other.workouts == _this.workouts) &&
            (identical(other.distance, _this.distance) ||
                other.distance == _this.distance) &&
            (identical(other.durationSeconds, _this.durationSeconds) ||
                other.durationSeconds == _this.durationSeconds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as ActiveEquipmentUsage;
    return Object.hash(runtimeType, _this.id, _this.name, _this.workouts,
        _this.distance, _this.durationSeconds);
  }

  @override
  String toString() {
    final _this = this as ActiveEquipmentUsage;
    return 'ActiveEquipmentUsage(id: ${_this.id}, name: ${_this.name}, workouts: ${_this.workouts}, distance: ${_this.distance}, durationSeconds: ${_this.durationSeconds})';
  }
}

/// @nodoc
abstract mixin class $ActiveEquipmentUsageCopyWith<$Res> {
  factory $ActiveEquipmentUsageCopyWith(ActiveEquipmentUsage value,
          $Res Function(ActiveEquipmentUsage) _then) =
      _$ActiveEquipmentUsageCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String name,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds});
}

/// @nodoc
class _$ActiveEquipmentUsageCopyWithImpl<$Res>
    implements $ActiveEquipmentUsageCopyWith<$Res> {
  _$ActiveEquipmentUsageCopyWithImpl(this._self, this._then);

  final ActiveEquipmentUsage _self;
  final $Res Function(ActiveEquipmentUsage) _then;

  /// Create a copy of ActiveEquipmentUsage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
  }) {
    return _then(ActiveEquipmentUsage(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [ActiveEquipmentUsage].
extension ActiveEquipmentUsagePatterns on ActiveEquipmentUsage {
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
    TResult Function(_ActiveEquipmentUsage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActiveEquipmentUsage() when $default != null:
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
    TResult Function(_ActiveEquipmentUsage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveEquipmentUsage():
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
    TResult? Function(_ActiveEquipmentUsage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveEquipmentUsage() when $default != null:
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
    TResult Function(int id, String name, int workouts, double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActiveEquipmentUsage() when $default != null:
        return $default(_that.id, _that.name, _that.workouts, _that.distance,
            _that.durationSeconds);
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
    TResult Function(int id, String name, int workouts, double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveEquipmentUsage():
        return $default(_that.id, _that.name, _that.workouts, _that.distance,
            _that.durationSeconds);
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
    TResult? Function(int id, String name, int workouts, double distance,
            @JsonKey(name: 'duration_seconds') double durationSeconds)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveEquipmentUsage() when $default != null:
        return $default(_that.id, _that.name, _that.workouts, _that.distance,
            _that.durationSeconds);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ActiveEquipmentUsage implements ActiveEquipmentUsage {
  const _ActiveEquipmentUsage(
      {required this.id,
      this.name = '',
      this.workouts = 0,
      this.distance = 0.0,
      @JsonKey(name: 'duration_seconds') this.durationSeconds = 0.0});
  factory _ActiveEquipmentUsage.fromJson(Map<String, dynamic> json) =>
      _$ActiveEquipmentUsageFromJson(json);

  @override
  final int id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final int workouts;
  @override
  @JsonKey()
  final double distance;
  @override
  @JsonKey(name: 'duration_seconds')
  final double durationSeconds;

  /// Create a copy of ActiveEquipmentUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActiveEquipmentUsageCopyWith<_ActiveEquipmentUsage> get copyWith =>
      __$ActiveEquipmentUsageCopyWithImpl<_ActiveEquipmentUsage>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ActiveEquipmentUsageToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActiveEquipmentUsage &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.workouts, workouts) ||
                other.workouts == workouts) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType, id, name, workouts, distance, durationSeconds);
  }

  @override
  String toString() {
    return 'ActiveEquipmentUsage(id: $id, name: $name, workouts: $workouts, distance: $distance, durationSeconds: $durationSeconds)';
  }
}

/// @nodoc
abstract mixin class _$ActiveEquipmentUsageCopyWith<$Res>
    implements $ActiveEquipmentUsageCopyWith<$Res> {
  factory _$ActiveEquipmentUsageCopyWith(_ActiveEquipmentUsage value,
          $Res Function(_ActiveEquipmentUsage) _then) =
      __$ActiveEquipmentUsageCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds});
}

/// @nodoc
class __$ActiveEquipmentUsageCopyWithImpl<$Res>
    implements _$ActiveEquipmentUsageCopyWith<$Res> {
  __$ActiveEquipmentUsageCopyWithImpl(this._self, this._then);

  final _ActiveEquipmentUsage _self;
  final $Res Function(_ActiveEquipmentUsage) _then;

  /// Create a copy of ActiveEquipmentUsage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
  }) {
    return _then(_ActiveEquipmentUsage(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      workouts: null == workouts
          ? _self.workouts
          : workouts // ignore: cast_nullable_to_non_nullable
              as int,
      distance: null == distance
          ? _self.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _self.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
mixin _$StatisticsInsights {
  PeriodSummary get current;
  PeriodSummary? get previous;
  @JsonKey(name: 'current_streak_days')
  int get currentStreakDays;
  @JsonKey(name: 'longest_streak_days')
  int get longestStreakDays;
  @JsonKey(name: 'daily_activity')
  List<DailyActivityPoint> get dailyActivity;
  @JsonKey(name: 'weekday_totals')
  List<WeekdaySummary> get weekdayTotals;
  @JsonKey(name: 'yearly_comparison')
  List<YearlyComparisonSeries> get yearlyComparison;
  @JsonKey(name: 'active_equipment')
  List<ActiveEquipmentUsage> get activeEquipment;

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StatisticsInsightsCopyWith<StatisticsInsights> get copyWith =>
      _$StatisticsInsightsCopyWithImpl<StatisticsInsights>(
          this as StatisticsInsights, _$identity);

  /// Serializes this StatisticsInsights to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as StatisticsInsights;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StatisticsInsights &&
            (identical(other.current, _this.current) ||
                other.current == _this.current) &&
            (identical(other.previous, _this.previous) ||
                other.previous == _this.previous) &&
            (identical(other.currentStreakDays, _this.currentStreakDays) ||
                other.currentStreakDays == _this.currentStreakDays) &&
            (identical(other.longestStreakDays, _this.longestStreakDays) ||
                other.longestStreakDays == _this.longestStreakDays) &&
            const DeepCollectionEquality()
                .equals(other.dailyActivity, _this.dailyActivity) &&
            const DeepCollectionEquality()
                .equals(other.weekdayTotals, _this.weekdayTotals) &&
            const DeepCollectionEquality()
                .equals(other.yearlyComparison, _this.yearlyComparison) &&
            const DeepCollectionEquality()
                .equals(other.activeEquipment, _this.activeEquipment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as StatisticsInsights;
    return Object.hash(
        runtimeType,
        _this.current,
        _this.previous,
        _this.currentStreakDays,
        _this.longestStreakDays,
        const DeepCollectionEquality().hash(_this.dailyActivity),
        const DeepCollectionEquality().hash(_this.weekdayTotals),
        const DeepCollectionEquality().hash(_this.yearlyComparison),
        const DeepCollectionEquality().hash(_this.activeEquipment));
  }

  @override
  String toString() {
    final _this = this as StatisticsInsights;
    return 'StatisticsInsights(current: ${_this.current}, previous: ${_this.previous}, currentStreakDays: ${_this.currentStreakDays}, longestStreakDays: ${_this.longestStreakDays}, dailyActivity: ${_this.dailyActivity}, weekdayTotals: ${_this.weekdayTotals}, yearlyComparison: ${_this.yearlyComparison}, activeEquipment: ${_this.activeEquipment})';
  }
}

/// @nodoc
abstract mixin class $StatisticsInsightsCopyWith<$Res> {
  factory $StatisticsInsightsCopyWith(
          StatisticsInsights value, $Res Function(StatisticsInsights) _then) =
      _$StatisticsInsightsCopyWithImpl;
  @useResult
  $Res call(
      {PeriodSummary current,
      PeriodSummary? previous,
      @JsonKey(name: 'current_streak_days') int currentStreakDays,
      @JsonKey(name: 'longest_streak_days') int longestStreakDays,
      @JsonKey(name: 'daily_activity') List<DailyActivityPoint> dailyActivity,
      @JsonKey(name: 'weekday_totals') List<WeekdaySummary> weekdayTotals,
      @JsonKey(name: 'yearly_comparison')
      List<YearlyComparisonSeries> yearlyComparison,
      @JsonKey(name: 'active_equipment')
      List<ActiveEquipmentUsage> activeEquipment});

  $PeriodSummaryCopyWith<$Res> get current;
  $PeriodSummaryCopyWith<$Res>? get previous;
}

/// @nodoc
class _$StatisticsInsightsCopyWithImpl<$Res>
    implements $StatisticsInsightsCopyWith<$Res> {
  _$StatisticsInsightsCopyWithImpl(this._self, this._then);

  final StatisticsInsights _self;
  final $Res Function(StatisticsInsights) _then;

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? current = null,
    Object? previous = freezed,
    Object? currentStreakDays = null,
    Object? longestStreakDays = null,
    Object? dailyActivity = null,
    Object? weekdayTotals = null,
    Object? yearlyComparison = null,
    Object? activeEquipment = null,
  }) {
    return _then(StatisticsInsights(
      current: null == current
          ? _self.current
          : current // ignore: cast_nullable_to_non_nullable
              as PeriodSummary,
      previous: freezed == previous
          ? _self.previous
          : previous // ignore: cast_nullable_to_non_nullable
              as PeriodSummary?,
      currentStreakDays: null == currentStreakDays
          ? _self.currentStreakDays
          : currentStreakDays // ignore: cast_nullable_to_non_nullable
              as int,
      longestStreakDays: null == longestStreakDays
          ? _self.longestStreakDays
          : longestStreakDays // ignore: cast_nullable_to_non_nullable
              as int,
      dailyActivity: null == dailyActivity
          ? _self.dailyActivity
          : dailyActivity // ignore: cast_nullable_to_non_nullable
              as List<DailyActivityPoint>,
      weekdayTotals: null == weekdayTotals
          ? _self.weekdayTotals
          : weekdayTotals // ignore: cast_nullable_to_non_nullable
              as List<WeekdaySummary>,
      yearlyComparison: null == yearlyComparison
          ? _self.yearlyComparison
          : yearlyComparison // ignore: cast_nullable_to_non_nullable
              as List<YearlyComparisonSeries>,
      activeEquipment: null == activeEquipment
          ? _self.activeEquipment
          : activeEquipment // ignore: cast_nullable_to_non_nullable
              as List<ActiveEquipmentUsage>,
    ));
  }

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PeriodSummaryCopyWith<$Res> get current {
    return $PeriodSummaryCopyWith<$Res>(_self.current, (value) {
      return _then(_self.copyWith(current: value));
    });
  }

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PeriodSummaryCopyWith<$Res>? get previous {
    if (_self.previous == null) {
      return null;
    }

    return $PeriodSummaryCopyWith<$Res>(_self.previous!, (value) {
      return _then(_self.copyWith(previous: value));
    });
  }
}

/// Adds pattern-matching-related methods to [StatisticsInsights].
extension StatisticsInsightsPatterns on StatisticsInsights {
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
    TResult Function(_StatisticsInsights value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatisticsInsights() when $default != null:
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
    TResult Function(_StatisticsInsights value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatisticsInsights():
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
    TResult? Function(_StatisticsInsights value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatisticsInsights() when $default != null:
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
            PeriodSummary current,
            PeriodSummary? previous,
            @JsonKey(name: 'current_streak_days') int currentStreakDays,
            @JsonKey(name: 'longest_streak_days') int longestStreakDays,
            @JsonKey(name: 'daily_activity')
            List<DailyActivityPoint> dailyActivity,
            @JsonKey(name: 'weekday_totals') List<WeekdaySummary> weekdayTotals,
            @JsonKey(name: 'yearly_comparison')
            List<YearlyComparisonSeries> yearlyComparison,
            @JsonKey(name: 'active_equipment')
            List<ActiveEquipmentUsage> activeEquipment)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StatisticsInsights() when $default != null:
        return $default(
            _that.current,
            _that.previous,
            _that.currentStreakDays,
            _that.longestStreakDays,
            _that.dailyActivity,
            _that.weekdayTotals,
            _that.yearlyComparison,
            _that.activeEquipment);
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
            PeriodSummary current,
            PeriodSummary? previous,
            @JsonKey(name: 'current_streak_days') int currentStreakDays,
            @JsonKey(name: 'longest_streak_days') int longestStreakDays,
            @JsonKey(name: 'daily_activity')
            List<DailyActivityPoint> dailyActivity,
            @JsonKey(name: 'weekday_totals') List<WeekdaySummary> weekdayTotals,
            @JsonKey(name: 'yearly_comparison')
            List<YearlyComparisonSeries> yearlyComparison,
            @JsonKey(name: 'active_equipment')
            List<ActiveEquipmentUsage> activeEquipment)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatisticsInsights():
        return $default(
            _that.current,
            _that.previous,
            _that.currentStreakDays,
            _that.longestStreakDays,
            _that.dailyActivity,
            _that.weekdayTotals,
            _that.yearlyComparison,
            _that.activeEquipment);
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
            PeriodSummary current,
            PeriodSummary? previous,
            @JsonKey(name: 'current_streak_days') int currentStreakDays,
            @JsonKey(name: 'longest_streak_days') int longestStreakDays,
            @JsonKey(name: 'daily_activity')
            List<DailyActivityPoint> dailyActivity,
            @JsonKey(name: 'weekday_totals') List<WeekdaySummary> weekdayTotals,
            @JsonKey(name: 'yearly_comparison')
            List<YearlyComparisonSeries> yearlyComparison,
            @JsonKey(name: 'active_equipment')
            List<ActiveEquipmentUsage> activeEquipment)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StatisticsInsights() when $default != null:
        return $default(
            _that.current,
            _that.previous,
            _that.currentStreakDays,
            _that.longestStreakDays,
            _that.dailyActivity,
            _that.weekdayTotals,
            _that.yearlyComparison,
            _that.activeEquipment);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _StatisticsInsights implements StatisticsInsights {
  const _StatisticsInsights(
      {required this.current,
      this.previous,
      @JsonKey(name: 'current_streak_days') this.currentStreakDays = 0,
      @JsonKey(name: 'longest_streak_days') this.longestStreakDays = 0,
      @JsonKey(name: 'daily_activity')
      List<DailyActivityPoint> dailyActivity = const [],
      @JsonKey(name: 'weekday_totals')
      List<WeekdaySummary> weekdayTotals = const [],
      @JsonKey(name: 'yearly_comparison')
      List<YearlyComparisonSeries> yearlyComparison = const [],
      @JsonKey(name: 'active_equipment')
      List<ActiveEquipmentUsage> activeEquipment = const []})
      : _dailyActivity = dailyActivity,
        _weekdayTotals = weekdayTotals,
        _yearlyComparison = yearlyComparison,
        _activeEquipment = activeEquipment;
  factory _StatisticsInsights.fromJson(Map<String, dynamic> json) =>
      _$StatisticsInsightsFromJson(json);

  @override
  final PeriodSummary current;
  @override
  final PeriodSummary? previous;
  @override
  @JsonKey(name: 'current_streak_days')
  final int currentStreakDays;
  @override
  @JsonKey(name: 'longest_streak_days')
  final int longestStreakDays;
  final List<DailyActivityPoint> _dailyActivity;
  @override
  @JsonKey(name: 'daily_activity')
  List<DailyActivityPoint> get dailyActivity {
    if (_dailyActivity is EqualUnmodifiableListView) return _dailyActivity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dailyActivity);
  }

  final List<WeekdaySummary> _weekdayTotals;
  @override
  @JsonKey(name: 'weekday_totals')
  List<WeekdaySummary> get weekdayTotals {
    if (_weekdayTotals is EqualUnmodifiableListView) return _weekdayTotals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weekdayTotals);
  }

  final List<YearlyComparisonSeries> _yearlyComparison;
  @override
  @JsonKey(name: 'yearly_comparison')
  List<YearlyComparisonSeries> get yearlyComparison {
    if (_yearlyComparison is EqualUnmodifiableListView)
      return _yearlyComparison;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_yearlyComparison);
  }

  final List<ActiveEquipmentUsage> _activeEquipment;
  @override
  @JsonKey(name: 'active_equipment')
  List<ActiveEquipmentUsage> get activeEquipment {
    if (_activeEquipment is EqualUnmodifiableListView) return _activeEquipment;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeEquipment);
  }

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StatisticsInsightsCopyWith<_StatisticsInsights> get copyWith =>
      __$StatisticsInsightsCopyWithImpl<_StatisticsInsights>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StatisticsInsightsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StatisticsInsights &&
            (identical(other.current, current) || other.current == current) &&
            (identical(other.previous, previous) ||
                other.previous == previous) &&
            (identical(other.currentStreakDays, currentStreakDays) ||
                other.currentStreakDays == currentStreakDays) &&
            (identical(other.longestStreakDays, longestStreakDays) ||
                other.longestStreakDays == longestStreakDays) &&
            const DeepCollectionEquality()
                .equals(other.dailyActivity, _dailyActivity) &&
            const DeepCollectionEquality()
                .equals(other.weekdayTotals, _weekdayTotals) &&
            const DeepCollectionEquality()
                .equals(other.yearlyComparison, _yearlyComparison) &&
            const DeepCollectionEquality()
                .equals(other.activeEquipment, _activeEquipment));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        current,
        previous,
        currentStreakDays,
        longestStreakDays,
        const DeepCollectionEquality().hash(_dailyActivity),
        const DeepCollectionEquality().hash(_weekdayTotals),
        const DeepCollectionEquality().hash(_yearlyComparison),
        const DeepCollectionEquality().hash(_activeEquipment));
  }

  @override
  String toString() {
    return 'StatisticsInsights(current: $current, previous: $previous, currentStreakDays: $currentStreakDays, longestStreakDays: $longestStreakDays, dailyActivity: $dailyActivity, weekdayTotals: $weekdayTotals, yearlyComparison: $yearlyComparison, activeEquipment: $activeEquipment)';
  }
}

/// @nodoc
abstract mixin class _$StatisticsInsightsCopyWith<$Res>
    implements $StatisticsInsightsCopyWith<$Res> {
  factory _$StatisticsInsightsCopyWith(
          _StatisticsInsights value, $Res Function(_StatisticsInsights) _then) =
      __$StatisticsInsightsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {PeriodSummary current,
      PeriodSummary? previous,
      @JsonKey(name: 'current_streak_days') int currentStreakDays,
      @JsonKey(name: 'longest_streak_days') int longestStreakDays,
      @JsonKey(name: 'daily_activity') List<DailyActivityPoint> dailyActivity,
      @JsonKey(name: 'weekday_totals') List<WeekdaySummary> weekdayTotals,
      @JsonKey(name: 'yearly_comparison')
      List<YearlyComparisonSeries> yearlyComparison,
      @JsonKey(name: 'active_equipment')
      List<ActiveEquipmentUsage> activeEquipment});

  @override
  $PeriodSummaryCopyWith<$Res> get current;
  @override
  $PeriodSummaryCopyWith<$Res>? get previous;
}

/// @nodoc
class __$StatisticsInsightsCopyWithImpl<$Res>
    implements _$StatisticsInsightsCopyWith<$Res> {
  __$StatisticsInsightsCopyWithImpl(this._self, this._then);

  final _StatisticsInsights _self;
  final $Res Function(_StatisticsInsights) _then;

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? current = null,
    Object? previous = freezed,
    Object? currentStreakDays = null,
    Object? longestStreakDays = null,
    Object? dailyActivity = null,
    Object? weekdayTotals = null,
    Object? yearlyComparison = null,
    Object? activeEquipment = null,
  }) {
    return _then(_StatisticsInsights(
      current: null == current
          ? _self.current
          : current // ignore: cast_nullable_to_non_nullable
              as PeriodSummary,
      previous: freezed == previous
          ? _self.previous
          : previous // ignore: cast_nullable_to_non_nullable
              as PeriodSummary?,
      currentStreakDays: null == currentStreakDays
          ? _self.currentStreakDays
          : currentStreakDays // ignore: cast_nullable_to_non_nullable
              as int,
      longestStreakDays: null == longestStreakDays
          ? _self.longestStreakDays
          : longestStreakDays // ignore: cast_nullable_to_non_nullable
              as int,
      dailyActivity: null == dailyActivity
          ? _self._dailyActivity
          : dailyActivity // ignore: cast_nullable_to_non_nullable
              as List<DailyActivityPoint>,
      weekdayTotals: null == weekdayTotals
          ? _self._weekdayTotals
          : weekdayTotals // ignore: cast_nullable_to_non_nullable
              as List<WeekdaySummary>,
      yearlyComparison: null == yearlyComparison
          ? _self._yearlyComparison
          : yearlyComparison // ignore: cast_nullable_to_non_nullable
              as List<YearlyComparisonSeries>,
      activeEquipment: null == activeEquipment
          ? _self._activeEquipment
          : activeEquipment // ignore: cast_nullable_to_non_nullable
              as List<ActiveEquipmentUsage>,
    ));
  }

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PeriodSummaryCopyWith<$Res> get current {
    return $PeriodSummaryCopyWith<$Res>(_self.current, (value) {
      return _then(_self.copyWith(current: value));
    });
  }

  /// Create a copy of StatisticsInsights
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PeriodSummaryCopyWith<$Res>? get previous {
    if (_self.previous == null) {
      return null;
    }

    return $PeriodSummaryCopyWith<$Res>(_self.previous!, (value) {
      return _then(_self.copyWith(previous: value));
    });
  }
}

// dart format on

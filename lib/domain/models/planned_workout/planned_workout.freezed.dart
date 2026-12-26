// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'planned_workout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlannedWorkout {
  String? get name;
  String? get description;
  String? get sport;
  @JsonKey(name: 'sub_sport')
  String? get subSport;
  int? get ftp;
  @JsonKey(name: 'max_heart_rate')
  int? get maxHeartRate;
  @JsonKey(name: 'threshold_heart_rate')
  int? get thresholdHeartRate;
  PlannedWorkoutCompliance? get compliance;
  List<PlannedWorkoutStepExecution> get steps;

  /// Create a copy of PlannedWorkout
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlannedWorkoutCopyWith<PlannedWorkout> get copyWith =>
      _$PlannedWorkoutCopyWithImpl<PlannedWorkout>(
          this as PlannedWorkout, _$identity);

  /// Serializes this PlannedWorkout to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as PlannedWorkout;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlannedWorkout &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.sport, _this.sport) ||
                other.sport == _this.sport) &&
            (identical(other.subSport, _this.subSport) ||
                other.subSport == _this.subSport) &&
            (identical(other.ftp, _this.ftp) || other.ftp == _this.ftp) &&
            (identical(other.maxHeartRate, _this.maxHeartRate) ||
                other.maxHeartRate == _this.maxHeartRate) &&
            (identical(other.thresholdHeartRate, _this.thresholdHeartRate) ||
                other.thresholdHeartRate == _this.thresholdHeartRate) &&
            (identical(other.compliance, _this.compliance) ||
                other.compliance == _this.compliance) &&
            const DeepCollectionEquality().equals(other.steps, _this.steps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PlannedWorkout;
    return Object.hash(
        runtimeType,
        _this.name,
        _this.description,
        _this.sport,
        _this.subSport,
        _this.ftp,
        _this.maxHeartRate,
        _this.thresholdHeartRate,
        _this.compliance,
        const DeepCollectionEquality().hash(_this.steps));
  }

  @override
  String toString() {
    final _this = this as PlannedWorkout;
    return 'PlannedWorkout(name: ${_this.name}, description: ${_this.description}, sport: ${_this.sport}, subSport: ${_this.subSport}, ftp: ${_this.ftp}, maxHeartRate: ${_this.maxHeartRate}, thresholdHeartRate: ${_this.thresholdHeartRate}, compliance: ${_this.compliance}, steps: ${_this.steps})';
  }
}

/// @nodoc
abstract mixin class $PlannedWorkoutCopyWith<$Res> {
  factory $PlannedWorkoutCopyWith(
          PlannedWorkout value, $Res Function(PlannedWorkout) _then) =
      _$PlannedWorkoutCopyWithImpl;
  @useResult
  $Res call(
      {String? name,
      String? description,
      String? sport,
      @JsonKey(name: 'sub_sport') String? subSport,
      int? ftp,
      @JsonKey(name: 'max_heart_rate') int? maxHeartRate,
      @JsonKey(name: 'threshold_heart_rate') int? thresholdHeartRate,
      PlannedWorkoutCompliance? compliance,
      List<PlannedWorkoutStepExecution> steps});

  $PlannedWorkoutComplianceCopyWith<$Res>? get compliance;
}

/// @nodoc
class _$PlannedWorkoutCopyWithImpl<$Res>
    implements $PlannedWorkoutCopyWith<$Res> {
  _$PlannedWorkoutCopyWithImpl(this._self, this._then);

  final PlannedWorkout _self;
  final $Res Function(PlannedWorkout) _then;

  /// Create a copy of PlannedWorkout
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? sport = freezed,
    Object? subSport = freezed,
    Object? ftp = freezed,
    Object? maxHeartRate = freezed,
    Object? thresholdHeartRate = freezed,
    Object? compliance = freezed,
    Object? steps = null,
  }) {
    return _then(PlannedWorkout(
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      sport: freezed == sport
          ? _self.sport
          : sport // ignore: cast_nullable_to_non_nullable
              as String?,
      subSport: freezed == subSport
          ? _self.subSport
          : subSport // ignore: cast_nullable_to_non_nullable
              as String?,
      ftp: freezed == ftp
          ? _self.ftp
          : ftp // ignore: cast_nullable_to_non_nullable
              as int?,
      maxHeartRate: freezed == maxHeartRate
          ? _self.maxHeartRate
          : maxHeartRate // ignore: cast_nullable_to_non_nullable
              as int?,
      thresholdHeartRate: freezed == thresholdHeartRate
          ? _self.thresholdHeartRate
          : thresholdHeartRate // ignore: cast_nullable_to_non_nullable
              as int?,
      compliance: freezed == compliance
          ? _self.compliance
          : compliance // ignore: cast_nullable_to_non_nullable
              as PlannedWorkoutCompliance?,
      steps: null == steps
          ? _self.steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<PlannedWorkoutStepExecution>,
    ));
  }

  /// Create a copy of PlannedWorkout
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlannedWorkoutComplianceCopyWith<$Res>? get compliance {
    if (_self.compliance == null) {
      return null;
    }

    return $PlannedWorkoutComplianceCopyWith<$Res>(_self.compliance!, (value) {
      return _then(_self.copyWith(compliance: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PlannedWorkout].
extension PlannedWorkoutPatterns on PlannedWorkout {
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
    TResult Function(_PlannedWorkout value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkout() when $default != null:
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
    TResult Function(_PlannedWorkout value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkout():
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
    TResult? Function(_PlannedWorkout value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkout() when $default != null:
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
            String? name,
            String? description,
            String? sport,
            @JsonKey(name: 'sub_sport') String? subSport,
            int? ftp,
            @JsonKey(name: 'max_heart_rate') int? maxHeartRate,
            @JsonKey(name: 'threshold_heart_rate') int? thresholdHeartRate,
            PlannedWorkoutCompliance? compliance,
            List<PlannedWorkoutStepExecution> steps)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkout() when $default != null:
        return $default(
            _that.name,
            _that.description,
            _that.sport,
            _that.subSport,
            _that.ftp,
            _that.maxHeartRate,
            _that.thresholdHeartRate,
            _that.compliance,
            _that.steps);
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
            String? name,
            String? description,
            String? sport,
            @JsonKey(name: 'sub_sport') String? subSport,
            int? ftp,
            @JsonKey(name: 'max_heart_rate') int? maxHeartRate,
            @JsonKey(name: 'threshold_heart_rate') int? thresholdHeartRate,
            PlannedWorkoutCompliance? compliance,
            List<PlannedWorkoutStepExecution> steps)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkout():
        return $default(
            _that.name,
            _that.description,
            _that.sport,
            _that.subSport,
            _that.ftp,
            _that.maxHeartRate,
            _that.thresholdHeartRate,
            _that.compliance,
            _that.steps);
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
            String? name,
            String? description,
            String? sport,
            @JsonKey(name: 'sub_sport') String? subSport,
            int? ftp,
            @JsonKey(name: 'max_heart_rate') int? maxHeartRate,
            @JsonKey(name: 'threshold_heart_rate') int? thresholdHeartRate,
            PlannedWorkoutCompliance? compliance,
            List<PlannedWorkoutStepExecution> steps)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkout() when $default != null:
        return $default(
            _that.name,
            _that.description,
            _that.sport,
            _that.subSport,
            _that.ftp,
            _that.maxHeartRate,
            _that.thresholdHeartRate,
            _that.compliance,
            _that.steps);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PlannedWorkout implements PlannedWorkout {
  const _PlannedWorkout(
      {this.name,
      this.description,
      this.sport,
      @JsonKey(name: 'sub_sport') this.subSport,
      this.ftp,
      @JsonKey(name: 'max_heart_rate') this.maxHeartRate,
      @JsonKey(name: 'threshold_heart_rate') this.thresholdHeartRate,
      this.compliance,
      List<PlannedWorkoutStepExecution> steps = const []})
      : _steps = steps;
  factory _PlannedWorkout.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutFromJson(json);

  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? sport;
  @override
  @JsonKey(name: 'sub_sport')
  final String? subSport;
  @override
  final int? ftp;
  @override
  @JsonKey(name: 'max_heart_rate')
  final int? maxHeartRate;
  @override
  @JsonKey(name: 'threshold_heart_rate')
  final int? thresholdHeartRate;
  @override
  final PlannedWorkoutCompliance? compliance;
  final List<PlannedWorkoutStepExecution> _steps;
  @override
  @JsonKey()
  List<PlannedWorkoutStepExecution> get steps {
    if (_steps is EqualUnmodifiableListView) return _steps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_steps);
  }

  /// Create a copy of PlannedWorkout
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlannedWorkoutCopyWith<_PlannedWorkout> get copyWith =>
      __$PlannedWorkoutCopyWithImpl<_PlannedWorkout>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PlannedWorkoutToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PlannedWorkout &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sport, sport) || other.sport == sport) &&
            (identical(other.subSport, subSport) ||
                other.subSport == subSport) &&
            (identical(other.ftp, ftp) || other.ftp == ftp) &&
            (identical(other.maxHeartRate, maxHeartRate) ||
                other.maxHeartRate == maxHeartRate) &&
            (identical(other.thresholdHeartRate, thresholdHeartRate) ||
                other.thresholdHeartRate == thresholdHeartRate) &&
            (identical(other.compliance, compliance) ||
                other.compliance == compliance) &&
            const DeepCollectionEquality().equals(other.steps, _steps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        name,
        description,
        sport,
        subSport,
        ftp,
        maxHeartRate,
        thresholdHeartRate,
        compliance,
        const DeepCollectionEquality().hash(_steps));
  }

  @override
  String toString() {
    return 'PlannedWorkout(name: $name, description: $description, sport: $sport, subSport: $subSport, ftp: $ftp, maxHeartRate: $maxHeartRate, thresholdHeartRate: $thresholdHeartRate, compliance: $compliance, steps: $steps)';
  }
}

/// @nodoc
abstract mixin class _$PlannedWorkoutCopyWith<$Res>
    implements $PlannedWorkoutCopyWith<$Res> {
  factory _$PlannedWorkoutCopyWith(
          _PlannedWorkout value, $Res Function(_PlannedWorkout) _then) =
      __$PlannedWorkoutCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? name,
      String? description,
      String? sport,
      @JsonKey(name: 'sub_sport') String? subSport,
      int? ftp,
      @JsonKey(name: 'max_heart_rate') int? maxHeartRate,
      @JsonKey(name: 'threshold_heart_rate') int? thresholdHeartRate,
      PlannedWorkoutCompliance? compliance,
      List<PlannedWorkoutStepExecution> steps});

  @override
  $PlannedWorkoutComplianceCopyWith<$Res>? get compliance;
}

/// @nodoc
class __$PlannedWorkoutCopyWithImpl<$Res>
    implements _$PlannedWorkoutCopyWith<$Res> {
  __$PlannedWorkoutCopyWithImpl(this._self, this._then);

  final _PlannedWorkout _self;
  final $Res Function(_PlannedWorkout) _then;

  /// Create a copy of PlannedWorkout
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? name = freezed,
    Object? description = freezed,
    Object? sport = freezed,
    Object? subSport = freezed,
    Object? ftp = freezed,
    Object? maxHeartRate = freezed,
    Object? thresholdHeartRate = freezed,
    Object? compliance = freezed,
    Object? steps = null,
  }) {
    return _then(_PlannedWorkout(
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      sport: freezed == sport
          ? _self.sport
          : sport // ignore: cast_nullable_to_non_nullable
              as String?,
      subSport: freezed == subSport
          ? _self.subSport
          : subSport // ignore: cast_nullable_to_non_nullable
              as String?,
      ftp: freezed == ftp
          ? _self.ftp
          : ftp // ignore: cast_nullable_to_non_nullable
              as int?,
      maxHeartRate: freezed == maxHeartRate
          ? _self.maxHeartRate
          : maxHeartRate // ignore: cast_nullable_to_non_nullable
              as int?,
      thresholdHeartRate: freezed == thresholdHeartRate
          ? _self.thresholdHeartRate
          : thresholdHeartRate // ignore: cast_nullable_to_non_nullable
              as int?,
      compliance: freezed == compliance
          ? _self.compliance
          : compliance // ignore: cast_nullable_to_non_nullable
              as PlannedWorkoutCompliance?,
      steps: null == steps
          ? _self._steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<PlannedWorkoutStepExecution>,
    ));
  }

  /// Create a copy of PlannedWorkout
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlannedWorkoutComplianceCopyWith<$Res>? get compliance {
    if (_self.compliance == null) {
      return null;
    }

    return $PlannedWorkoutComplianceCopyWith<$Res>(_self.compliance!, (value) {
      return _then(_self.copyWith(compliance: value));
    });
  }
}

/// @nodoc
mixin _$PlannedWorkoutCompliance {
  @JsonKey(name: 'in_target_percent')
  double get inTargetPercent;
  @JsonKey(name: 'below_target_percent')
  double get belowTargetPercent;
  @JsonKey(name: 'above_target_percent')
  double get aboveTargetPercent;
  @JsonKey(name: 'total_targeted_duration')
  double get totalTargetedDuration;
  @JsonKey(name: 'targeted_steps_count')
  int get targetedStepsCount;
  @JsonKey(name: 'completed_steps_count')
  int get completedStepsCount;

  /// Create a copy of PlannedWorkoutCompliance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlannedWorkoutComplianceCopyWith<PlannedWorkoutCompliance> get copyWith =>
      _$PlannedWorkoutComplianceCopyWithImpl<PlannedWorkoutCompliance>(
          this as PlannedWorkoutCompliance, _$identity);

  /// Serializes this PlannedWorkoutCompliance to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as PlannedWorkoutCompliance;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlannedWorkoutCompliance &&
            (identical(other.inTargetPercent, _this.inTargetPercent) ||
                other.inTargetPercent == _this.inTargetPercent) &&
            (identical(other.belowTargetPercent, _this.belowTargetPercent) ||
                other.belowTargetPercent == _this.belowTargetPercent) &&
            (identical(other.aboveTargetPercent, _this.aboveTargetPercent) ||
                other.aboveTargetPercent == _this.aboveTargetPercent) &&
            (identical(
                    other.totalTargetedDuration, _this.totalTargetedDuration) ||
                other.totalTargetedDuration == _this.totalTargetedDuration) &&
            (identical(other.targetedStepsCount, _this.targetedStepsCount) ||
                other.targetedStepsCount == _this.targetedStepsCount) &&
            (identical(other.completedStepsCount, _this.completedStepsCount) ||
                other.completedStepsCount == _this.completedStepsCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PlannedWorkoutCompliance;
    return Object.hash(
        runtimeType,
        _this.inTargetPercent,
        _this.belowTargetPercent,
        _this.aboveTargetPercent,
        _this.totalTargetedDuration,
        _this.targetedStepsCount,
        _this.completedStepsCount);
  }

  @override
  String toString() {
    final _this = this as PlannedWorkoutCompliance;
    return 'PlannedWorkoutCompliance(inTargetPercent: ${_this.inTargetPercent}, belowTargetPercent: ${_this.belowTargetPercent}, aboveTargetPercent: ${_this.aboveTargetPercent}, totalTargetedDuration: ${_this.totalTargetedDuration}, targetedStepsCount: ${_this.targetedStepsCount}, completedStepsCount: ${_this.completedStepsCount})';
  }
}

/// @nodoc
abstract mixin class $PlannedWorkoutComplianceCopyWith<$Res> {
  factory $PlannedWorkoutComplianceCopyWith(PlannedWorkoutCompliance value,
          $Res Function(PlannedWorkoutCompliance) _then) =
      _$PlannedWorkoutComplianceCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'in_target_percent') double inTargetPercent,
      @JsonKey(name: 'below_target_percent') double belowTargetPercent,
      @JsonKey(name: 'above_target_percent') double aboveTargetPercent,
      @JsonKey(name: 'total_targeted_duration') double totalTargetedDuration,
      @JsonKey(name: 'targeted_steps_count') int targetedStepsCount,
      @JsonKey(name: 'completed_steps_count') int completedStepsCount});
}

/// @nodoc
class _$PlannedWorkoutComplianceCopyWithImpl<$Res>
    implements $PlannedWorkoutComplianceCopyWith<$Res> {
  _$PlannedWorkoutComplianceCopyWithImpl(this._self, this._then);

  final PlannedWorkoutCompliance _self;
  final $Res Function(PlannedWorkoutCompliance) _then;

  /// Create a copy of PlannedWorkoutCompliance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? inTargetPercent = null,
    Object? belowTargetPercent = null,
    Object? aboveTargetPercent = null,
    Object? totalTargetedDuration = null,
    Object? targetedStepsCount = null,
    Object? completedStepsCount = null,
  }) {
    return _then(PlannedWorkoutCompliance(
      inTargetPercent: null == inTargetPercent
          ? _self.inTargetPercent
          : inTargetPercent // ignore: cast_nullable_to_non_nullable
              as double,
      belowTargetPercent: null == belowTargetPercent
          ? _self.belowTargetPercent
          : belowTargetPercent // ignore: cast_nullable_to_non_nullable
              as double,
      aboveTargetPercent: null == aboveTargetPercent
          ? _self.aboveTargetPercent
          : aboveTargetPercent // ignore: cast_nullable_to_non_nullable
              as double,
      totalTargetedDuration: null == totalTargetedDuration
          ? _self.totalTargetedDuration
          : totalTargetedDuration // ignore: cast_nullable_to_non_nullable
              as double,
      targetedStepsCount: null == targetedStepsCount
          ? _self.targetedStepsCount
          : targetedStepsCount // ignore: cast_nullable_to_non_nullable
              as int,
      completedStepsCount: null == completedStepsCount
          ? _self.completedStepsCount
          : completedStepsCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [PlannedWorkoutCompliance].
extension PlannedWorkoutCompliancePatterns on PlannedWorkoutCompliance {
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
    TResult Function(_PlannedWorkoutCompliance value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutCompliance() when $default != null:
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
    TResult Function(_PlannedWorkoutCompliance value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutCompliance():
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
    TResult? Function(_PlannedWorkoutCompliance value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutCompliance() when $default != null:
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
            @JsonKey(name: 'in_target_percent') double inTargetPercent,
            @JsonKey(name: 'below_target_percent') double belowTargetPercent,
            @JsonKey(name: 'above_target_percent') double aboveTargetPercent,
            @JsonKey(name: 'total_targeted_duration')
            double totalTargetedDuration,
            @JsonKey(name: 'targeted_steps_count') int targetedStepsCount,
            @JsonKey(name: 'completed_steps_count') int completedStepsCount)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutCompliance() when $default != null:
        return $default(
            _that.inTargetPercent,
            _that.belowTargetPercent,
            _that.aboveTargetPercent,
            _that.totalTargetedDuration,
            _that.targetedStepsCount,
            _that.completedStepsCount);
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
            @JsonKey(name: 'in_target_percent') double inTargetPercent,
            @JsonKey(name: 'below_target_percent') double belowTargetPercent,
            @JsonKey(name: 'above_target_percent') double aboveTargetPercent,
            @JsonKey(name: 'total_targeted_duration')
            double totalTargetedDuration,
            @JsonKey(name: 'targeted_steps_count') int targetedStepsCount,
            @JsonKey(name: 'completed_steps_count') int completedStepsCount)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutCompliance():
        return $default(
            _that.inTargetPercent,
            _that.belowTargetPercent,
            _that.aboveTargetPercent,
            _that.totalTargetedDuration,
            _that.targetedStepsCount,
            _that.completedStepsCount);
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
            @JsonKey(name: 'in_target_percent') double inTargetPercent,
            @JsonKey(name: 'below_target_percent') double belowTargetPercent,
            @JsonKey(name: 'above_target_percent') double aboveTargetPercent,
            @JsonKey(name: 'total_targeted_duration')
            double totalTargetedDuration,
            @JsonKey(name: 'targeted_steps_count') int targetedStepsCount,
            @JsonKey(name: 'completed_steps_count') int completedStepsCount)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutCompliance() when $default != null:
        return $default(
            _that.inTargetPercent,
            _that.belowTargetPercent,
            _that.aboveTargetPercent,
            _that.totalTargetedDuration,
            _that.targetedStepsCount,
            _that.completedStepsCount);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PlannedWorkoutCompliance implements PlannedWorkoutCompliance {
  const _PlannedWorkoutCompliance(
      {@JsonKey(name: 'in_target_percent') this.inTargetPercent = 0.0,
      @JsonKey(name: 'below_target_percent') this.belowTargetPercent = 0.0,
      @JsonKey(name: 'above_target_percent') this.aboveTargetPercent = 0.0,
      @JsonKey(name: 'total_targeted_duration')
      this.totalTargetedDuration = 0.0,
      @JsonKey(name: 'targeted_steps_count') this.targetedStepsCount = 0,
      @JsonKey(name: 'completed_steps_count') this.completedStepsCount = 0});
  factory _PlannedWorkoutCompliance.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutComplianceFromJson(json);

  @override
  @JsonKey(name: 'in_target_percent')
  final double inTargetPercent;
  @override
  @JsonKey(name: 'below_target_percent')
  final double belowTargetPercent;
  @override
  @JsonKey(name: 'above_target_percent')
  final double aboveTargetPercent;
  @override
  @JsonKey(name: 'total_targeted_duration')
  final double totalTargetedDuration;
  @override
  @JsonKey(name: 'targeted_steps_count')
  final int targetedStepsCount;
  @override
  @JsonKey(name: 'completed_steps_count')
  final int completedStepsCount;

  /// Create a copy of PlannedWorkoutCompliance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlannedWorkoutComplianceCopyWith<_PlannedWorkoutCompliance> get copyWith =>
      __$PlannedWorkoutComplianceCopyWithImpl<_PlannedWorkoutCompliance>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PlannedWorkoutComplianceToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PlannedWorkoutCompliance &&
            (identical(other.inTargetPercent, inTargetPercent) ||
                other.inTargetPercent == inTargetPercent) &&
            (identical(other.belowTargetPercent, belowTargetPercent) ||
                other.belowTargetPercent == belowTargetPercent) &&
            (identical(other.aboveTargetPercent, aboveTargetPercent) ||
                other.aboveTargetPercent == aboveTargetPercent) &&
            (identical(other.totalTargetedDuration, totalTargetedDuration) ||
                other.totalTargetedDuration == totalTargetedDuration) &&
            (identical(other.targetedStepsCount, targetedStepsCount) ||
                other.targetedStepsCount == targetedStepsCount) &&
            (identical(other.completedStepsCount, completedStepsCount) ||
                other.completedStepsCount == completedStepsCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        inTargetPercent,
        belowTargetPercent,
        aboveTargetPercent,
        totalTargetedDuration,
        targetedStepsCount,
        completedStepsCount);
  }

  @override
  String toString() {
    return 'PlannedWorkoutCompliance(inTargetPercent: $inTargetPercent, belowTargetPercent: $belowTargetPercent, aboveTargetPercent: $aboveTargetPercent, totalTargetedDuration: $totalTargetedDuration, targetedStepsCount: $targetedStepsCount, completedStepsCount: $completedStepsCount)';
  }
}

/// @nodoc
abstract mixin class _$PlannedWorkoutComplianceCopyWith<$Res>
    implements $PlannedWorkoutComplianceCopyWith<$Res> {
  factory _$PlannedWorkoutComplianceCopyWith(_PlannedWorkoutCompliance value,
          $Res Function(_PlannedWorkoutCompliance) _then) =
      __$PlannedWorkoutComplianceCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'in_target_percent') double inTargetPercent,
      @JsonKey(name: 'below_target_percent') double belowTargetPercent,
      @JsonKey(name: 'above_target_percent') double aboveTargetPercent,
      @JsonKey(name: 'total_targeted_duration') double totalTargetedDuration,
      @JsonKey(name: 'targeted_steps_count') int targetedStepsCount,
      @JsonKey(name: 'completed_steps_count') int completedStepsCount});
}

/// @nodoc
class __$PlannedWorkoutComplianceCopyWithImpl<$Res>
    implements _$PlannedWorkoutComplianceCopyWith<$Res> {
  __$PlannedWorkoutComplianceCopyWithImpl(this._self, this._then);

  final _PlannedWorkoutCompliance _self;
  final $Res Function(_PlannedWorkoutCompliance) _then;

  /// Create a copy of PlannedWorkoutCompliance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? inTargetPercent = null,
    Object? belowTargetPercent = null,
    Object? aboveTargetPercent = null,
    Object? totalTargetedDuration = null,
    Object? targetedStepsCount = null,
    Object? completedStepsCount = null,
  }) {
    return _then(_PlannedWorkoutCompliance(
      inTargetPercent: null == inTargetPercent
          ? _self.inTargetPercent
          : inTargetPercent // ignore: cast_nullable_to_non_nullable
              as double,
      belowTargetPercent: null == belowTargetPercent
          ? _self.belowTargetPercent
          : belowTargetPercent // ignore: cast_nullable_to_non_nullable
              as double,
      aboveTargetPercent: null == aboveTargetPercent
          ? _self.aboveTargetPercent
          : aboveTargetPercent // ignore: cast_nullable_to_non_nullable
              as double,
      totalTargetedDuration: null == totalTargetedDuration
          ? _self.totalTargetedDuration
          : totalTargetedDuration // ignore: cast_nullable_to_non_nullable
              as double,
      targetedStepsCount: null == targetedStepsCount
          ? _self.targetedStepsCount
          : targetedStepsCount // ignore: cast_nullable_to_non_nullable
              as int,
      completedStepsCount: null == completedStepsCount
          ? _self.completedStepsCount
          : completedStepsCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$PlannedWorkoutTarget {
  String get type;
  String? get unit;
  int? get zone;
  double? get low;
  double? get high;
  @JsonKey(name: 'resolved_low')
  double? get resolvedLow;
  @JsonKey(name: 'resolved_high')
  double? get resolvedHigh;
  @JsonKey(name: 'resolved_unit')
  String? get resolvedUnit;

  /// Create a copy of PlannedWorkoutTarget
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlannedWorkoutTargetCopyWith<PlannedWorkoutTarget> get copyWith =>
      _$PlannedWorkoutTargetCopyWithImpl<PlannedWorkoutTarget>(
          this as PlannedWorkoutTarget, _$identity);

  /// Serializes this PlannedWorkoutTarget to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as PlannedWorkoutTarget;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlannedWorkoutTarget &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unit, _this.unit) || other.unit == _this.unit) &&
            (identical(other.zone, _this.zone) || other.zone == _this.zone) &&
            (identical(other.low, _this.low) || other.low == _this.low) &&
            (identical(other.high, _this.high) || other.high == _this.high) &&
            (identical(other.resolvedLow, _this.resolvedLow) ||
                other.resolvedLow == _this.resolvedLow) &&
            (identical(other.resolvedHigh, _this.resolvedHigh) ||
                other.resolvedHigh == _this.resolvedHigh) &&
            (identical(other.resolvedUnit, _this.resolvedUnit) ||
                other.resolvedUnit == _this.resolvedUnit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PlannedWorkoutTarget;
    return Object.hash(
        runtimeType,
        _this.type,
        _this.unit,
        _this.zone,
        _this.low,
        _this.high,
        _this.resolvedLow,
        _this.resolvedHigh,
        _this.resolvedUnit);
  }

  @override
  String toString() {
    final _this = this as PlannedWorkoutTarget;
    return 'PlannedWorkoutTarget(type: ${_this.type}, unit: ${_this.unit}, zone: ${_this.zone}, low: ${_this.low}, high: ${_this.high}, resolvedLow: ${_this.resolvedLow}, resolvedHigh: ${_this.resolvedHigh}, resolvedUnit: ${_this.resolvedUnit})';
  }
}

/// @nodoc
abstract mixin class $PlannedWorkoutTargetCopyWith<$Res> {
  factory $PlannedWorkoutTargetCopyWith(PlannedWorkoutTarget value,
          $Res Function(PlannedWorkoutTarget) _then) =
      _$PlannedWorkoutTargetCopyWithImpl;
  @useResult
  $Res call(
      {String type,
      String? unit,
      int? zone,
      double? low,
      double? high,
      @JsonKey(name: 'resolved_low') double? resolvedLow,
      @JsonKey(name: 'resolved_high') double? resolvedHigh,
      @JsonKey(name: 'resolved_unit') String? resolvedUnit});
}

/// @nodoc
class _$PlannedWorkoutTargetCopyWithImpl<$Res>
    implements $PlannedWorkoutTargetCopyWith<$Res> {
  _$PlannedWorkoutTargetCopyWithImpl(this._self, this._then);

  final PlannedWorkoutTarget _self;
  final $Res Function(PlannedWorkoutTarget) _then;

  /// Create a copy of PlannedWorkoutTarget
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? unit = freezed,
    Object? zone = freezed,
    Object? low = freezed,
    Object? high = freezed,
    Object? resolvedLow = freezed,
    Object? resolvedHigh = freezed,
    Object? resolvedUnit = freezed,
  }) {
    return _then(PlannedWorkoutTarget(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      unit: freezed == unit
          ? _self.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String?,
      zone: freezed == zone
          ? _self.zone
          : zone // ignore: cast_nullable_to_non_nullable
              as int?,
      low: freezed == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double?,
      high: freezed == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double?,
      resolvedLow: freezed == resolvedLow
          ? _self.resolvedLow
          : resolvedLow // ignore: cast_nullable_to_non_nullable
              as double?,
      resolvedHigh: freezed == resolvedHigh
          ? _self.resolvedHigh
          : resolvedHigh // ignore: cast_nullable_to_non_nullable
              as double?,
      resolvedUnit: freezed == resolvedUnit
          ? _self.resolvedUnit
          : resolvedUnit // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PlannedWorkoutTarget].
extension PlannedWorkoutTargetPatterns on PlannedWorkoutTarget {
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
    TResult Function(_PlannedWorkoutTarget value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutTarget() when $default != null:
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
    TResult Function(_PlannedWorkoutTarget value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutTarget():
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
    TResult? Function(_PlannedWorkoutTarget value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutTarget() when $default != null:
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
            String type,
            String? unit,
            int? zone,
            double? low,
            double? high,
            @JsonKey(name: 'resolved_low') double? resolvedLow,
            @JsonKey(name: 'resolved_high') double? resolvedHigh,
            @JsonKey(name: 'resolved_unit') String? resolvedUnit)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutTarget() when $default != null:
        return $default(
            _that.type,
            _that.unit,
            _that.zone,
            _that.low,
            _that.high,
            _that.resolvedLow,
            _that.resolvedHigh,
            _that.resolvedUnit);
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
            String type,
            String? unit,
            int? zone,
            double? low,
            double? high,
            @JsonKey(name: 'resolved_low') double? resolvedLow,
            @JsonKey(name: 'resolved_high') double? resolvedHigh,
            @JsonKey(name: 'resolved_unit') String? resolvedUnit)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutTarget():
        return $default(
            _that.type,
            _that.unit,
            _that.zone,
            _that.low,
            _that.high,
            _that.resolvedLow,
            _that.resolvedHigh,
            _that.resolvedUnit);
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
            String type,
            String? unit,
            int? zone,
            double? low,
            double? high,
            @JsonKey(name: 'resolved_low') double? resolvedLow,
            @JsonKey(name: 'resolved_high') double? resolvedHigh,
            @JsonKey(name: 'resolved_unit') String? resolvedUnit)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutTarget() when $default != null:
        return $default(
            _that.type,
            _that.unit,
            _that.zone,
            _that.low,
            _that.high,
            _that.resolvedLow,
            _that.resolvedHigh,
            _that.resolvedUnit);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PlannedWorkoutTarget implements PlannedWorkoutTarget {
  const _PlannedWorkoutTarget(
      {required this.type,
      this.unit,
      this.zone,
      this.low,
      this.high,
      @JsonKey(name: 'resolved_low') this.resolvedLow,
      @JsonKey(name: 'resolved_high') this.resolvedHigh,
      @JsonKey(name: 'resolved_unit') this.resolvedUnit});
  factory _PlannedWorkoutTarget.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutTargetFromJson(json);

  @override
  final String type;
  @override
  final String? unit;
  @override
  final int? zone;
  @override
  final double? low;
  @override
  final double? high;
  @override
  @JsonKey(name: 'resolved_low')
  final double? resolvedLow;
  @override
  @JsonKey(name: 'resolved_high')
  final double? resolvedHigh;
  @override
  @JsonKey(name: 'resolved_unit')
  final String? resolvedUnit;

  /// Create a copy of PlannedWorkoutTarget
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlannedWorkoutTargetCopyWith<_PlannedWorkoutTarget> get copyWith =>
      __$PlannedWorkoutTargetCopyWithImpl<_PlannedWorkoutTarget>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PlannedWorkoutTargetToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PlannedWorkoutTarget &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.zone, zone) || other.zone == zone) &&
            (identical(other.low, low) || other.low == low) &&
            (identical(other.high, high) || other.high == high) &&
            (identical(other.resolvedLow, resolvedLow) ||
                other.resolvedLow == resolvedLow) &&
            (identical(other.resolvedHigh, resolvedHigh) ||
                other.resolvedHigh == resolvedHigh) &&
            (identical(other.resolvedUnit, resolvedUnit) ||
                other.resolvedUnit == resolvedUnit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, type, unit, zone, low, high, resolvedLow,
        resolvedHigh, resolvedUnit);
  }

  @override
  String toString() {
    return 'PlannedWorkoutTarget(type: $type, unit: $unit, zone: $zone, low: $low, high: $high, resolvedLow: $resolvedLow, resolvedHigh: $resolvedHigh, resolvedUnit: $resolvedUnit)';
  }
}

/// @nodoc
abstract mixin class _$PlannedWorkoutTargetCopyWith<$Res>
    implements $PlannedWorkoutTargetCopyWith<$Res> {
  factory _$PlannedWorkoutTargetCopyWith(_PlannedWorkoutTarget value,
          $Res Function(_PlannedWorkoutTarget) _then) =
      __$PlannedWorkoutTargetCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String type,
      String? unit,
      int? zone,
      double? low,
      double? high,
      @JsonKey(name: 'resolved_low') double? resolvedLow,
      @JsonKey(name: 'resolved_high') double? resolvedHigh,
      @JsonKey(name: 'resolved_unit') String? resolvedUnit});
}

/// @nodoc
class __$PlannedWorkoutTargetCopyWithImpl<$Res>
    implements _$PlannedWorkoutTargetCopyWith<$Res> {
  __$PlannedWorkoutTargetCopyWithImpl(this._self, this._then);

  final _PlannedWorkoutTarget _self;
  final $Res Function(_PlannedWorkoutTarget) _then;

  /// Create a copy of PlannedWorkoutTarget
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? unit = freezed,
    Object? zone = freezed,
    Object? low = freezed,
    Object? high = freezed,
    Object? resolvedLow = freezed,
    Object? resolvedHigh = freezed,
    Object? resolvedUnit = freezed,
  }) {
    return _then(_PlannedWorkoutTarget(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      unit: freezed == unit
          ? _self.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String?,
      zone: freezed == zone
          ? _self.zone
          : zone // ignore: cast_nullable_to_non_nullable
              as int?,
      low: freezed == low
          ? _self.low
          : low // ignore: cast_nullable_to_non_nullable
              as double?,
      high: freezed == high
          ? _self.high
          : high // ignore: cast_nullable_to_non_nullable
              as double?,
      resolvedLow: freezed == resolvedLow
          ? _self.resolvedLow
          : resolvedLow // ignore: cast_nullable_to_non_nullable
              as double?,
      resolvedHigh: freezed == resolvedHigh
          ? _self.resolvedHigh
          : resolvedHigh // ignore: cast_nullable_to_non_nullable
              as double?,
      resolvedUnit: freezed == resolvedUnit
          ? _self.resolvedUnit
          : resolvedUnit // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$PlannedWorkoutStepExecution {
  int get index;
  @JsonKey(name: 'step_index')
  int get stepIndex;
  String? get name;
  String? get notes;
  String? get intensity;
  @JsonKey(name: 'duration_type')
  String get durationType;
  @JsonKey(name: 'planned_duration')
  double? get plannedDuration;
  @JsonKey(name: 'planned_distance')
  double? get plannedDistance;
  PlannedWorkoutTarget? get target;
  @JsonKey(name: 'secondary_target')
  PlannedWorkoutTarget? get secondaryTarget;
  @JsonKey(name: 'start_index')
  int? get startIndex;
  @JsonKey(name: 'end_index')
  int? get endIndex;
  @JsonKey(name: 'start_time')
  String? get startTime;
  @JsonKey(name: 'end_time')
  String? get endTime;
  @JsonKey(name: 'actual_duration')
  double get actualDuration;
  @JsonKey(name: 'actual_distance')
  double get actualDistance;
  @JsonKey(name: 'actual_average')
  double? get actualAverage;
  String get status;
  @JsonKey(name: 'in_target_percent')
  double? get inTargetPercent;
  @JsonKey(name: 'below_target_percent')
  double? get belowTargetPercent;
  @JsonKey(name: 'above_target_percent')
  double? get aboveTargetPercent;

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PlannedWorkoutStepExecutionCopyWith<PlannedWorkoutStepExecution>
      get copyWith => _$PlannedWorkoutStepExecutionCopyWithImpl<
              PlannedWorkoutStepExecution>(
          this as PlannedWorkoutStepExecution, _$identity);

  /// Serializes this PlannedWorkoutStepExecution to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as PlannedWorkoutStepExecution;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PlannedWorkoutStepExecution &&
            (identical(other.index, _this.index) ||
                other.index == _this.index) &&
            (identical(other.stepIndex, _this.stepIndex) ||
                other.stepIndex == _this.stepIndex) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.notes, _this.notes) ||
                other.notes == _this.notes) &&
            (identical(other.intensity, _this.intensity) ||
                other.intensity == _this.intensity) &&
            (identical(other.durationType, _this.durationType) ||
                other.durationType == _this.durationType) &&
            (identical(other.plannedDuration, _this.plannedDuration) ||
                other.plannedDuration == _this.plannedDuration) &&
            (identical(other.plannedDistance, _this.plannedDistance) ||
                other.plannedDistance == _this.plannedDistance) &&
            (identical(other.target, _this.target) ||
                other.target == _this.target) &&
            (identical(other.secondaryTarget, _this.secondaryTarget) ||
                other.secondaryTarget == _this.secondaryTarget) &&
            (identical(other.startIndex, _this.startIndex) ||
                other.startIndex == _this.startIndex) &&
            (identical(other.endIndex, _this.endIndex) ||
                other.endIndex == _this.endIndex) &&
            (identical(other.startTime, _this.startTime) ||
                other.startTime == _this.startTime) &&
            (identical(other.endTime, _this.endTime) ||
                other.endTime == _this.endTime) &&
            (identical(other.actualDuration, _this.actualDuration) ||
                other.actualDuration == _this.actualDuration) &&
            (identical(other.actualDistance, _this.actualDistance) ||
                other.actualDistance == _this.actualDistance) &&
            (identical(other.actualAverage, _this.actualAverage) ||
                other.actualAverage == _this.actualAverage) &&
            (identical(other.status, _this.status) ||
                other.status == _this.status) &&
            (identical(other.inTargetPercent, _this.inTargetPercent) ||
                other.inTargetPercent == _this.inTargetPercent) &&
            (identical(other.belowTargetPercent, _this.belowTargetPercent) ||
                other.belowTargetPercent == _this.belowTargetPercent) &&
            (identical(other.aboveTargetPercent, _this.aboveTargetPercent) ||
                other.aboveTargetPercent == _this.aboveTargetPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PlannedWorkoutStepExecution;
    return Object.hashAll([
      runtimeType,
      _this.index,
      _this.stepIndex,
      _this.name,
      _this.notes,
      _this.intensity,
      _this.durationType,
      _this.plannedDuration,
      _this.plannedDistance,
      _this.target,
      _this.secondaryTarget,
      _this.startIndex,
      _this.endIndex,
      _this.startTime,
      _this.endTime,
      _this.actualDuration,
      _this.actualDistance,
      _this.actualAverage,
      _this.status,
      _this.inTargetPercent,
      _this.belowTargetPercent,
      _this.aboveTargetPercent
    ]);
  }

  @override
  String toString() {
    final _this = this as PlannedWorkoutStepExecution;
    return 'PlannedWorkoutStepExecution(index: ${_this.index}, stepIndex: ${_this.stepIndex}, name: ${_this.name}, notes: ${_this.notes}, intensity: ${_this.intensity}, durationType: ${_this.durationType}, plannedDuration: ${_this.plannedDuration}, plannedDistance: ${_this.plannedDistance}, target: ${_this.target}, secondaryTarget: ${_this.secondaryTarget}, startIndex: ${_this.startIndex}, endIndex: ${_this.endIndex}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, actualDuration: ${_this.actualDuration}, actualDistance: ${_this.actualDistance}, actualAverage: ${_this.actualAverage}, status: ${_this.status}, inTargetPercent: ${_this.inTargetPercent}, belowTargetPercent: ${_this.belowTargetPercent}, aboveTargetPercent: ${_this.aboveTargetPercent})';
  }
}

/// @nodoc
abstract mixin class $PlannedWorkoutStepExecutionCopyWith<$Res> {
  factory $PlannedWorkoutStepExecutionCopyWith(
          PlannedWorkoutStepExecution value,
          $Res Function(PlannedWorkoutStepExecution) _then) =
      _$PlannedWorkoutStepExecutionCopyWithImpl;
  @useResult
  $Res call(
      {int index,
      @JsonKey(name: 'step_index') int stepIndex,
      String? name,
      String? notes,
      String? intensity,
      @JsonKey(name: 'duration_type') String durationType,
      @JsonKey(name: 'planned_duration') double? plannedDuration,
      @JsonKey(name: 'planned_distance') double? plannedDistance,
      PlannedWorkoutTarget? target,
      @JsonKey(name: 'secondary_target') PlannedWorkoutTarget? secondaryTarget,
      @JsonKey(name: 'start_index') int? startIndex,
      @JsonKey(name: 'end_index') int? endIndex,
      @JsonKey(name: 'start_time') String? startTime,
      @JsonKey(name: 'end_time') String? endTime,
      @JsonKey(name: 'actual_duration') double actualDuration,
      @JsonKey(name: 'actual_distance') double actualDistance,
      @JsonKey(name: 'actual_average') double? actualAverage,
      String status,
      @JsonKey(name: 'in_target_percent') double? inTargetPercent,
      @JsonKey(name: 'below_target_percent') double? belowTargetPercent,
      @JsonKey(name: 'above_target_percent') double? aboveTargetPercent});

  $PlannedWorkoutTargetCopyWith<$Res>? get target;
  $PlannedWorkoutTargetCopyWith<$Res>? get secondaryTarget;
}

/// @nodoc
class _$PlannedWorkoutStepExecutionCopyWithImpl<$Res>
    implements $PlannedWorkoutStepExecutionCopyWith<$Res> {
  _$PlannedWorkoutStepExecutionCopyWithImpl(this._self, this._then);

  final PlannedWorkoutStepExecution _self;
  final $Res Function(PlannedWorkoutStepExecution) _then;

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
    Object? stepIndex = null,
    Object? name = freezed,
    Object? notes = freezed,
    Object? intensity = freezed,
    Object? durationType = null,
    Object? plannedDuration = freezed,
    Object? plannedDistance = freezed,
    Object? target = freezed,
    Object? secondaryTarget = freezed,
    Object? startIndex = freezed,
    Object? endIndex = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? actualDuration = null,
    Object? actualDistance = null,
    Object? actualAverage = freezed,
    Object? status = null,
    Object? inTargetPercent = freezed,
    Object? belowTargetPercent = freezed,
    Object? aboveTargetPercent = freezed,
  }) {
    return _then(PlannedWorkoutStepExecution(
      index: null == index
          ? _self.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      stepIndex: null == stepIndex
          ? _self.stepIndex
          : stepIndex // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      intensity: freezed == intensity
          ? _self.intensity
          : intensity // ignore: cast_nullable_to_non_nullable
              as String?,
      durationType: null == durationType
          ? _self.durationType
          : durationType // ignore: cast_nullable_to_non_nullable
              as String,
      plannedDuration: freezed == plannedDuration
          ? _self.plannedDuration
          : plannedDuration // ignore: cast_nullable_to_non_nullable
              as double?,
      plannedDistance: freezed == plannedDistance
          ? _self.plannedDistance
          : plannedDistance // ignore: cast_nullable_to_non_nullable
              as double?,
      target: freezed == target
          ? _self.target
          : target // ignore: cast_nullable_to_non_nullable
              as PlannedWorkoutTarget?,
      secondaryTarget: freezed == secondaryTarget
          ? _self.secondaryTarget
          : secondaryTarget // ignore: cast_nullable_to_non_nullable
              as PlannedWorkoutTarget?,
      startIndex: freezed == startIndex
          ? _self.startIndex
          : startIndex // ignore: cast_nullable_to_non_nullable
              as int?,
      endIndex: freezed == endIndex
          ? _self.endIndex
          : endIndex // ignore: cast_nullable_to_non_nullable
              as int?,
      startTime: freezed == startTime
          ? _self.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      actualDuration: null == actualDuration
          ? _self.actualDuration
          : actualDuration // ignore: cast_nullable_to_non_nullable
              as double,
      actualDistance: null == actualDistance
          ? _self.actualDistance
          : actualDistance // ignore: cast_nullable_to_non_nullable
              as double,
      actualAverage: freezed == actualAverage
          ? _self.actualAverage
          : actualAverage // ignore: cast_nullable_to_non_nullable
              as double?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      inTargetPercent: freezed == inTargetPercent
          ? _self.inTargetPercent
          : inTargetPercent // ignore: cast_nullable_to_non_nullable
              as double?,
      belowTargetPercent: freezed == belowTargetPercent
          ? _self.belowTargetPercent
          : belowTargetPercent // ignore: cast_nullable_to_non_nullable
              as double?,
      aboveTargetPercent: freezed == aboveTargetPercent
          ? _self.aboveTargetPercent
          : aboveTargetPercent // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlannedWorkoutTargetCopyWith<$Res>? get target {
    if (_self.target == null) {
      return null;
    }

    return $PlannedWorkoutTargetCopyWith<$Res>(_self.target!, (value) {
      return _then(_self.copyWith(target: value));
    });
  }

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlannedWorkoutTargetCopyWith<$Res>? get secondaryTarget {
    if (_self.secondaryTarget == null) {
      return null;
    }

    return $PlannedWorkoutTargetCopyWith<$Res>(_self.secondaryTarget!, (value) {
      return _then(_self.copyWith(secondaryTarget: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PlannedWorkoutStepExecution].
extension PlannedWorkoutStepExecutionPatterns on PlannedWorkoutStepExecution {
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
    TResult Function(_PlannedWorkoutStepExecution value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutStepExecution() when $default != null:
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
    TResult Function(_PlannedWorkoutStepExecution value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutStepExecution():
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
    TResult? Function(_PlannedWorkoutStepExecution value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutStepExecution() when $default != null:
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
            int index,
            @JsonKey(name: 'step_index') int stepIndex,
            String? name,
            String? notes,
            String? intensity,
            @JsonKey(name: 'duration_type') String durationType,
            @JsonKey(name: 'planned_duration') double? plannedDuration,
            @JsonKey(name: 'planned_distance') double? plannedDistance,
            PlannedWorkoutTarget? target,
            @JsonKey(name: 'secondary_target')
            PlannedWorkoutTarget? secondaryTarget,
            @JsonKey(name: 'start_index') int? startIndex,
            @JsonKey(name: 'end_index') int? endIndex,
            @JsonKey(name: 'start_time') String? startTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'actual_duration') double actualDuration,
            @JsonKey(name: 'actual_distance') double actualDistance,
            @JsonKey(name: 'actual_average') double? actualAverage,
            String status,
            @JsonKey(name: 'in_target_percent') double? inTargetPercent,
            @JsonKey(name: 'below_target_percent') double? belowTargetPercent,
            @JsonKey(name: 'above_target_percent') double? aboveTargetPercent)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutStepExecution() when $default != null:
        return $default(
            _that.index,
            _that.stepIndex,
            _that.name,
            _that.notes,
            _that.intensity,
            _that.durationType,
            _that.plannedDuration,
            _that.plannedDistance,
            _that.target,
            _that.secondaryTarget,
            _that.startIndex,
            _that.endIndex,
            _that.startTime,
            _that.endTime,
            _that.actualDuration,
            _that.actualDistance,
            _that.actualAverage,
            _that.status,
            _that.inTargetPercent,
            _that.belowTargetPercent,
            _that.aboveTargetPercent);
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
            int index,
            @JsonKey(name: 'step_index') int stepIndex,
            String? name,
            String? notes,
            String? intensity,
            @JsonKey(name: 'duration_type') String durationType,
            @JsonKey(name: 'planned_duration') double? plannedDuration,
            @JsonKey(name: 'planned_distance') double? plannedDistance,
            PlannedWorkoutTarget? target,
            @JsonKey(name: 'secondary_target')
            PlannedWorkoutTarget? secondaryTarget,
            @JsonKey(name: 'start_index') int? startIndex,
            @JsonKey(name: 'end_index') int? endIndex,
            @JsonKey(name: 'start_time') String? startTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'actual_duration') double actualDuration,
            @JsonKey(name: 'actual_distance') double actualDistance,
            @JsonKey(name: 'actual_average') double? actualAverage,
            String status,
            @JsonKey(name: 'in_target_percent') double? inTargetPercent,
            @JsonKey(name: 'below_target_percent') double? belowTargetPercent,
            @JsonKey(name: 'above_target_percent') double? aboveTargetPercent)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutStepExecution():
        return $default(
            _that.index,
            _that.stepIndex,
            _that.name,
            _that.notes,
            _that.intensity,
            _that.durationType,
            _that.plannedDuration,
            _that.plannedDistance,
            _that.target,
            _that.secondaryTarget,
            _that.startIndex,
            _that.endIndex,
            _that.startTime,
            _that.endTime,
            _that.actualDuration,
            _that.actualDistance,
            _that.actualAverage,
            _that.status,
            _that.inTargetPercent,
            _that.belowTargetPercent,
            _that.aboveTargetPercent);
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
            int index,
            @JsonKey(name: 'step_index') int stepIndex,
            String? name,
            String? notes,
            String? intensity,
            @JsonKey(name: 'duration_type') String durationType,
            @JsonKey(name: 'planned_duration') double? plannedDuration,
            @JsonKey(name: 'planned_distance') double? plannedDistance,
            PlannedWorkoutTarget? target,
            @JsonKey(name: 'secondary_target')
            PlannedWorkoutTarget? secondaryTarget,
            @JsonKey(name: 'start_index') int? startIndex,
            @JsonKey(name: 'end_index') int? endIndex,
            @JsonKey(name: 'start_time') String? startTime,
            @JsonKey(name: 'end_time') String? endTime,
            @JsonKey(name: 'actual_duration') double actualDuration,
            @JsonKey(name: 'actual_distance') double actualDistance,
            @JsonKey(name: 'actual_average') double? actualAverage,
            String status,
            @JsonKey(name: 'in_target_percent') double? inTargetPercent,
            @JsonKey(name: 'below_target_percent') double? belowTargetPercent,
            @JsonKey(name: 'above_target_percent') double? aboveTargetPercent)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PlannedWorkoutStepExecution() when $default != null:
        return $default(
            _that.index,
            _that.stepIndex,
            _that.name,
            _that.notes,
            _that.intensity,
            _that.durationType,
            _that.plannedDuration,
            _that.plannedDistance,
            _that.target,
            _that.secondaryTarget,
            _that.startIndex,
            _that.endIndex,
            _that.startTime,
            _that.endTime,
            _that.actualDuration,
            _that.actualDistance,
            _that.actualAverage,
            _that.status,
            _that.inTargetPercent,
            _that.belowTargetPercent,
            _that.aboveTargetPercent);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PlannedWorkoutStepExecution implements PlannedWorkoutStepExecution {
  const _PlannedWorkoutStepExecution(
      {required this.index,
      @JsonKey(name: 'step_index') this.stepIndex = 0,
      this.name,
      this.notes,
      this.intensity,
      @JsonKey(name: 'duration_type') this.durationType = 'open',
      @JsonKey(name: 'planned_duration') this.plannedDuration,
      @JsonKey(name: 'planned_distance') this.plannedDistance,
      this.target,
      @JsonKey(name: 'secondary_target') this.secondaryTarget,
      @JsonKey(name: 'start_index') this.startIndex,
      @JsonKey(name: 'end_index') this.endIndex,
      @JsonKey(name: 'start_time') this.startTime,
      @JsonKey(name: 'end_time') this.endTime,
      @JsonKey(name: 'actual_duration') this.actualDuration = 0.0,
      @JsonKey(name: 'actual_distance') this.actualDistance = 0.0,
      @JsonKey(name: 'actual_average') this.actualAverage,
      this.status = 'open',
      @JsonKey(name: 'in_target_percent') this.inTargetPercent,
      @JsonKey(name: 'below_target_percent') this.belowTargetPercent,
      @JsonKey(name: 'above_target_percent') this.aboveTargetPercent});
  factory _PlannedWorkoutStepExecution.fromJson(Map<String, dynamic> json) =>
      _$PlannedWorkoutStepExecutionFromJson(json);

  @override
  final int index;
  @override
  @JsonKey(name: 'step_index')
  final int stepIndex;
  @override
  final String? name;
  @override
  final String? notes;
  @override
  final String? intensity;
  @override
  @JsonKey(name: 'duration_type')
  final String durationType;
  @override
  @JsonKey(name: 'planned_duration')
  final double? plannedDuration;
  @override
  @JsonKey(name: 'planned_distance')
  final double? plannedDistance;
  @override
  final PlannedWorkoutTarget? target;
  @override
  @JsonKey(name: 'secondary_target')
  final PlannedWorkoutTarget? secondaryTarget;
  @override
  @JsonKey(name: 'start_index')
  final int? startIndex;
  @override
  @JsonKey(name: 'end_index')
  final int? endIndex;
  @override
  @JsonKey(name: 'start_time')
  final String? startTime;
  @override
  @JsonKey(name: 'end_time')
  final String? endTime;
  @override
  @JsonKey(name: 'actual_duration')
  final double actualDuration;
  @override
  @JsonKey(name: 'actual_distance')
  final double actualDistance;
  @override
  @JsonKey(name: 'actual_average')
  final double? actualAverage;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey(name: 'in_target_percent')
  final double? inTargetPercent;
  @override
  @JsonKey(name: 'below_target_percent')
  final double? belowTargetPercent;
  @override
  @JsonKey(name: 'above_target_percent')
  final double? aboveTargetPercent;

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PlannedWorkoutStepExecutionCopyWith<_PlannedWorkoutStepExecution>
      get copyWith => __$PlannedWorkoutStepExecutionCopyWithImpl<
          _PlannedWorkoutStepExecution>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PlannedWorkoutStepExecutionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PlannedWorkoutStepExecution &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.stepIndex, stepIndex) ||
                other.stepIndex == stepIndex) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.intensity, intensity) ||
                other.intensity == intensity) &&
            (identical(other.durationType, durationType) ||
                other.durationType == durationType) &&
            (identical(other.plannedDuration, plannedDuration) ||
                other.plannedDuration == plannedDuration) &&
            (identical(other.plannedDistance, plannedDistance) ||
                other.plannedDistance == plannedDistance) &&
            (identical(other.target, target) || other.target == target) &&
            (identical(other.secondaryTarget, secondaryTarget) ||
                other.secondaryTarget == secondaryTarget) &&
            (identical(other.startIndex, startIndex) ||
                other.startIndex == startIndex) &&
            (identical(other.endIndex, endIndex) ||
                other.endIndex == endIndex) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.actualDuration, actualDuration) ||
                other.actualDuration == actualDuration) &&
            (identical(other.actualDistance, actualDistance) ||
                other.actualDistance == actualDistance) &&
            (identical(other.actualAverage, actualAverage) ||
                other.actualAverage == actualAverage) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.inTargetPercent, inTargetPercent) ||
                other.inTargetPercent == inTargetPercent) &&
            (identical(other.belowTargetPercent, belowTargetPercent) ||
                other.belowTargetPercent == belowTargetPercent) &&
            (identical(other.aboveTargetPercent, aboveTargetPercent) ||
                other.aboveTargetPercent == aboveTargetPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hashAll([
      runtimeType,
      index,
      stepIndex,
      name,
      notes,
      intensity,
      durationType,
      plannedDuration,
      plannedDistance,
      target,
      secondaryTarget,
      startIndex,
      endIndex,
      startTime,
      endTime,
      actualDuration,
      actualDistance,
      actualAverage,
      status,
      inTargetPercent,
      belowTargetPercent,
      aboveTargetPercent
    ]);
  }

  @override
  String toString() {
    return 'PlannedWorkoutStepExecution(index: $index, stepIndex: $stepIndex, name: $name, notes: $notes, intensity: $intensity, durationType: $durationType, plannedDuration: $plannedDuration, plannedDistance: $plannedDistance, target: $target, secondaryTarget: $secondaryTarget, startIndex: $startIndex, endIndex: $endIndex, startTime: $startTime, endTime: $endTime, actualDuration: $actualDuration, actualDistance: $actualDistance, actualAverage: $actualAverage, status: $status, inTargetPercent: $inTargetPercent, belowTargetPercent: $belowTargetPercent, aboveTargetPercent: $aboveTargetPercent)';
  }
}

/// @nodoc
abstract mixin class _$PlannedWorkoutStepExecutionCopyWith<$Res>
    implements $PlannedWorkoutStepExecutionCopyWith<$Res> {
  factory _$PlannedWorkoutStepExecutionCopyWith(
          _PlannedWorkoutStepExecution value,
          $Res Function(_PlannedWorkoutStepExecution) _then) =
      __$PlannedWorkoutStepExecutionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int index,
      @JsonKey(name: 'step_index') int stepIndex,
      String? name,
      String? notes,
      String? intensity,
      @JsonKey(name: 'duration_type') String durationType,
      @JsonKey(name: 'planned_duration') double? plannedDuration,
      @JsonKey(name: 'planned_distance') double? plannedDistance,
      PlannedWorkoutTarget? target,
      @JsonKey(name: 'secondary_target') PlannedWorkoutTarget? secondaryTarget,
      @JsonKey(name: 'start_index') int? startIndex,
      @JsonKey(name: 'end_index') int? endIndex,
      @JsonKey(name: 'start_time') String? startTime,
      @JsonKey(name: 'end_time') String? endTime,
      @JsonKey(name: 'actual_duration') double actualDuration,
      @JsonKey(name: 'actual_distance') double actualDistance,
      @JsonKey(name: 'actual_average') double? actualAverage,
      String status,
      @JsonKey(name: 'in_target_percent') double? inTargetPercent,
      @JsonKey(name: 'below_target_percent') double? belowTargetPercent,
      @JsonKey(name: 'above_target_percent') double? aboveTargetPercent});

  @override
  $PlannedWorkoutTargetCopyWith<$Res>? get target;
  @override
  $PlannedWorkoutTargetCopyWith<$Res>? get secondaryTarget;
}

/// @nodoc
class __$PlannedWorkoutStepExecutionCopyWithImpl<$Res>
    implements _$PlannedWorkoutStepExecutionCopyWith<$Res> {
  __$PlannedWorkoutStepExecutionCopyWithImpl(this._self, this._then);

  final _PlannedWorkoutStepExecution _self;
  final $Res Function(_PlannedWorkoutStepExecution) _then;

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? index = null,
    Object? stepIndex = null,
    Object? name = freezed,
    Object? notes = freezed,
    Object? intensity = freezed,
    Object? durationType = null,
    Object? plannedDuration = freezed,
    Object? plannedDistance = freezed,
    Object? target = freezed,
    Object? secondaryTarget = freezed,
    Object? startIndex = freezed,
    Object? endIndex = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? actualDuration = null,
    Object? actualDistance = null,
    Object? actualAverage = freezed,
    Object? status = null,
    Object? inTargetPercent = freezed,
    Object? belowTargetPercent = freezed,
    Object? aboveTargetPercent = freezed,
  }) {
    return _then(_PlannedWorkoutStepExecution(
      index: null == index
          ? _self.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      stepIndex: null == stepIndex
          ? _self.stepIndex
          : stepIndex // ignore: cast_nullable_to_non_nullable
              as int,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      intensity: freezed == intensity
          ? _self.intensity
          : intensity // ignore: cast_nullable_to_non_nullable
              as String?,
      durationType: null == durationType
          ? _self.durationType
          : durationType // ignore: cast_nullable_to_non_nullable
              as String,
      plannedDuration: freezed == plannedDuration
          ? _self.plannedDuration
          : plannedDuration // ignore: cast_nullable_to_non_nullable
              as double?,
      plannedDistance: freezed == plannedDistance
          ? _self.plannedDistance
          : plannedDistance // ignore: cast_nullable_to_non_nullable
              as double?,
      target: freezed == target
          ? _self.target
          : target // ignore: cast_nullable_to_non_nullable
              as PlannedWorkoutTarget?,
      secondaryTarget: freezed == secondaryTarget
          ? _self.secondaryTarget
          : secondaryTarget // ignore: cast_nullable_to_non_nullable
              as PlannedWorkoutTarget?,
      startIndex: freezed == startIndex
          ? _self.startIndex
          : startIndex // ignore: cast_nullable_to_non_nullable
              as int?,
      endIndex: freezed == endIndex
          ? _self.endIndex
          : endIndex // ignore: cast_nullable_to_non_nullable
              as int?,
      startTime: freezed == startTime
          ? _self.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _self.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      actualDuration: null == actualDuration
          ? _self.actualDuration
          : actualDuration // ignore: cast_nullable_to_non_nullable
              as double,
      actualDistance: null == actualDistance
          ? _self.actualDistance
          : actualDistance // ignore: cast_nullable_to_non_nullable
              as double,
      actualAverage: freezed == actualAverage
          ? _self.actualAverage
          : actualAverage // ignore: cast_nullable_to_non_nullable
              as double?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      inTargetPercent: freezed == inTargetPercent
          ? _self.inTargetPercent
          : inTargetPercent // ignore: cast_nullable_to_non_nullable
              as double?,
      belowTargetPercent: freezed == belowTargetPercent
          ? _self.belowTargetPercent
          : belowTargetPercent // ignore: cast_nullable_to_non_nullable
              as double?,
      aboveTargetPercent: freezed == aboveTargetPercent
          ? _self.aboveTargetPercent
          : aboveTargetPercent // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlannedWorkoutTargetCopyWith<$Res>? get target {
    if (_self.target == null) {
      return null;
    }

    return $PlannedWorkoutTargetCopyWith<$Res>(_self.target!, (value) {
      return _then(_self.copyWith(target: value));
    });
  }

  /// Create a copy of PlannedWorkoutStepExecution
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlannedWorkoutTargetCopyWith<$Res>? get secondaryTarget {
    if (_self.secondaryTarget == null) {
      return null;
    }

    return $PlannedWorkoutTargetCopyWith<$Res>(_self.secondaryTarget!, (value) {
      return _then(_self.copyWith(secondaryTarget: value));
    });
  }
}

// dart format on

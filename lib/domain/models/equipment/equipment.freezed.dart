// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentUsageStats {
  int get workouts;
  double get distance;
  @JsonKey(name: 'duration_seconds')
  double get durationSeconds;
  int get repetitions;
  @JsonKey(name: 'last_used_at')
  String? get lastUsedAt;

  /// Create a copy of EquipmentUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EquipmentUsageStatsCopyWith<EquipmentUsageStats> get copyWith =>
      _$EquipmentUsageStatsCopyWithImpl<EquipmentUsageStats>(
          this as EquipmentUsageStats, _$identity);

  /// Serializes this EquipmentUsageStats to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as EquipmentUsageStats;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EquipmentUsageStats &&
            (identical(other.workouts, _this.workouts) ||
                other.workouts == _this.workouts) &&
            (identical(other.distance, _this.distance) ||
                other.distance == _this.distance) &&
            (identical(other.durationSeconds, _this.durationSeconds) ||
                other.durationSeconds == _this.durationSeconds) &&
            (identical(other.repetitions, _this.repetitions) ||
                other.repetitions == _this.repetitions) &&
            (identical(other.lastUsedAt, _this.lastUsedAt) ||
                other.lastUsedAt == _this.lastUsedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as EquipmentUsageStats;
    return Object.hash(runtimeType, _this.workouts, _this.distance,
        _this.durationSeconds, _this.repetitions, _this.lastUsedAt);
  }

  @override
  String toString() {
    final _this = this as EquipmentUsageStats;
    return 'EquipmentUsageStats(workouts: ${_this.workouts}, distance: ${_this.distance}, durationSeconds: ${_this.durationSeconds}, repetitions: ${_this.repetitions}, lastUsedAt: ${_this.lastUsedAt})';
  }
}

/// @nodoc
abstract mixin class $EquipmentUsageStatsCopyWith<$Res> {
  factory $EquipmentUsageStatsCopyWith(
          EquipmentUsageStats value, $Res Function(EquipmentUsageStats) _then) =
      _$EquipmentUsageStatsCopyWithImpl;
  @useResult
  $Res call(
      {int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      int repetitions,
      @JsonKey(name: 'last_used_at') String? lastUsedAt});
}

/// @nodoc
class _$EquipmentUsageStatsCopyWithImpl<$Res>
    implements $EquipmentUsageStatsCopyWith<$Res> {
  _$EquipmentUsageStatsCopyWithImpl(this._self, this._then);

  final EquipmentUsageStats _self;
  final $Res Function(EquipmentUsageStats) _then;

  /// Create a copy of EquipmentUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? repetitions = null,
    Object? lastUsedAt = freezed,
  }) {
    return _then(EquipmentUsageStats(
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
      repetitions: null == repetitions
          ? _self.repetitions
          : repetitions // ignore: cast_nullable_to_non_nullable
              as int,
      lastUsedAt: freezed == lastUsedAt
          ? _self.lastUsedAt
          : lastUsedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [EquipmentUsageStats].
extension EquipmentUsageStatsPatterns on EquipmentUsageStats {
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
    TResult Function(_EquipmentUsageStats value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EquipmentUsageStats() when $default != null:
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
    TResult Function(_EquipmentUsageStats value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EquipmentUsageStats():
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
    TResult? Function(_EquipmentUsageStats value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EquipmentUsageStats() when $default != null:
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
            int repetitions,
            @JsonKey(name: 'last_used_at') String? lastUsedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _EquipmentUsageStats() when $default != null:
        return $default(_that.workouts, _that.distance, _that.durationSeconds,
            _that.repetitions, _that.lastUsedAt);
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
            int repetitions,
            @JsonKey(name: 'last_used_at') String? lastUsedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EquipmentUsageStats():
        return $default(_that.workouts, _that.distance, _that.durationSeconds,
            _that.repetitions, _that.lastUsedAt);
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
            int repetitions,
            @JsonKey(name: 'last_used_at') String? lastUsedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _EquipmentUsageStats() when $default != null:
        return $default(_that.workouts, _that.distance, _that.durationSeconds,
            _that.repetitions, _that.lastUsedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _EquipmentUsageStats implements EquipmentUsageStats {
  const _EquipmentUsageStats(
      {this.workouts = 0,
      this.distance = 0.0,
      @JsonKey(name: 'duration_seconds') this.durationSeconds = 0.0,
      this.repetitions = 0,
      @JsonKey(name: 'last_used_at') this.lastUsedAt});
  factory _EquipmentUsageStats.fromJson(Map<String, dynamic> json) =>
      _$EquipmentUsageStatsFromJson(json);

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
  final int repetitions;
  @override
  @JsonKey(name: 'last_used_at')
  final String? lastUsedAt;

  /// Create a copy of EquipmentUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EquipmentUsageStatsCopyWith<_EquipmentUsageStats> get copyWith =>
      __$EquipmentUsageStatsCopyWithImpl<_EquipmentUsageStats>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EquipmentUsageStatsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EquipmentUsageStats &&
            (identical(other.workouts, workouts) ||
                other.workouts == workouts) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.repetitions, repetitions) ||
                other.repetitions == repetitions) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                other.lastUsedAt == lastUsedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, workouts, distance, durationSeconds,
        repetitions, lastUsedAt);
  }

  @override
  String toString() {
    return 'EquipmentUsageStats(workouts: $workouts, distance: $distance, durationSeconds: $durationSeconds, repetitions: $repetitions, lastUsedAt: $lastUsedAt)';
  }
}

/// @nodoc
abstract mixin class _$EquipmentUsageStatsCopyWith<$Res>
    implements $EquipmentUsageStatsCopyWith<$Res> {
  factory _$EquipmentUsageStatsCopyWith(_EquipmentUsageStats value,
          $Res Function(_EquipmentUsageStats) _then) =
      __$EquipmentUsageStatsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int workouts,
      double distance,
      @JsonKey(name: 'duration_seconds') double durationSeconds,
      int repetitions,
      @JsonKey(name: 'last_used_at') String? lastUsedAt});
}

/// @nodoc
class __$EquipmentUsageStatsCopyWithImpl<$Res>
    implements _$EquipmentUsageStatsCopyWith<$Res> {
  __$EquipmentUsageStatsCopyWithImpl(this._self, this._then);

  final _EquipmentUsageStats _self;
  final $Res Function(_EquipmentUsageStats) _then;

  /// Create a copy of EquipmentUsageStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? workouts = null,
    Object? distance = null,
    Object? durationSeconds = null,
    Object? repetitions = null,
    Object? lastUsedAt = freezed,
  }) {
    return _then(_EquipmentUsageStats(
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
      repetitions: null == repetitions
          ? _self.repetitions
          : repetitions // ignore: cast_nullable_to_non_nullable
              as int,
      lastUsedAt: freezed == lastUsedAt
          ? _self.lastUsedAt
          : lastUsedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$Equipment {
  int? get id;
  String? get createdAt;
  String? get updatedAt;
  bool get active;
  @JsonKey(name: 'default_for')
  List<String> get defaultFor;
  String get description;
  String get notes;
  EquipmentUsageStats? get usage;
  String get name;
  int get userID;

  /// Create a copy of Equipment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EquipmentCopyWith<Equipment> get copyWith =>
      _$EquipmentCopyWithImpl<Equipment>(this as Equipment, _$identity);

  /// Serializes this Equipment to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    final _this = this as Equipment;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Equipment &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.createdAt, _this.createdAt) ||
                other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) ||
                other.updatedAt == _this.updatedAt) &&
            (identical(other.active, _this.active) ||
                other.active == _this.active) &&
            const DeepCollectionEquality()
                .equals(other.defaultFor, _this.defaultFor) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.notes, _this.notes) ||
                other.notes == _this.notes) &&
            (identical(other.usage, _this.usage) ||
                other.usage == _this.usage) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.userID, _this.userID) ||
                other.userID == _this.userID));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as Equipment;
    return Object.hash(
        runtimeType,
        _this.id,
        _this.createdAt,
        _this.updatedAt,
        _this.active,
        const DeepCollectionEquality().hash(_this.defaultFor),
        _this.description,
        _this.notes,
        _this.usage,
        _this.name,
        _this.userID);
  }

  @override
  String toString() {
    final _this = this as Equipment;
    return 'Equipment(id: ${_this.id}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, active: ${_this.active}, defaultFor: ${_this.defaultFor}, description: ${_this.description}, notes: ${_this.notes}, usage: ${_this.usage}, name: ${_this.name}, userID: ${_this.userID})';
  }
}

/// @nodoc
abstract mixin class $EquipmentCopyWith<$Res> {
  factory $EquipmentCopyWith(Equipment value, $Res Function(Equipment) _then) =
      _$EquipmentCopyWithImpl;
  @useResult
  $Res call(
      {int? id,
      String? createdAt,
      String? updatedAt,
      bool active,
      @JsonKey(name: 'default_for') List<String> defaultFor,
      String description,
      String notes,
      EquipmentUsageStats? usage,
      String name,
      int userID});

  $EquipmentUsageStatsCopyWith<$Res>? get usage;
}

/// @nodoc
class _$EquipmentCopyWithImpl<$Res> implements $EquipmentCopyWith<$Res> {
  _$EquipmentCopyWithImpl(this._self, this._then);

  final Equipment _self;
  final $Res Function(Equipment) _then;

  /// Create a copy of Equipment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? active = null,
    Object? defaultFor = null,
    Object? description = null,
    Object? notes = null,
    Object? usage = freezed,
    Object? name = null,
    Object? userID = null,
  }) {
    return _then(Equipment(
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
      defaultFor: null == defaultFor
          ? _self.defaultFor
          : defaultFor // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      notes: null == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
      usage: freezed == usage
          ? _self.usage
          : usage // ignore: cast_nullable_to_non_nullable
              as EquipmentUsageStats?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      userID: null == userID
          ? _self.userID
          : userID // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of Equipment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EquipmentUsageStatsCopyWith<$Res>? get usage {
    if (_self.usage == null) {
      return null;
    }

    return $EquipmentUsageStatsCopyWith<$Res>(_self.usage!, (value) {
      return _then(_self.copyWith(usage: value));
    });
  }
}

/// Adds pattern-matching-related methods to [Equipment].
extension EquipmentPatterns on Equipment {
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
    TResult Function(_Equipment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Equipment() when $default != null:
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
    TResult Function(_Equipment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Equipment():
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
    TResult? Function(_Equipment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Equipment() when $default != null:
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
            @JsonKey(name: 'default_for') List<String> defaultFor,
            String description,
            String notes,
            EquipmentUsageStats? usage,
            String name,
            int userID)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Equipment() when $default != null:
        return $default(
            _that.id,
            _that.createdAt,
            _that.updatedAt,
            _that.active,
            _that.defaultFor,
            _that.description,
            _that.notes,
            _that.usage,
            _that.name,
            _that.userID);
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
            @JsonKey(name: 'default_for') List<String> defaultFor,
            String description,
            String notes,
            EquipmentUsageStats? usage,
            String name,
            int userID)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Equipment():
        return $default(
            _that.id,
            _that.createdAt,
            _that.updatedAt,
            _that.active,
            _that.defaultFor,
            _that.description,
            _that.notes,
            _that.usage,
            _that.name,
            _that.userID);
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
            @JsonKey(name: 'default_for') List<String> defaultFor,
            String description,
            String notes,
            EquipmentUsageStats? usage,
            String name,
            int userID)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Equipment() when $default != null:
        return $default(
            _that.id,
            _that.createdAt,
            _that.updatedAt,
            _that.active,
            _that.defaultFor,
            _that.description,
            _that.notes,
            _that.usage,
            _that.name,
            _that.userID);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Equipment implements Equipment {
  const _Equipment(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.active = true,
      @JsonKey(name: 'default_for') List<String> defaultFor = const [],
      this.description = '',
      this.notes = '',
      this.usage,
      required this.name,
      this.userID = 0})
      : _defaultFor = defaultFor;
  factory _Equipment.fromJson(Map<String, dynamic> json) =>
      _$EquipmentFromJson(json);

  @override
  final int? id;
  @override
  final String? createdAt;
  @override
  final String? updatedAt;
  @override
  @JsonKey()
  final bool active;
  final List<String> _defaultFor;
  @override
  @JsonKey(name: 'default_for')
  List<String> get defaultFor {
    if (_defaultFor is EqualUnmodifiableListView) return _defaultFor;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_defaultFor);
  }

  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String notes;
  @override
  final EquipmentUsageStats? usage;
  @override
  final String name;
  @override
  @JsonKey()
  final int userID;

  /// Create a copy of Equipment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EquipmentCopyWith<_Equipment> get copyWith =>
      __$EquipmentCopyWithImpl<_Equipment>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EquipmentToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Equipment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.active, active) || other.active == active) &&
            const DeepCollectionEquality()
                .equals(other.defaultFor, _defaultFor) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.usage, usage) || other.usage == usage) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.userID, userID) || other.userID == userID));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
        runtimeType,
        id,
        createdAt,
        updatedAt,
        active,
        const DeepCollectionEquality().hash(_defaultFor),
        description,
        notes,
        usage,
        name,
        userID);
  }

  @override
  String toString() {
    return 'Equipment(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, active: $active, defaultFor: $defaultFor, description: $description, notes: $notes, usage: $usage, name: $name, userID: $userID)';
  }
}

/// @nodoc
abstract mixin class _$EquipmentCopyWith<$Res>
    implements $EquipmentCopyWith<$Res> {
  factory _$EquipmentCopyWith(
          _Equipment value, $Res Function(_Equipment) _then) =
      __$EquipmentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int? id,
      String? createdAt,
      String? updatedAt,
      bool active,
      @JsonKey(name: 'default_for') List<String> defaultFor,
      String description,
      String notes,
      EquipmentUsageStats? usage,
      String name,
      int userID});

  @override
  $EquipmentUsageStatsCopyWith<$Res>? get usage;
}

/// @nodoc
class __$EquipmentCopyWithImpl<$Res> implements _$EquipmentCopyWith<$Res> {
  __$EquipmentCopyWithImpl(this._self, this._then);

  final _Equipment _self;
  final $Res Function(_Equipment) _then;

  /// Create a copy of Equipment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? active = null,
    Object? defaultFor = null,
    Object? description = null,
    Object? notes = null,
    Object? usage = freezed,
    Object? name = null,
    Object? userID = null,
  }) {
    return _then(_Equipment(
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
      defaultFor: null == defaultFor
          ? _self._defaultFor
          : defaultFor // ignore: cast_nullable_to_non_nullable
              as List<String>,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      notes: null == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String,
      usage: freezed == usage
          ? _self.usage
          : usage // ignore: cast_nullable_to_non_nullable
              as EquipmentUsageStats?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      userID: null == userID
          ? _self.userID
          : userID // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of Equipment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EquipmentUsageStatsCopyWith<$Res>? get usage {
    if (_self.usage == null) {
      return null;
    }

    return $EquipmentUsageStatsCopyWith<$Res>(_self.usage!, (value) {
      return _then(_self.copyWith(usage: value));
    });
  }
}

// dart format on

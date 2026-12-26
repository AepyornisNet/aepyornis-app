// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_insights.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PeriodSummary _$PeriodSummaryFromJson(Map<String, dynamic> json) =>
    _PeriodSummary(
      workouts: (json['workouts'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
      up: (json['up'] as num?)?.toDouble() ?? 0.0,
      activeDays: (json['active_days'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$PeriodSummaryToJson(_PeriodSummary instance) =>
    <String, dynamic>{
      'workouts': instance.workouts,
      'distance': instance.distance,
      'duration_seconds': instance.durationSeconds,
      'up': instance.up,
      'active_days': instance.activeDays,
    };

_DailyActivityPoint _$DailyActivityPointFromJson(Map<String, dynamic> json) =>
    _DailyActivityPoint(
      date: json['date'] as String,
      workouts: (json['workouts'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
      up: (json['up'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$DailyActivityPointToJson(_DailyActivityPoint instance) =>
    <String, dynamic>{
      'date': instance.date,
      'workouts': instance.workouts,
      'distance': instance.distance,
      'duration_seconds': instance.durationSeconds,
      'up': instance.up,
    };

_WeekdaySummary _$WeekdaySummaryFromJson(Map<String, dynamic> json) =>
    _WeekdaySummary(
      weekday: (json['weekday'] as num).toInt(),
      workouts: (json['workouts'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
      up: (json['up'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$WeekdaySummaryToJson(_WeekdaySummary instance) =>
    <String, dynamic>{
      'weekday': instance.weekday,
      'workouts': instance.workouts,
      'distance': instance.distance,
      'duration_seconds': instance.durationSeconds,
      'up': instance.up,
    };

_YearlyMonthPoint _$YearlyMonthPointFromJson(Map<String, dynamic> json) =>
    _YearlyMonthPoint(
      month: (json['month'] as num).toInt(),
      workouts: (json['workouts'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
      up: (json['up'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$YearlyMonthPointToJson(_YearlyMonthPoint instance) =>
    <String, dynamic>{
      'month': instance.month,
      'workouts': instance.workouts,
      'distance': instance.distance,
      'duration_seconds': instance.durationSeconds,
      'up': instance.up,
    };

_YearlyComparisonSeries _$YearlyComparisonSeriesFromJson(
        Map<String, dynamic> json) =>
    _YearlyComparisonSeries(
      year: (json['year'] as num).toInt(),
      months: (json['months'] as List<dynamic>?)
              ?.map((e) => YearlyMonthPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$YearlyComparisonSeriesToJson(
        _YearlyComparisonSeries instance) =>
    <String, dynamic>{
      'year': instance.year,
      'months': instance.months,
    };

_ActiveEquipmentUsage _$ActiveEquipmentUsageFromJson(
        Map<String, dynamic> json) =>
    _ActiveEquipmentUsage(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      workouts: (json['workouts'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      durationSeconds: (json['duration_seconds'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$ActiveEquipmentUsageToJson(
        _ActiveEquipmentUsage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'workouts': instance.workouts,
      'distance': instance.distance,
      'duration_seconds': instance.durationSeconds,
    };

_StatisticsInsights _$StatisticsInsightsFromJson(Map<String, dynamic> json) =>
    _StatisticsInsights(
      current: PeriodSummary.fromJson(json['current'] as Map<String, dynamic>),
      previous: json['previous'] == null
          ? null
          : PeriodSummary.fromJson(json['previous'] as Map<String, dynamic>),
      currentStreakDays: (json['current_streak_days'] as num?)?.toInt() ?? 0,
      longestStreakDays: (json['longest_streak_days'] as num?)?.toInt() ?? 0,
      dailyActivity: (json['daily_activity'] as List<dynamic>?)
              ?.map(
                  (e) => DailyActivityPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      weekdayTotals: (json['weekday_totals'] as List<dynamic>?)
              ?.map((e) => WeekdaySummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      yearlyComparison: (json['yearly_comparison'] as List<dynamic>?)
              ?.map((e) =>
                  YearlyComparisonSeries.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      activeEquipment: (json['active_equipment'] as List<dynamic>?)
              ?.map((e) =>
                  ActiveEquipmentUsage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$StatisticsInsightsToJson(_StatisticsInsights instance) =>
    <String, dynamic>{
      'current': instance.current,
      'previous': instance.previous,
      'current_streak_days': instance.currentStreakDays,
      'longest_streak_days': instance.longestStreakDays,
      'daily_activity': instance.dailyActivity,
      'weekday_totals': instance.weekdayTotals,
      'yearly_comparison': instance.yearlyComparison,
      'active_equipment': instance.activeEquipment,
    };

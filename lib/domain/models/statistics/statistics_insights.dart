import 'package:freezed_annotation/freezed_annotation.dart';

part 'statistics_insights.freezed.dart';
part 'statistics_insights.g.dart';

@freezed
abstract class PeriodSummary with _$PeriodSummary {
  const factory PeriodSummary({
    @Default(0) int workouts,
    @Default(0.0) double distance,
    @JsonKey(name: 'duration_seconds') @Default(0.0) double durationSeconds,
    @Default(0.0) double up,
    @JsonKey(name: 'active_days') @Default(0) int activeDays,
  }) = _PeriodSummary;

  factory PeriodSummary.fromJson(Map<String, dynamic> json) =>
      _$PeriodSummaryFromJson(json);
}

@freezed
abstract class DailyActivityPoint with _$DailyActivityPoint {
  const factory DailyActivityPoint({
    required String date,
    @Default(0) int workouts,
    @Default(0.0) double distance,
    @JsonKey(name: 'duration_seconds') @Default(0.0) double durationSeconds,
    @Default(0.0) double up,
  }) = _DailyActivityPoint;

  factory DailyActivityPoint.fromJson(Map<String, dynamic> json) =>
      _$DailyActivityPointFromJson(json);
}

@freezed
abstract class WeekdaySummary with _$WeekdaySummary {
  const factory WeekdaySummary({
    required int weekday,
    @Default(0) int workouts,
    @Default(0.0) double distance,
    @JsonKey(name: 'duration_seconds') @Default(0.0) double durationSeconds,
    @Default(0.0) double up,
  }) = _WeekdaySummary;

  factory WeekdaySummary.fromJson(Map<String, dynamic> json) =>
      _$WeekdaySummaryFromJson(json);
}

@freezed
abstract class YearlyMonthPoint with _$YearlyMonthPoint {
  const factory YearlyMonthPoint({
    required int month,
    @Default(0) int workouts,
    @Default(0.0) double distance,
    @JsonKey(name: 'duration_seconds') @Default(0.0) double durationSeconds,
    @Default(0.0) double up,
  }) = _YearlyMonthPoint;

  factory YearlyMonthPoint.fromJson(Map<String, dynamic> json) =>
      _$YearlyMonthPointFromJson(json);
}

@freezed
abstract class YearlyComparisonSeries with _$YearlyComparisonSeries {
  const factory YearlyComparisonSeries({
    required int year,
    @Default([]) List<YearlyMonthPoint> months,
  }) = _YearlyComparisonSeries;

  factory YearlyComparisonSeries.fromJson(Map<String, dynamic> json) =>
      _$YearlyComparisonSeriesFromJson(json);
}

@freezed
abstract class ActiveEquipmentUsage with _$ActiveEquipmentUsage {
  const factory ActiveEquipmentUsage({
    required int id,
    @Default('') String name,
    @Default(0) int workouts,
    @Default(0.0) double distance,
    @JsonKey(name: 'duration_seconds') @Default(0.0) double durationSeconds,
  }) = _ActiveEquipmentUsage;

  factory ActiveEquipmentUsage.fromJson(Map<String, dynamic> json) =>
      _$ActiveEquipmentUsageFromJson(json);
}

@freezed
abstract class StatisticsInsights with _$StatisticsInsights {
  const factory StatisticsInsights({
    required PeriodSummary current,
    PeriodSummary? previous,
    @JsonKey(name: 'current_streak_days') @Default(0) int currentStreakDays,
    @JsonKey(name: 'longest_streak_days') @Default(0) int longestStreakDays,
    @JsonKey(name: 'daily_activity')
    @Default([])
    List<DailyActivityPoint> dailyActivity,
    @JsonKey(name: 'weekday_totals')
    @Default([])
    List<WeekdaySummary> weekdayTotals,
    @JsonKey(name: 'yearly_comparison')
    @Default([])
    List<YearlyComparisonSeries> yearlyComparison,
    @JsonKey(name: 'active_equipment')
    @Default([])
    List<ActiveEquipmentUsage> activeEquipment,
  }) = _StatisticsInsights;

  factory StatisticsInsights.fromJson(Map<String, dynamic> json) =>
      _$StatisticsInsightsFromJson(json);
}

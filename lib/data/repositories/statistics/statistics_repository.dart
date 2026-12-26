import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/domain/models/statistics/heatmap_track.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/statistics/totals.dart';

abstract class StatisticsRepository {
  Future<Result<StatisticsResponse>> getStatistics({
    String? since,
    String? per,
    String? workoutType,
  });

  Future<Result<StatisticsInsights>> getStatisticsInsights({
    String? since,
    String? workoutType,
  });

  Future<Result<List<HeatmapTrack>>> getWorkoutTracks({
    String? type,
    String? subType,
    String? since,
    bool includeIndoor = false,
  });

  Future<Result<List<Totals>>> getTotals({
    String? handle,
  });

  Future<Result<List<WorkoutRecord>>> getRecords({
    String? handle,
  });

  Future<Result<List<DistanceRecordEntry>>> getDistanceRecordRanking({
    required String workoutType,
    required String label,
    int page = 1,
    int perPage = 20,
  });
}

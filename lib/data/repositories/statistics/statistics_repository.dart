import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/statistics/totals.dart';

abstract class StatisticsRepository {
  Future<Result<StatisticsResponse>> getStatistics({
    String? since,
    String? per,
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

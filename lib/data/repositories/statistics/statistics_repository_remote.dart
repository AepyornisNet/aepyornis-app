import 'package:result_dart/result_dart.dart';
import 'package:aepyornis_app/data/repositories/statistics/statistics_repository.dart';
import 'package:aepyornis_app/data/services/api/api_client.dart';
import 'package:aepyornis_app/domain/models/statistics/heatmap_track.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';
import 'package:aepyornis_app/domain/models/statistics/totals.dart';

class StatisticsRepositoryRemote implements StatisticsRepository {
  StatisticsRepositoryRemote({
    required ApiClient apiClient,
  }) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<Result<StatisticsResponse>> getStatistics({
    String? since,
    String? per,
    String? workoutType,
  }) {
    return _apiClient.getStatistics(
      since: since,
      per: per,
      workoutType: workoutType,
    );
  }

  @override
  Future<Result<StatisticsInsights>> getStatisticsInsights({
    String? since,
    String? workoutType,
  }) {
    return _apiClient.getStatisticsInsights(
      since: since,
      workoutType: workoutType,
    );
  }

  @override
  Future<Result<List<HeatmapTrack>>> getWorkoutTracks({
    String? type,
    String? subType,
    String? since,
    bool includeIndoor = false,
  }) {
    return _apiClient.getWorkoutTracks(
      type: type,
      subType: subType,
      since: since,
      includeIndoor: includeIndoor,
    );
  }

  @override
  Future<Result<List<Totals>>> getTotals({
    String? handle,
  }) {
    return _apiClient.getTotals(handle: handle);
  }

  @override
  Future<Result<List<WorkoutRecord>>> getRecords({
    String? handle,
  }) {
    return _apiClient.getRecords(handle: handle);
  }

  @override
  Future<Result<List<DistanceRecordEntry>>> getDistanceRecordRanking({
    required String workoutType,
    required String label,
    int page = 1,
    int perPage = 20,
  }) {
    return _apiClient.getDistanceRecordRanking(
      workoutType: workoutType,
      label: label,
      page: page,
      perPage: perPage,
    );
  }
}

import 'package:flutter/foundation.dart';
import 'package:aepyornis_app/data/repositories/measurement/measurement_repository.dart';
import 'package:aepyornis_app/data/repositories/statistics/statistics_repository.dart';
import 'package:aepyornis_app/domain/models/measurement/measurement.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_insights.dart';
import 'package:aepyornis_app/domain/models/statistics/statistics_response.dart';

class StatisticOverviewViewModel extends ChangeNotifier {
  StatisticOverviewViewModel({
    required StatisticsRepository statisticsRepository,
    MeasurementRepository? measurementRepository,
  })  : _statisticsRepository = statisticsRepository,
        _measurementRepository = measurementRepository;

  final StatisticsRepository _statisticsRepository;
  final MeasurementRepository? _measurementRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  StatisticsResponse? _statistics;
  StatisticsResponse? get statistics => _statistics;

  StatisticsInsights? _insights;
  StatisticsInsights? get insights => _insights;

  List<Measurement> _measurements = const [];
  List<Measurement> get measurements => _measurements;

  List<WorkoutRecord> _records = [];
  List<WorkoutRecord> get records => _records;

  final Set<String> _knownWorkoutTypes = {'all'};
  List<String> get availableWorkoutTypes => _knownWorkoutTypes.toList();

  String _since = '1 year';
  String get since => _since;

  String _per = 'auto';
  String get per => _per;

  String _workoutType = 'all';
  String get workoutType => _workoutType;

  String _selectedVolumeMetric = 'duration_seconds';
  String get selectedVolumeMetric => _selectedVolumeMetric;

  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  int _requestSeq = 0;

  /// Resolves `'auto'` into concrete aggregation buckets matching the web app.
  String get resolvedPer => resolvePer(_per, _since);

  static String resolvePer(String per, String since) {
    if (per != 'auto') return per;
    switch (since) {
      case '7 days':
      case '30 days':
      case '1 month':
        return 'day';
      case '3 months':
      case '6 months':
      case 'ytd':
        return 'week';
      case '5 years':
      case '10 years':
      case 'forever':
        return 'year';
      default:
        return 'month';
    }
  }

  void setSelectedTab(int index) {
    if (index != _selectedTabIndex) {
      _selectedTabIndex = index;
      notifyListeners();
    }
  }

  void setSelectedVolumeMetric(String metric) {
    if (metric != _selectedVolumeMetric) {
      _selectedVolumeMetric = metric;
      notifyListeners();
    }
  }

  void setWorkoutType(String type) {
    if (type != _workoutType) {
      _workoutType = type;
      notifyListeners();
      loadStatisticsAndInsights();
    }
  }

  void setFilter({String? since, String? per}) {
    var changed = false;
    if (since != null && since != _since) {
      _since = since;
      changed = true;
    }
    if (per != null && per != _per) {
      _per = per;
      changed = true;
    }
    if (changed) {
      notifyListeners();
      loadStatisticsAndInsights();
    }
  }

  Future<void> loadData() async {
    await Future.wait([
      loadStatisticsAndInsights(),
      loadRecords(),
      loadMeasurements(),
    ]);
  }

  Future<void> loadStatistics() => loadStatisticsAndInsights();

  Future<void> loadStatisticsAndInsights() async {
    final seq = ++_requestSeq;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final typeArg = _workoutType == 'all' ? null : _workoutType;
    final statsFuture = _statisticsRepository.getStatistics(
      since: _since,
      per: resolvedPer,
      workoutType: typeArg,
    );
    final insightsFuture = _statisticsRepository.getStatisticsInsights(
      since: _since,
      workoutType: typeArg,
    );

    final statsResult = await statsFuture;
    final insightsResult = await insightsFuture;

    if (seq != _requestSeq) return;

    statsResult.fold(
      (data) {
        _statistics = data;
        if (data.buckets != null) {
          _knownWorkoutTypes.addAll(data.buckets!.keys);
        }
      },
      (error) {
        _errorMessage = error.toString();
      },
    );

    insightsResult.fold(
      (insightsData) {
        _insights = insightsData;
      },
      (_) {
        // Keep previous insights or null if endpoint unavailable on older server
      },
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadRecords() async {
    final result = await _statisticsRepository.getRecords();

    result.fold(
      (recordsData) {
        _records = recordsData;
        for (final r in recordsData) {
          if (r.workoutType != null && r.workoutType!.isNotEmpty) {
            _knownWorkoutTypes.add(r.workoutType!);
          }
        }
        notifyListeners();
      },
      (_) {},
    );
  }

  Future<void> loadMeasurements() async {
    final repo = _measurementRepository;
    if (repo == null) return;
    await repo.updateMeasurements();
    final res = await repo.getMeasurementsBetween();
    res.fold(
      (list) {
        _measurements = list;
        notifyListeners();
      },
      (_) {},
    );
  }
}

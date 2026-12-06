import 'package:aepyornis_app/data/repositories/auth/auth_repository.dart';
import 'package:aepyornis_app/domain/models/workout_type/workout_type_generated.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

const double _metersPerSecondToKmh = 3.6;
const double _metersPerSecondToMph = 2.23694;
const double _metersPerMile = 1609.344;

/// Normalizes stored user preferred speed units (`kmh`, `km/h`, `mph`, null)
/// into either `'km/h'` or `'mph'`.
String normalizeSpeedUnit(String? speedUnit) {
  return speedUnit == 'mph' ? 'mph' : 'km/h';
}

/// Returns `true` when [workoutType] displays pace (`/km`, `/mi`) instead of
/// speed (`km/h`, `mph`), matching `workout-types.yaml`.
bool isPaceWorkoutType(String? workoutType) {
  if (workoutType == null || workoutType.isEmpty) return false;
  return getWorkoutTypeConfig(workoutType)?.pace ?? false;
}

/// Reads the logged-in user's preferred speed unit from [AuthRepository],
/// falling back to `'km/h'` if unavailable.
String preferredSpeedUnit(BuildContext context, {bool listen = true}) {
  try {
    final authRepo = Provider.of<AuthRepository>(context, listen: listen);
    return normalizeSpeedUnit(
      authRepo.currentUser?.profile?.preferredUnits?.speed,
    );
  } on ProviderNotFoundException {
    return 'km/h';
  }
}

/// Converts a speed in m/s into either pace (minutes per km/mi) or speed
/// (`km/h` or `mph`) depending on [workoutType] and [speedUnit].
double convertSpeedOrPace(
  double metersPerSecond, {
  String? workoutType,
  String? speedUnit,
}) {
  if (metersPerSecond <= 0 || !metersPerSecond.isFinite) return 0.0;
  final unit = normalizeSpeedUnit(speedUnit);
  if (isPaceWorkoutType(workoutType)) {
    final metersPerMinute = metersPerSecond * 60.0;
    return unit == 'mph'
        ? _metersPerMile / metersPerMinute
        : 1000.0 / metersPerMinute;
  }
  return unit == 'mph'
      ? metersPerSecond * _metersPerSecondToMph
      : metersPerSecond * _metersPerSecondToKmh;
}

/// Formats an already-converted pace value in minutes per km/mi into `M:SS /km`
/// or `M:SS /mi`.
String formatPace(double paceMinutesPerUnit, {String? speedUnit}) {
  final paceUnit = normalizeSpeedUnit(speedUnit) == 'mph' ? 'mi' : 'km';
  if (paceMinutesPerUnit <= 0 || !paceMinutesPerUnit.isFinite) {
    return '0:00 /$paceUnit';
  }
  var minutes = paceMinutesPerUnit.floor();
  var seconds = ((paceMinutesPerUnit - minutes) * 60).round();
  if (seconds == 60) {
    minutes += 1;
    seconds = 0;
  }
  return '$minutes:${seconds.toString().padLeft(2, '0')} /$paceUnit';
}

/// Formats [metersPerSecond] as pace (`M:SS /km` or `M:SS /mi`) for pace-based
/// workout types, or speed (`<val> km/h` or `<val> mph`) otherwise.
String formatSpeedOrPace(
  double? metersPerSecond, {
  String? workoutType,
  String? speedUnit,
  int decimals = 2,
}) {
  if (metersPerSecond == null) return '-';
  final unit = normalizeSpeedUnit(speedUnit);
  final converted = convertSpeedOrPace(
    metersPerSecond,
    workoutType: workoutType,
    speedUnit: unit,
  );
  if (isPaceWorkoutType(workoutType)) {
    return formatPace(converted, speedUnit: unit);
  }
  return '${converted.toStringAsFixed(decimals)} $unit';
}

/// Returns the display unit suffix (`/km`, `/mi`, `km/h`, or `mph`) for
/// [workoutType] and [speedUnit].
String speedOrPaceUnitLabel({String? workoutType, String? speedUnit}) {
  final unit = normalizeSpeedUnit(speedUnit);
  if (isPaceWorkoutType(workoutType)) {
    return unit == 'mph' ? '/mi' : '/km';
  }
  return unit;
}

String formatWorkoutDuration(int totalSeconds) {
  if (totalSeconds <= 0) return '0s';
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;

  if (hours > 0) {
    if (minutes > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${hours}h';
  }
  if (minutes > 0) {
    if (seconds > 0) {
      return '${minutes}m ${seconds}s';
    }
    return '${minutes}m';
  }
  return '${seconds}s';
}

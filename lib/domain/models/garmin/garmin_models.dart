class GarminActivity {
  const GarminActivity({
    required this.activityId,
    required this.activityName,
    required this.activityTypeKey,
    required this.startTime,
    required this.durationSeconds,
    this.distanceMeters,
    this.calories,
  });

  final int activityId;
  final String activityName;
  final String activityTypeKey;
  final DateTime startTime;
  final double durationSeconds;
  final double? distanceMeters;
  final double? calories;

  Duration get duration => Duration(seconds: durationSeconds.round());

  factory GarminActivity.fromJson(Map<String, dynamic> json) {
    final activityId = (json['activityId'] as num?)?.toInt() ?? 0;
    final activityName = (json['activityName'] as String?)?.trim();
    final typeMap = json['activityType'];
    final typeKey = typeMap is Map<String, dynamic>
        ? (typeMap['typeKey'] as String?) ?? 'other'
        : 'other';

    final rawStart = (json['startTimeGMT'] as String?) ??
        (json['startTimeLocal'] as String?) ??
        '';
    final parsedStart = _parseGarminTimestamp(
      rawStart,
      isGmt: json['startTimeGMT'] != null,
    );

    final durationSeconds = (json['duration'] as num?)?.toDouble() ?? 0.0;
    final distanceMeters = (json['distance'] as num?)?.toDouble();
    final calories = (json['calories'] as num?)?.toDouble();

    return GarminActivity(
      activityId: activityId,
      activityName: (activityName != null && activityName.isNotEmpty)
          ? activityName
          : _formatTypeKey(typeKey),
      activityTypeKey: typeKey,
      startTime: parsedStart,
      durationSeconds: durationSeconds,
      distanceMeters: distanceMeters,
      calories: calories,
    );
  }

  static DateTime _parseGarminTimestamp(String raw, {required bool isGmt}) {
    if (raw.isEmpty) {
      return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
    }
    final normalized = raw.contains('T') ? raw : raw.replaceFirst(' ', 'T');
    final withZone =
        isGmt && !normalized.endsWith('Z') ? '${normalized}Z' : normalized;
    return DateTime.tryParse(withZone) ??
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
  }

  static String _formatTypeKey(String key) {
    if (key.isEmpty) return 'Workout';
    return key
        .split('_')
        .where((part) => part.isNotEmpty)
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }
}

class GarminDailySummary {
  const GarminDailySummary({
    required this.date,
    this.steps,
    this.restingHeartRate,
  });

  final String date;
  final int? steps;
  final int? restingHeartRate;
}

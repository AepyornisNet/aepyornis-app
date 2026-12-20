class Totals {
  const Totals({
    required this.workoutType,
    this.workouts = 0,
    this.distance = 0,
    this.duration = 0,
    this.up = 0,
    this.down = 0,
  });

  final String workoutType;
  final int workouts;
  final double distance;
  final int duration;
  final double up;
  final double down;

  factory Totals.fromJson(Map<String, dynamic> json) {
    return Totals(
      workoutType: (json['workout_type'] as String?) ?? '',
      workouts: (json['workouts'] as num?)?.toInt() ?? 0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0,
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      up: (json['up'] as num?)?.toDouble() ?? 0,
      down: (json['down'] as num?)?.toDouble() ?? 0,
    );
  }
}

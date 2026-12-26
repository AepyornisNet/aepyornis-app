import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aepyornis_app/domain/models/workout/workout.dart';
import 'package:aepyornis_app/l10n/app_localizations.dart';
import 'package:aepyornis_app/ui/workout/detail/widgets/workout_planned_widget.dart';

void main() {
  group('Planned Workouts', () {
    final sampleWorkoutJson = {
      'id': 55,
      'name': 'Threshold Intervals',
      'date': '2026-12-25T10:00:00Z',
      'type': 'cycling',
      'planned_workout': {
        'name': '3x10m Sweet Spot',
        'description': 'Controlled tempo intervals',
        'ftp': 260,
        'max_heart_rate': 188,
        'compliance': {
          'in_target_percent': 84.5,
          'below_target_percent': 10.0,
          'above_target_percent': 5.5,
          'total_targeted_duration': 1800.0,
          'targeted_steps_count': 3,
          'completed_steps_count': 3,
        },
        'steps': [
          {
            'index': 1,
            'step_index': 0,
            'name': 'Warmup',
            'intensity': 'warmup',
            'duration_type': 'time',
            'planned_duration': 600.0,
            'actual_duration': 605.0,
            'actual_distance': 4500.0,
            'status': 'open',
          },
          {
            'index': 2,
            'step_index': 1,
            'name': 'Interval 1',
            'intensity': 'active',
            'duration_type': 'time',
            'planned_duration': 600.0,
            'actual_duration': 600.0,
            'actual_average': 235.0,
            'start_index': 10,
            'end_index': 200,
            'status': 'in_target',
            'in_target_percent': 88.0,
            'below_target_percent': 7.0,
            'above_target_percent': 5.0,
            'target': {
              'type': 'power',
              'unit': 'percent_ftp',
              'low': 88.0,
              'high': 94.0,
              'resolved_low': 229.0,
              'resolved_high': 244.0,
              'resolved_unit': 'watts',
            },
          },
        ],
      },
    };

    test('Workout.fromJson deserializes planned_workout and steps', () {
      final workout = Workout.fromJson(sampleWorkoutJson);

      expect(workout.hasPlannedWorkout, isTrue);
      final pw = workout.plannedWorkout!;
      expect(pw.name, '3x10m Sweet Spot');
      expect(pw.ftp, 260);
      expect(pw.compliance?.inTargetPercent, 84.5);
      expect(pw.steps.length, 2);
      expect(pw.steps[1].target?.resolvedLow, 229.0);
      expect(pw.steps[1].target?.resolvedHigh, 244.0);
      expect(pw.steps[1].status, 'in_target');
    });

    testWidgets('WorkoutPlannedWidget renders compliance and step targets',
        (tester) async {
      final workout = Workout.fromJson(sampleWorkoutJson);

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: Scaffold(
            body: WorkoutPlannedWidget(
              plannedWorkout: workout.plannedWorkout!,
              workoutType: workout.type.value,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('3x10m Sweet Spot'), findsOneWidget);
      expect(find.text('FTP 260 W'), findsOneWidget);
      expect(find.text('85%'), findsOneWidget);
      expect(find.text('Interval 1'), findsOneWidget);
      expect(find.text('229-244 W (88-94 % FTP)'), findsOneWidget);
      expect(find.text('235 W'), findsOneWidget);
    });
  });
}

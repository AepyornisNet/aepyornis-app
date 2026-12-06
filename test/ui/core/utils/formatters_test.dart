import 'package:aepyornis_app/ui/core/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('normalizeSpeedUnit', () {
    test('normalizes kmh and null/empty to km/h', () {
      expect(normalizeSpeedUnit(null), 'km/h');
      expect(normalizeSpeedUnit(''), 'km/h');
      expect(normalizeSpeedUnit('kmh'), 'km/h');
      expect(normalizeSpeedUnit('km/h'), 'km/h');
    });

    test('preserves mph', () {
      expect(normalizeSpeedUnit('mph'), 'mph');
    });
  });

  group('isPaceWorkoutType', () {
    test('returns true for running', () {
      expect(isPaceWorkoutType('running'), isTrue);
    });

    test('returns false for cycling, other, and null', () {
      expect(isPaceWorkoutType('cycling'), isFalse);
      expect(isPaceWorkoutType('other'), isFalse);
      expect(isPaceWorkoutType(null), isFalse);
      expect(isPaceWorkoutType(''), isFalse);
    });
  });

  group('convertSpeedOrPace', () {
    test('converts non-pace speed from m/s to km/h and mph', () {
      expect(
        convertSpeedOrPace(10.0, workoutType: 'cycling', speedUnit: 'km/h'),
        closeTo(36.0, 0.001),
      );
      expect(
        convertSpeedOrPace(10.0, workoutType: 'cycling', speedUnit: 'mph'),
        closeTo(22.3694, 0.001),
      );
    });

    test('converts pace workout from m/s to min/km and min/mi', () {
      // 1000m / (3.3333 m/s * 60) = 5.0 min/km
      expect(
        convertSpeedOrPace(
          1000.0 / 300.0,
          workoutType: 'running',
          speedUnit: 'km/h',
        ),
        closeTo(5.0, 0.001),
      );
      // 1609.344m / (3.3333 m/s * 60) = 8.04672 min/mi
      expect(
        convertSpeedOrPace(
          1000.0 / 300.0,
          workoutType: 'running',
          speedUnit: 'mph',
        ),
        closeTo(8.04672, 0.001),
      );
    });

    test('returns 0 for zero or negative speeds', () {
      expect(convertSpeedOrPace(0, workoutType: 'running'), 0.0);
      expect(convertSpeedOrPace(-2, workoutType: 'cycling'), 0.0);
    });
  });

  group('formatPace', () {
    test('formats minutes and seconds with zero padding', () {
      expect(formatPace(5.0, speedUnit: 'km/h'), '5:00 /km');
      expect(formatPace(4.083333, speedUnit: 'km/h'), '4:05 /km');
      expect(formatPace(8.5, speedUnit: 'mph'), '8:30 /mi');
    });

    test('rolls over 60 rounded seconds to next minute', () {
      expect(formatPace(4.999, speedUnit: 'km/h'), '5:00 /km');
    });
  });

  group('formatSpeedOrPace', () {
    test('returns dash for null', () {
      expect(formatSpeedOrPace(null, workoutType: 'running'), '-');
    });

    test('formats running in pace and cycling in speed', () {
      // 10/3 m/s = 12 km/h = 5:00 /km
      expect(
        formatSpeedOrPace(
          1000.0 / 300.0,
          workoutType: 'running',
          speedUnit: 'km/h',
        ),
        '5:00 /km',
      );
      expect(
        formatSpeedOrPace(
          1000.0 / 300.0,
          workoutType: 'cycling',
          speedUnit: 'km/h',
        ),
        '12.00 km/h',
      );
      expect(
        formatSpeedOrPace(
          1000.0 / 300.0,
          workoutType: 'cycling',
          speedUnit: 'mph',
          decimals: 1,
        ),
        '7.5 mph',
      );
    });
  });

  group('speedOrPaceUnitLabel', () {
    test('returns pace or speed unit label', () {
      expect(
        speedOrPaceUnitLabel(workoutType: 'running', speedUnit: 'km/h'),
        '/km',
      );
      expect(
        speedOrPaceUnitLabel(workoutType: 'running', speedUnit: 'mph'),
        '/mi',
      );
      expect(
        speedOrPaceUnitLabel(workoutType: 'cycling', speedUnit: 'kmh'),
        'km/h',
      );
      expect(
        speedOrPaceUnitLabel(workoutType: 'cycling', speedUnit: 'mph'),
        'mph',
      );
    });
  });
}

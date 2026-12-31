import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/features/cycle/cycle_prediction.dart';
import 'package:lunora/shared/models/cycle.dart';

void main() {
  group('CyclePrediction.fromCycles', () {
    final today = DateTime(2026, 12, 31);

    test('returns null with fewer than two valid historical starts', () {
      expect(
        CyclePrediction.fromCycles(
          [Cycle(id: '1', startDate: '2026-12-01')],
          today: today,
        ),
        isNull,
      );
    });

    test('uses the median of recent intervals and creates a date window', () {
      final result = CyclePrediction.fromCycles(
        [
          Cycle(id: '1', startDate: '2026-01-01'),
          Cycle(id: '2', startDate: '2026-01-29'),
          Cycle(id: '3', startDate: '2026-03-02'),
        ],
        today: today,
      );

      expect(result, isNotNull);
      expect(result!.cycleLength, 30);
      expect(result.intervalCount, 2);
      expect(result.nextStart, DateTime(2026, 4, 1));
      expect(result.earliest, DateTime(2026, 3, 30));
      expect(result.latest, DateTime(2026, 4, 3));
      expect(result.confidence, 'steadier');
    });

    test('labels a single usable interval as early confidence', () {
      final result = CyclePrediction.fromCycles(
        [
          Cycle(id: '1', startDate: '2026-01-01'),
          Cycle(id: '2', startDate: '2026-01-29'),
        ],
        today: today,
      );

      expect(result, isNotNull);
      expect(result!.cycleLength, 28);
      expect(result.intervalCount, 1);
      expect(result.confidence, 'early');
      expect(result.earliest, DateTime(2026, 2, 19));
      expect(result.latest, DateTime(2026, 3, 5));
    });

    test('labels highly variable intervals as variable', () {
      final result = CyclePrediction.fromCycles(
        [
          Cycle(id: '1', startDate: '2026-01-01'),
          Cycle(id: '2', startDate: '2026-01-21'),
          Cycle(id: '3', startDate: '2026-03-02'),
        ],
        today: today,
      );

      expect(result, isNotNull);
      expect(result!.cycleLength, 30);
      expect(result.confidence, 'variable');
      expect(result.earliest, DateTime(2026, 3, 22));
      expect(result.latest, DateTime(2026, 4, 11));
    });

    test('ignores future, duplicate, malformed and implausible intervals', () {
      final result = CyclePrediction.fromCycles(
        [
          Cycle(id: '1', startDate: '2026-01-01'),
          Cycle(id: '2', startDate: '2026-01-05'),
          Cycle(id: '3', startDate: '2026-02-02'),
          Cycle(id: '4', startDate: 'not-a-date'),
          Cycle(id: '5', startDate: '2027-01-20'),
          Cycle(id: '6', startDate: '2026-02-02'),
        ],
        today: today,
      );

      expect(result, isNotNull);
      expect(result!.intervalCount, 1);
      expect(result.nextStart, DateTime(2026, 3, 2));
    });

    test('returns null when all intervals are outside supported bounds', () {
      final result = CyclePrediction.fromCycles(
        [
          Cycle(id: '1', startDate: '2025-01-01'),
          Cycle(id: '2', startDate: '2025-01-10'),
          Cycle(id: '3', startDate: '2027-01-20'),
        ],
        today: today,
      );

      expect(result, isNull);
    });

    test('uses no more than the six most recent intervals', () {
      final starts = <String>[
        '2026-01-01',
        '2026-01-29',
        '2026-02-26',
        '2026-03-26',
        '2026-04-23',
        '2026-05-21',
        '2026-06-18',
        '2026-07-16',
      ];
      final result = CyclePrediction.fromCycles(
        [
          for (var i = 0; i < starts.length; i++)
            Cycle(id: '$i', startDate: starts[i]),
        ],
        today: today,
      );

      expect(result, isNotNull);
      expect(result!.intervalCount, 6);
      expect(result.cycleLength, 28);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/features/cycle/cycle_stats.dart';
import 'package:lunora/shared/models/cycle.dart';

void main() {
  group('CycleStats.compute', () {
    test('returns an empty data stub when there are no cycle records', () {
      final result = CycleStats.compute(const []);

      expect(result, isNotNull);
      expect(result!.averageLength, 0);
      expect(result.completedCount, 0);
      expect(result.lastStart, isNull);
      expect(result.currentOngoing, isNull);
      expect(result.likelyWindow(), isNull);
    });

    test('returns a data stub for one cycle without an interval', () {
      final result = CycleStats.compute([
        Cycle(id: '1', startDate: '2026-01-01', endDate: '2026-01-05'),
      ]);

      expect(result, isNotNull);
      expect(result!.averageLength, 0);
      expect(result.completedCount, 0);
      expect(result.lastStart, DateTime(2026, 1, 1));
      expect(result.currentOngoing, isNull);
      expect(result.likelyWindow(), isNull);
    });

    test('calculates average, minimum, maximum and ongoing cycle', () {
      final ongoing = Cycle(id: '3', startDate: '2026-03-02');
      final result = CycleStats.compute([
        Cycle(id: '2', startDate: '2026-01-29', endDate: '2026-02-02'),
        ongoing,
        Cycle(id: '1', startDate: '2026-01-01', endDate: '2026-01-05'),
      ]);

      expect(result, isNotNull);
      expect(result!.averageLength, 30);
      expect(result.minLength, 28);
      expect(result.maxLength, 32);
      expect(result.completedCount, 2);
      expect(result.lastStart, DateTime(2026, 3, 2));
      expect(result.currentOngoing?.id, ongoing.id);
    });

    test('sorts input records before calculating intervals', () {
      final result = CycleStats.compute([
        Cycle(id: '3', startDate: '2026-03-02'),
        Cycle(id: '1', startDate: '2026-01-01', endDate: '2026-01-05'),
        Cycle(id: '2', startDate: '2026-01-29', endDate: '2026-02-02'),
      ]);

      expect(result, isNotNull);
      expect(result!.averageLength, 30);
      expect(result.lastStart, DateTime(2026, 3, 2));
    });

    test('ignores zero, negative and 365-day-or-longer intervals', () {
      final result = CycleStats.compute([
        Cycle(id: '1', startDate: '2025-01-01'),
        Cycle(id: '2', startDate: '2025-01-01'),
        Cycle(id: '3', startDate: '2026-01-01'),
        Cycle(id: '4', startDate: '2026-01-20'),
      ]);

      expect(result, isNotNull);
      expect(result!.completedCount, 1);
      expect(result.averageLength, 19);
      expect(result.minLength, 19);
      expect(result.maxLength, 19);
    });

    test(
      'builds a bounded likely window when at least two intervals exist',
      () {
        final result = CycleStats.compute([
          Cycle(id: '1', startDate: '2026-01-01', endDate: '2026-01-04'),
          Cycle(id: '2', startDate: '2026-01-29', endDate: '2026-02-02'),
          Cycle(id: '3', startDate: '2026-03-02'),
        ]);

        final window = result!.likelyWindow();
        expect(window, isNotNull);
        expect(window!.start, DateTime(2026, 3, 30));
        expect(window.end, DateTime(2026, 4, 3));
      },
    );

    test('clamps likely-window variance to the supported bounds', () {
      final result = CycleStats.compute([
        Cycle(id: '1', startDate: '2026-01-01'),
        Cycle(id: '2', startDate: '2026-01-21'),
        Cycle(id: '3', startDate: '2026-03-02'),
      ]);

      final window = result!.likelyWindow();
      expect(window, isNotNull);
      expect(window!.start, DateTime(2026, 3, 27));
      expect(window.end, DateTime(2026, 4, 6));
    });
  });
}

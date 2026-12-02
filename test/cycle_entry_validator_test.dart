import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/features/cycle/cycle_entry_validator.dart';
import 'package:lunora/shared/models/cycle.dart';

void main() {
  final today = DateTime(2026, 12, 2);

  group('CycleEntryValidator', () {
    test('accepts a non-overlapping historical period', () {
      final error = CycleEntryValidator.validate(
        existing: [
          Cycle(id: '1', startDate: '2026-10-01', endDate: '2026-10-05'),
        ],
        startDate: '2026-11-01',
        endDate: '2026-11-05',
        today: today,
      );
      expect(error, isNull);
    });

    test('rejects duplicate starts', () {
      final error = CycleEntryValidator.validate(
        existing: [
          Cycle(id: '1', startDate: '2026-11-01', endDate: '2026-11-05'),
        ],
        startDate: '2026-11-01',
        endDate: '2026-11-04',
        today: today,
      );
      expect(error, contains('overlaps'));
    });

    test('rejects overlapping ranges including shared boundary dates', () {
      final error = CycleEntryValidator.validate(
        existing: [
          Cycle(id: '1', startDate: '2026-11-01', endDate: '2026-11-05'),
        ],
        startDate: '2026-11-05',
        endDate: '2026-11-08',
        today: today,
      );
      expect(error, contains('overlaps'));
    });

    test('rejects an end date before its start date', () {
      final error = CycleEntryValidator.validate(
        existing: const [],
        startDate: '2026-11-05',
        endDate: '2026-11-04',
        today: today,
      );
      expect(error, contains('cannot be before'));
    });

    test('rejects future dates', () {
      final error = CycleEntryValidator.validate(
        existing: const [],
        startDate: '2026-12-03',
        today: today,
      );
      expect(error, contains('future'));
    });

    test('treats an ongoing period as occupied through today', () {
      final error = CycleEntryValidator.validate(
        existing: [
          Cycle(id: '1', startDate: '2026-11-20'),
        ],
        startDate: '2026-11-25',
        endDate: '2026-11-27',
        today: today,
      );
      expect(error, contains('overlaps'));
    });

    test('allows validating an existing cycle while editing its end', () {
      final error = CycleEntryValidator.validate(
        existing: [
          Cycle(id: '1', startDate: '2026-11-20'),
        ],
        startDate: '2026-11-20',
        endDate: '2026-11-24',
        today: today,
        excludeCycleId: '1',
      );
      expect(error, isNull);
    });

    test('rejects malformed existing records rather than risking overlap', () {
      final error = CycleEntryValidator.validate(
        existing: [
          Cycle(id: '1', startDate: 'not-a-date'),
        ],
        startDate: '2026-11-01',
        endDate: '2026-11-03',
        today: today,
      );
      expect(error, contains('invalid dates'));
    });
  });
}

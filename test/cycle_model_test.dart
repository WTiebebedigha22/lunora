import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/shared/models/cycle.dart';

void main() {
  group('Cycle', () {
    test('identifies an ongoing cycle', () {
      final cycle = Cycle(id: 'ongoing', startDate: '2026-12-01');

      expect(cycle.isOngoing, isTrue);
      expect(cycle.lengthDays, isNull);
    });

    test('identifies a completed cycle and calculates inclusive length', () {
      final cycle = Cycle(
        id: 'completed',
        startDate: '2026-12-01',
        endDate: '2026-12-05',
      );

      expect(cycle.isOngoing, isFalse);
      expect(cycle.lengthDays, 5);
    });

    test('contains no date before its start', () {
      final cycle = Cycle(id: 'period', startDate: '2026-12-10');

      expect(cycle.containsDate(DateTime(2026, 12, 9)), isFalse);
    });

    test('contains dates through the current day while ongoing', () {
      final today = DateTime.now();
      final start = DateTime(today.year, today.month, today.day);
      final cycle = Cycle(
        id: 'ongoing',
        startDate: _date(start.subtract(const Duration(days: 2))),
      );

      expect(cycle.containsDate(start), isTrue);
      expect(cycle.containsDate(start.add(const Duration(days: 1))), isFalse);
    });

    test('contains both endpoints of a completed period', () {
      final cycle = Cycle(
        id: 'completed',
        startDate: '2026-12-10',
        endDate: '2026-12-14',
      );

      expect(cycle.containsDate(DateTime(2026, 12, 10)), isTrue);
      expect(cycle.containsDate(DateTime(2026, 12, 14)), isTrue);
      expect(cycle.containsDate(DateTime(2026, 12, 15)), isFalse);
    });

    test('copies while preserving identity and creation time', () {
      final original = Cycle(
        id: 'period',
        startDate: '2026-12-01',
        flow: 'light',
        createdAt: 100,
        updatedAt: 200,
      );

      final copy = original.copyWith(
        endDate: '2026-12-05',
        flow: 'heavy',
        updatedAt: 300,
      );

      expect(copy.id, original.id);
      expect(copy.startDate, original.startDate);
      expect(copy.createdAt, 100);
      expect(copy.updatedAt, 300);
      expect(copy.endDate, '2026-12-05');
      expect(copy.flow, 'heavy');
      expect(original.endDate, isNull);
      expect(original.flow, 'light');
    });

    test('uses existing optional values when copy arguments are omitted', () {
      final original = Cycle(
        id: 'period',
        startDate: '2026-12-01',
        endDate: '2026-12-04',
        flow: 'medium',
        createdAt: 100,
        updatedAt: 200,
      );

      final copy = original.copyWith();

      expect(copy.endDate, original.endDate);
      expect(copy.flow, original.flow);
      expect(copy.createdAt, original.createdAt);
    });

    test('serializes all fields to a map', () {
      final cycle = Cycle(
        id: 'period',
        startDate: '2026-12-01',
        endDate: '2026-12-05',
        flow: 'heavy',
        createdAt: 100,
        updatedAt: 200,
      );

      expect(cycle.toMap(), {
        'id': 'period',
        'startDate': '2026-12-01',
        'endDate': '2026-12-05',
        'flow': 'heavy',
        'createdAt': 100,
        'updatedAt': 200,
      });
    });

    test('round-trips through map serialization', () {
      final original = Cycle(
        id: 'period',
        startDate: '2026-12-01',
        endDate: '2026-12-05',
        flow: 'medium',
        createdAt: 100,
        updatedAt: 200,
      );

      final restored = Cycle.fromMap(original.toMap());

      expect(restored.toMap(), original.toMap());
    });

    test('defaults missing timestamps when restoring legacy data', () {
      final restored = Cycle.fromMap({
        'id': 'legacy',
        'startDate': '2026-12-01',
      });

      expect(restored.createdAt, 0);
      expect(restored.updatedAt, 0);
      expect(restored.endDate, isNull);
      expect(restored.flow, isNull);
    });
  });
}

String _date(DateTime value) {
  final year = value.year.toString().padLeft(4, '0');
  final month = value.month.toString().padLeft(2, '0');
  final day = value.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

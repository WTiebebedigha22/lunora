import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/features/cycle/cycle_entry_validator.dart';
import 'package:lunora/shared/models/cycle.dart';

void main() {
  final today = DateTime(2026, 12, 31);

  group('CycleEntryValidator.validate', () {
    test('accepts a valid non-overlapping entry', () {
      expect(
        CycleEntryValidator.validate(
          existing: const [],
          startDate: '2026-12-10',
          endDate: '2026-12-14',
          today: today,
        ),
        isNull,
      );
    });

    test('rejects a non-canonical start date', () {
      expect(
        CycleEntryValidator.validate(
          existing: const [],
          startDate: '2026-2-10',
          today: today,
        ),
        'Choose a valid period start date.',
      );
    });

    test('rejects a future start date', () {
      expect(
        CycleEntryValidator.validate(
          existing: const [],
          startDate: '2027-01-01',
          today: today,
        ),
        'A period start date cannot be in the future.',
      );
    });

    test('rejects an invalid end date', () {
      expect(
        CycleEntryValidator.validate(
          existing: const [],
          startDate: '2026-12-10',
          endDate: 'not-a-date',
          today: today,
        ),
        'Choose a valid period end date.',
      );
    });

    test('rejects an end date before the start date', () {
      expect(
        CycleEntryValidator.validate(
          existing: const [],
          startDate: '2026-12-10',
          endDate: '2026-12-09',
          today: today,
        ),
        'The period end date cannot be before its start date.',
      );
    });

    test('rejects a future end date', () {
      expect(
        CycleEntryValidator.validate(
          existing: const [],
          startDate: '2026-12-10',
          endDate: '2027-01-01',
          today: today,
        ),
        'A period end date cannot be in the future.',
      );
    });

    test('treats touching endpoints as an inclusive overlap', () {
      expect(
        CycleEntryValidator.validate(
          existing: [
            Cycle(
              id: 'existing',
              startDate: '2026-12-01',
              endDate: '2026-12-10',
            ),
          ],
          startDate: '2026-12-10',
          endDate: '2026-12-14',
          today: today,
        ),
        'This period overlaps an existing period record.',
      );
    });

    test('rejects overlap with an ongoing period through today', () {
      expect(
        CycleEntryValidator.validate(
          existing: [
            Cycle(id: 'ongoing', startDate: '2026-12-20'),
          ],
          startDate: '2026-12-25',
          today: today,
        ),
        'This period overlaps an existing period record.',
      );
    });

    test('accepts a range after a completed non-overlapping period', () {
      expect(
        CycleEntryValidator.validate(
          existing: [
            Cycle(
              id: 'existing',
              startDate: '2026-12-01',
              endDate: '2026-12-05',
            ),
          ],
          startDate: '2026-12-06',
          endDate: '2026-12-10',
          today: today,
        ),
        isNull,
      );
    });

    test('excludes the record being edited from overlap checks', () {
      expect(
        CycleEntryValidator.validate(
          existing: [
            Cycle(
              id: 'editing',
              startDate: '2026-12-10',
              endDate: '2026-12-14',
            ),
          ],
          startDate: '2026-12-10',
          endDate: '2026-12-15',
          today: today,
          excludeCycleId: 'editing',
        ),
        isNull,
      );
    });

    test('rejects malformed existing start dates conservatively', () {
      expect(
        CycleEntryValidator.validate(
          existing: [
            Cycle(id: 'broken', startDate: 'not-a-date'),
          ],
          startDate: '2026-12-10',
          today: today,
        ),
        'An existing period record has invalid dates. Review it before adding another.',
      );
    });

    test('rejects malformed existing end dates conservatively', () {
      expect(
        CycleEntryValidator.validate(
          existing: [
            Cycle(
              id: 'broken',
              startDate: '2026-12-01',
              endDate: 'bad-date',
            ),
          ],
          startDate: '2026-12-10',
          today: today,
        ),
        'An existing period record has invalid dates. Review it before adding another.',
      );
    });

    test('rejects reversed existing ranges conservatively', () {
      expect(
        CycleEntryValidator.validate(
          existing: [
            Cycle(
              id: 'broken',
              startDate: '2026-12-10',
              endDate: '2026-12-01',
            ),
          ],
          startDate: '2026-12-20',
          today: today,
        ),
        'An existing period record has invalid dates. Review it before adding another.',
      );
    });
  });
}

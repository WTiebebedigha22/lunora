import '../../shared/models/cycle.dart';

class CycleEntryValidator {
  /// Returns a user-facing validation error, or null when the entry is safe.
  ///
  /// An entry without an end date is treated as ongoing through [today].
  /// Date ranges are inclusive because period start/end dates are inclusive.
  static String? validate({
    required List<Cycle> existing,
    required String startDate,
    String? endDate,
    required DateTime today,
    String? excludeCycleId,
  }) {
    final start = _parseDate(startDate);
    if (start == null) return 'Choose a valid period start date.';

    final normalizedToday = _day(today);
    if (start.isAfter(normalizedToday)) {
      return 'A period start date cannot be in the future.';
    }

    DateTime? end;
    if (endDate != null) {
      end = _parseDate(endDate);
      if (end == null) return 'Choose a valid period end date.';
      if (end.isBefore(start)) {
        return 'The period end date cannot be before its start date.';
      }
      if (end.isAfter(normalizedToday)) {
        return 'A period end date cannot be in the future.';
      }
    }

    final candidateEnd = end ?? normalizedToday;
    for (final cycle in existing) {
      if (cycle.id == excludeCycleId) continue;

      final otherStart = _parseDate(cycle.startDate);
      final otherEnd = cycle.endDate == null
          ? normalizedToday
          : _parseDate(cycle.endDate!);

      // Do not add records while existing date data is malformed: overlap
      // cannot be determined reliably, so preserving the current data wins.
      if (otherStart == null ||
          otherEnd == null ||
          otherEnd.isBefore(otherStart)) {
        return 'An existing period record has invalid dates. Review it before adding another.';
      }

      final overlaps = !start.isAfter(otherEnd) &&
          !otherStart.isAfter(candidateEnd);
      if (overlaps) {
        return 'This period overlaps an existing period record.';
      }
    }
    return null;
  }

  static DateTime? _parseDate(String value) {
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return null;
    final normalized = _day(parsed);
    final canonical =
        '${normalized.year.toString().padLeft(4, '0')}-'
        '${normalized.month.toString().padLeft(2, '0')}-'
        '${normalized.day.toString().padLeft(2, '0')}';
    return canonical == value ? normalized : null;
  }

  static DateTime _day(DateTime date) =>
      DateTime(date.year, date.month, date.day);
}

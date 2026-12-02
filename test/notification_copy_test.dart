import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/core/notifications/notification_copy.dart';

void main() {
  test('notification previews use generic, non-sensitive wording', () {
    final copy = [
      LunoraNotificationCopy.genericTitle,
      LunoraNotificationCopy.genericBody,
    ].join(' ').toLowerCase();

    for (final sensitiveTerm in [
      'period',
      'cycle',
      'pcos',
      'medication',
      'dose',
      'symptom',
      'mood',
      'craving',
    ]) {
      expect(copy, isNot(contains(sensitiveTerm)));
    }
  });
}

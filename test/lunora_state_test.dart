import 'package:flutter_test/flutter_test.dart';
import 'package:lunora/shared/models/cycle.dart';
import 'package:lunora/shared/models/day_log.dart';
import 'package:lunora/shared/models/lunora_state.dart';
import 'package:lunora/shared/models/medication.dart';
import 'package:lunora/shared/models/notification_preferences.dart';
import 'package:lunora/shared/models/theme_preferences.dart';

void main() {
  group('EducationProgress', () {
    test('tracks read, dismissed and saved identifiers', () {
      final progress = EducationProgress(
        readIds: ['read'],
        dismissedIds: ['dismissed'],
        savedIds: ['saved'],
      );

      expect(progress.isRead('read'), isTrue);
      expect(progress.isDismissed('dismissed'), isTrue);
      expect(progress.isSaved('saved'), isTrue);
      expect(progress.isRead('missing'), isFalse);
    });

    test('copies selected collections and round-trips through a map', () {
      final original = EducationProgress(
        readIds: ['one'],
        dismissedIds: ['two'],
        savedIds: ['three'],
      );
      final copy = original.copyWith(readIds: ['four']);

      expect(copy.readIds, ['four']);
      expect(copy.dismissedIds, ['two']);
      expect(copy.savedIds, ['three']);
      expect(EducationProgress.fromMap(original.toMap()).toMap(),
          original.toMap());
      expect(EducationProgress.fromMap({}).readIds, isEmpty);
    });
  });

  group('OnboardingProfile', () {
    test('round-trips profile data', () {
      final profile = OnboardingProfile(
        goal: 'symptoms',
        lastPeriod: '2026-12-01',
        avatar: 3,
        priorities: ['sleep', 'energy'],
        onboardedAt: 123,
      );

      final restored = OnboardingProfile.fromMap(profile.toMap());

      expect(restored.goal, 'symptoms');
      expect(restored.lastPeriod, '2026-12-01');
      expect(restored.avatar, 3);
      expect(restored.priorities, ['sleep', 'energy']);
      expect(restored.onboardedAt, 123);
    });

    test('uses safe defaults for legacy profile maps', () {
      final profile = OnboardingProfile.fromMap({});

      expect(profile.goal, 'symptoms');
      expect(profile.lastPeriod, isNull);
      expect(profile.avatar, 0);
      expect(profile.priorities, isEmpty);
      expect(profile.onboardedAt, 0);
    });
  });

  group('LunoraState', () {
    test('creates an empty state with default preferences', () {
      final state = LunoraState.empty();

      expect(state.isOnboarded, isFalse);
      expect(state.logs, isEmpty);
      expect(state.meds, isEmpty);
      expect(state.cycles, isEmpty);
      expect(state.theme.mode, 'system');
      expect(state.notifications.anyEnabled, isFalse);
    });

    test('round-trips all persisted application state', () {
      final state = LunoraState(
        onboarding: OnboardingProfile(
          goal: 'symptoms',
          lastPeriod: '2026-12-01',
          avatar: 2,
          priorities: ['sleep'],
          onboardedAt: 10,
        ),
        logs: {
          '2026-12-02': DayLog(
            symptoms: ['cramps'],
            severity: 4,
            mood: 'calm',
            notes: 'A note',
            meds: ['vitamin'],
            updatedAt: 20,
          ),
        },
        meds: [
          Medication(
            id: 'med-1',
            name: 'Vitamin',
            dose: '1 tablet',
            createdAt: 30,
          ),
        ],
        cycles: [
          Cycle(
            id: 'cycle-1',
            startDate: '2026-12-01',
            endDate: '2026-12-05',
            flow: 'medium',
            createdAt: 40,
            updatedAt: 50,
          ),
        ],
        education: EducationProgress(
          readIds: ['article-1'],
          dismissedIds: ['article-2'],
          savedIds: ['article-3'],
        ),
        theme: ThemePreferences(
          mode: 'dark',
          schemeId: 'purple',
          localeCode: 'en',
        ),
        notifications: const NotificationPreferences(
          periodReminder: true,
          dailyLogReminder: true,
          reminderHour: 19,
        ),
      );

      final restored = LunoraState.fromMap(state.toMap());

      expect(restored.isOnboarded, isTrue);
      expect(restored.onboarding?.toMap(), state.onboarding?.toMap());
      expect(restored.logs['2026-12-02']?.toMap(),
          state.logs['2026-12-02']?.toMap());
      expect(restored.meds.single.toMap(), state.meds.single.toMap());
      expect(restored.cycles.single.toMap(), state.cycles.single.toMap());
      expect(restored.education.toMap(), state.education.toMap());
      expect(restored.theme.toMap(), state.theme.toMap());
      expect(restored.notifications.toMap(), state.notifications.toMap());
    });

    test('uses defaults when optional persisted sections are missing', () {
      final state = LunoraState.fromMap({});

      expect(state.isOnboarded, isFalse);
      expect(state.logs, isEmpty);
      expect(state.meds, isEmpty);
      expect(state.cycles, isEmpty);
      expect(state.education.readIds, isEmpty);
      expect(state.theme.mode, 'system');
      expect(state.notifications.reminderHour, 20);
    });

    test('copies state without mutating the original', () {
      final original = LunoraState.empty();
      final cycle = Cycle(id: 'cycle', startDate: '2026-12-01');
      final copy = original.copyWith(cycles: [cycle]);

      expect(original.cycles, isEmpty);
      expect(copy.cycles, [cycle]);
      expect(copy.isOnboarded, isFalse);
    });
  });

  group('NotificationPreferences', () {
    test('clamps restored reminder hours to valid clock values', () {
      expect(
        NotificationPreferences.fromMap({'reminderHour': -1}).reminderHour,
        0,
      );
      expect(
        NotificationPreferences.fromMap({'reminderHour': 24}).reminderHour,
        23,
      );
    });
  });
}

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'core/theme/lunora_components.dart';
import 'core/theme/lunora_schemes.dart';
import 'core/theme/lunora_theme.dart';
import 'core/theme/lunora_tokens.dart';
import 'core/storage/lunora_store.dart';
import 'core/notifications/lunora_notifications.dart';
import 'l10n/app_localizations.dart';
import 'shared/models/lunora_state.dart';
import 'shared/models/theme_preferences.dart';
import 'shared/models/cycle.dart';
import 'features/onboarding/onboarding_flow.dart';
import 'features/dashboard/today_screen.dart';
import 'features/cycle/cycle_screen.dart';
import 'features/history/history_screen.dart';
import 'features/insights/insights_screen.dart';
import 'features/settings/settings_screen.dart';

class LunoraApp extends StatefulWidget {
  const LunoraApp({super.key});

  @override
  State<LunoraApp> createState() => _LunoraAppState();
}

class _LunoraAppState extends State<LunoraApp> {
  late LunoraState _state;
  bool _storageRecoveryRequired = false;

  @override
  void initState() {
    super.initState();
    _state = LunoraStore.load();
    _storageRecoveryRequired = LunoraStore.requiresRecovery;
    if (!_storageRecoveryRequired && _state.cycles.isEmpty) {
      final lastStart = DateTime.tryParse(_state.onboarding?.lastPeriod ?? '');
      final now = DateTime.now();
      if (lastStart != null &&
          !lastStart.isAfter(DateTime(now.year, now.month, now.day))) {
        final key = '${lastStart.year.toString().padLeft(4, '0')}-'
            '${lastStart.month.toString().padLeft(2, '0')}-'
            '${lastStart.day.toString().padLeft(2, '0')}';
        _state = _state.copyWith(
          cycles: [Cycle(id: 'onboarding-$key', startDate: key)],
        );
        unawaited(LunoraStore.save(_state));
      }
    }
  }

  Future<void> _update(LunoraState next) async {
    if (_storageRecoveryRequired) {
      throw StateError('Saved data must be recovered before changes can be saved.');
    }
    setState(() => _state = next);
    await LunoraStore.save(next);
    await LunoraNotifications.refresh(next);
  }

  Future<void> _completeOnboarding(OnboardingProfile profile) async {
    final cycles = [..._state.cycles];
    final lastStart = DateTime.tryParse(profile.lastPeriod ?? '');
    final now = DateTime.now();
    if (lastStart != null &&
        !lastStart.isAfter(DateTime(now.year, now.month, now.day))) {
      final key = '${lastStart.year.toString().padLeft(4, '0')}-'
          '${lastStart.month.toString().padLeft(2, '0')}-'
          '${lastStart.day.toString().padLeft(2, '0')}';
      if (!cycles.any((cycle) => cycle.startDate == key)) {
        cycles.add(Cycle(id: 'onboarding-$key', startDate: key));
      }
    }
    await _update(_state.copyWith(onboarding: profile, cycles: cycles));
  }

  Brightness _resolveBrightness(ThemePreferences prefs) {
    switch (prefs.mode) {
      case 'light':
        return Brightness.light;
      case 'dark':
        return Brightness.dark;
      case 'system':
      default:
        return WidgetsBinding.instance.platformDispatcher.platformBrightness;
    }
  }

  Locale? _resolveLocale(ThemePreferences prefs) {
    if (prefs.localeCode == 'system') return null;
    return Locale(prefs.localeCode);
  }

  Future<void> _startFreshAfterRecovery() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Start with a fresh profile?'),
        content: const Text(
          'Lunora will preserve the unreadable saved data in a separate recovery copy before starting a new profile. The old data will not be deleted, but it may remain unreadable.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Preserve copy and continue'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    try {
      await LunoraStore.startFreshPreservingRecoveryCopy();
      if (!mounted) return;
      setState(() {
        _state = LunoraState.empty();
        _storageRecoveryRequired = false;
      });
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not preserve recovery data: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_storageRecoveryRequired) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(Icons.lock_clock_outlined, size: 48),
                      const SizedBox(height: 20),
                      Text(
                        'Your saved data needs attention',
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Lunora could not safely read its saved data. To protect your health logs, the app has paused normal use and will not overwrite the saved information.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        LunoraStore.recoveryError ?? 'The saved data is unreadable.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        onPressed: LunoraStore.canPreserveRecoveryCopy
                            ? _startFreshAfterRecovery
                            : null,
                        child: const Text('Start fresh and preserve old data'),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        LunoraStore.canPreserveRecoveryCopy
                            ? 'You can close Lunora and seek support before choosing this. Do not clear the app storage or uninstall the app if you want to preserve the original data.'
                            : 'The storage container could not be opened, so starting fresh is disabled to avoid destroying recoverable files. Do not clear app storage or uninstall the app.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final prefs = _state.theme;
    final brightness = _resolveBrightness(prefs);
    final light = LunoraSchemes.byId(prefs.schemeId);
    final dark = LunoraDarkSchemes.byId(prefs.schemeId);
    final active = brightness == Brightness.dark ? dark : light;

    LunoraTokens.apply(active, brightness);

    return MaterialApp(
      onGenerateTitle: (ctx) => AppLocalizations.of(ctx)!.appTitle,
      debugShowCheckedModeBanner: false,
      theme: LunoraTheme.build(
        scheme: light,
        brightness: Brightness.light,
      ),
      darkTheme: LunoraTheme.build(
        scheme: dark,
        brightness: Brightness.dark,
      ),
      themeMode: prefs.mode == 'light'
          ? ThemeMode.light
          : prefs.mode == 'dark'
              ? ThemeMode.dark
              : ThemeMode.system,
      locale: _resolveLocale(prefs),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: !_state.isOnboarded
          ? OnboardingFlow(
              onDone: _completeOnboarding,
            )
          : _HomeShell(
              state: _state,
              onUpdate: _update,
            ),
    );
  }
}

class _HomeShell extends StatefulWidget {
  const _HomeShell({required this.state, required this.onUpdate});
  final LunoraState state;
  final Future<void> Function(LunoraState) onUpdate;

  @override
  State<_HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<_HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    final pages = [
      TodayScreen(state: widget.state, onUpdate: widget.onUpdate),
      CycleScreen(state: widget.state, onUpdate: widget.onUpdate),
      HistoryScreen(state: widget.state),
      InsightsScreen(state: widget.state, onUpdate: widget.onUpdate),
      SettingsScreen(
        state: widget.state,
        onUpdate: widget.onUpdate,
        onResetOnboarding: () async {
          await widget.onUpdate(LunoraState(
            logs: widget.state.logs,
            meds: widget.state.meds,
            cycles: widget.state.cycles,
            education: widget.state.education,
            theme: widget.state.theme,
            notifications: widget.state.notifications,
          ));
        },
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: LunoraBottomBar(
        index: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          LunoraBottomBarItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home,
            label: l.navHome,
          ),
          LunoraBottomBarItem(
            icon: Icons.calendar_month_outlined,
            activeIcon: Icons.calendar_month,
            label: l.navCycle,
          ),
          LunoraBottomBarItem(
            icon: Icons.list_alt_outlined,
            activeIcon: Icons.list_alt,
            label: l.navHistory,
          ),
          LunoraBottomBarItem(
            icon: Icons.menu_book_outlined,
            activeIcon: Icons.menu_book,
            label: l.navInsights,
          ),
          LunoraBottomBarItem(
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings,
            label: l.navSettings,
          ),
        ],
      ),
    );
  }
}

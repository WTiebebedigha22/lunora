import 'package:material_ui/material_ui.dart';

import '../../core/storage/lunora_store.dart';
import '../../core/theme/lunora_schemes.dart';
import '../../core/theme/lunora_tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/models/lunora_state.dart';
import '../../shared/models/avatar_catalog.dart';
import 'demo_data_screen.dart';
import 'report_generator.dart';
import 'notification_settings_card.dart';

part 'settings_sections.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.state,
    required this.onUpdate,
    required this.onResetOnboarding,
  });

  final LunoraState state;
  final Future<void> Function(LunoraState) onUpdate;
  final Future<void> Function() onResetOnboarding;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _reportWindow = 30;
  bool _busy = false;

  Future<void> _updateTheme({
    String? mode,
    String? schemeId,
    String? localeCode,
  }) async {
    final next = widget.state.theme.copyWith(
      mode: mode,
      schemeId: schemeId,
      localeCode: localeCode,
    );
    await widget.onUpdate(widget.state.copyWith(theme: next));
  }

  Future<void> _clearAll() async {
    final l = AppLocalizations.of(context);
    final confirmed = await _confirmDialog(
      title: l.clearAllData,
      body: l.clearAllSubtitle,
      confirmLabel: l.clearAllData,
    );
    if (confirmed != true) return;
    await LunoraStore.clear();
    await widget.onUpdate(LunoraState.empty());
  }

  Future<void> _resetOnboarding() async {
    final l = AppLocalizations.of(context);
    final ok = await _confirmDialog(
      title: l.rerunOnboarding,
      body: l.rerunSubtitle,
      confirmLabel: l.continueButton,
    );
    if (ok != true) return;
    await widget.onResetOnboarding();
  }

  Future<void> _previewReport() async {
    setState(() => _busy = true);
    try {
      await ReportGenerator.preview(
        state: widget.state,
        windowDays: _reportWindow,
        l10n: AppLocalizations.of(context),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _shareReport() async {
    setState(() => _busy = true);
    try {
      await ReportGenerator.generateAndShare(
        state: widget.state,
        windowDays: _reportWindow,
        l10n: AppLocalizations.of(context),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<bool?> _confirmDialog({
    required String title,
    required String body,
    required String confirmLabel,
  }) {
    final l = AppLocalizations.of(context);
    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text(l.settingsTitle,
                style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 24),
            if (widget.state.onboarding != null) ...[
              this._avatarCard(),
              const SizedBox(height: 24),
            ],

            // ── Appearance ────────────────────────────
            this._sectionLabel(l.appearanceSection),
            this._themeModeCard(l),
            const SizedBox(height: 10),
            this._colorSchemeCard(l),
            const SizedBox(height: 10),
            this._languageCard(l),

            const SizedBox(height: 28),
            this._sectionLabel('Reminders & support'),
            NotificationSettingsCard(
              preferences: widget.state.notifications,
              onChanged: (preferences) => widget.onUpdate(
                widget.state.copyWith(notifications: preferences),
              ),
            ),

            const SizedBox(height: 28),

            // ── Doctor reports ────────────────────────
            this._sectionLabel(l.doctorReportsSection),
            this._reportsCard(l),

            const SizedBox(height: 28),

            // ── Data ──────────────────────────────────
            this._sectionLabel(l.dataSection),
            this._settingsRow(
              title: l.loadDemoData,
              subtitle: l.loadDemoSubtitle,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DemoDataScreen(
                    state: widget.state,
                    onUpdate: widget.onUpdate,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            this._settingsRow(
              title: l.rerunOnboarding,
              subtitle: l.rerunSubtitle,
              onTap: _resetOnboarding,
            ),
            const SizedBox(height: 8),
            this._settingsRow(
              title: l.clearAllData,
              subtitle: l.clearAllSubtitle,
              onTap: _clearAll,
              danger: true,
            ),

            const SizedBox(height: 28),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: LunoraTokens.purplePale,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                l.medicalDisclaimer,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: LunoraTokens.ink,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'Lunora v0.5.0',
                style: TextStyle(
                  color: LunoraTokens.inkPale,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reportsCard(AppLocalizations l) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LunoraTokens.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: LunoraTokens.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.doctorReportsTitle,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: LunoraTokens.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l.doctorReportsBody,
            style: TextStyle(
              fontSize: 12,
              color: LunoraTokens.inkSoft,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [30, 90, 180].map((d) {
              final on = _reportWindow == d;
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: GestureDetector(
                  onTap: () => setState(() => _reportWindow = d),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: on ? LunoraTokens.purpleSoft : LunoraTokens.card,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: on ? LunoraTokens.purple : LunoraTokens.line,
                      ),
                    ),
                    child: Text(
                      '${d}d',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color:
                            on ? LunoraTokens.purpleDeep : LunoraTokens.inkSoft,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _busy ? null : _previewReport,
                  child: Text(l.preview),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: _busy ? null : _shareReport,
                  child: Text(_busy ? l.working : l.exportPdf),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

}

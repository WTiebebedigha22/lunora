part of 'onboarding_flow.dart';

extension _OnboardingSteps on _OnboardingFlowState {
  Widget _buildStep() {
    switch (_step) {
      case 0:
        return this._screen(
          title: 'Welcome to Lunora',
          body: 'A PCOS-first wellness companion. Not a period tracker with '
              'extra screens.',
        );
      case 1:
        return this._screen(
          title: 'What brings you here?',
          body: 'Pick the one that matters most right now.',
          content: Column(
            children: _goals.map((g) {
              final selected = _goal == g;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: this._optionPill(
                  label: g,
                  glyph: this._glyphForGoal(g),
                  selected: selected,
                  onTap: () => setState(() => _goal = g),
                ),
              );
            }).toList(),
          ),
        );
      case 2:
        return this._screen(
          title: 'When did your last period start?',
          body: 'Approximate is fine. PCOS cycles vary — that is expected '
              'here.',
          content: Column(
            children: [
              TextField(
                onChanged: (v) => setState(() => _lastPeriod = v.trim()),
                decoration: InputDecoration(
                  hintText: 'YYYY-MM-DD',
                  filled: true,
                  fillColor: LunoraTokens.card,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(LunoraTokens.radiusPill),
                    borderSide: BorderSide(color: LunoraTokens.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(LunoraTokens.radiusPill),
                    borderSide: BorderSide(color: LunoraTokens.line),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(LunoraTokens.radiusPill),
                    borderSide: BorderSide(
                      color: LunoraTokens.purple,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'You can always skip this and add it later.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: LunoraTokens.inkSoft,
                ),
              ),
            ],
          ),
        );
      case 3:
        return this._screen(
          title: 'What do you want to track?',
          body: 'Choose what feels relevant. You can change this later.',
          content: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: SymptomCatalog.groups.map((g) {
              final selected = _priorities.contains(g.id);
              return this._optionPill(
                label: g.label(l10n),
                glyph: this._glyphForCategory(g.id),
                selected: selected,
                onTap: () => setState(() {
                  if (selected) {
                    _priorities.remove(g.id);
                  } else {
                    _priorities.add(g.id);
                  }
                }),
                compact: true,
              );
            }).toList(),
          ),
        );
      case 4:
        return this._screen(
          title: 'A gentle heads-up',
          body: '',
          content: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: LunoraTokens.purplePale,
                  borderRadius: BorderRadius.circular(LunoraTokens.radiusLg),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '❋',
                      style: TextStyle(
                        fontSize: 32,
                        color: LunoraTokens.purple,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Lunora is a tracking tool, not a medical device. '
                      'It does not diagnose or treat PCOS.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.55,
                        color: LunoraTokens.ink,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Always talk to your clinician about medical '
                      'decisions.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.55,
                        color: LunoraTokens.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => setState(() => _consent = !_consent),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 24,
                      height: 24,
                      margin: const EdgeInsets.only(top: 2, right: 12),
                      decoration: BoxDecoration(
                        color:
                            _consent ? LunoraTokens.purple : LunoraTokens.card,
                        border: Border.all(
                          color: _consent
                              ? LunoraTokens.purple
                              : LunoraTokens.inkPale,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _consent
                          ? const Icon(Icons.check,
                              size: 16, color: Colors.white)
                          : null,
                    ),
                    Expanded(
                      child: Text(
                        'I understand Lunora is not a medical device.',
                        style: TextStyle(
                          fontSize: 14.5,
                          height: 1.5,
                          color: LunoraTokens.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      case 5:
        return this._screen(
          title: 'Reminders, on your terms',
          body:
              'You can turn on period heads-ups, daily check-ins, and medication reminders in Settings whenever you’re ready.',
          content: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: LunoraTokens.card,
                  borderRadius: BorderRadius.circular(LunoraTokens.radiusLg),
                ),
                child: Text(
                  'Nothing is scheduled unless you switch it on. You can change reminders or turn them off at any time.',
                  style: TextStyle(
                      fontSize: 14, height: 1.5, color: LunoraTokens.inkSoft),
                ),
              ),
            ],
          ),
        );
      case 6:
        return this._screen(
          title: 'Choose your avatar',
          body:
              'Pick a little portrait that feels like you. You can change it any time.',
          content: this._avatarPicker(),
        );
      case 7:
      default:
        return this._screen(
          title: 'Ready when you are',
          body: 'You can change everything later in Settings.',
          content: Column(
            children: [
              if (_priorities.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: LunoraTokens.card,
                    borderRadius: BorderRadius.circular(LunoraTokens.radiusLg),
                    border: Border.all(color: LunoraTokens.line),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tracking',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                          color: LunoraTokens.inkSoft,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _priorities.map((id) {
                          final g = SymptomCatalog.groups
                              .firstWhere((g) => g.id == id);
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: LunoraTokens.purpleSoft,
                              borderRadius: BorderRadius.circular(
                                  LunoraTokens.radiusPill),
                            ),
                            child: Text(
                              g.label(l10n),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: LunoraTokens.purpleDeep,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
    }
  }

  Widget _avatarPicker() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: LunoraTokens.card,
        borderRadius: BorderRadius.circular(24),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: AvatarCatalog.options.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 10,
          crossAxisSpacing: 8,
        ),
        itemBuilder: (context, index) {
          final selected = _avatar == index;
          return GestureDetector(
            onTap: () => setState(() => _avatar = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              decoration: BoxDecoration(
                color: selected ? LunoraTokens.purpleSoft : LunoraTokens.bg,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? LunoraTokens.purple : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(AvatarCatalog.glyph(index),
                    style: const TextStyle(fontSize: 27)),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _optionPill({
    required String label,
    required String glyph,
    required bool selected,
    required VoidCallback onTap,
    String? subtitle,
    bool compact = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 18,
          vertical: compact ? 10 : 16,
        ),
        decoration: BoxDecoration(
          color: selected ? LunoraTokens.purpleSoft : LunoraTokens.card,
          borderRadius: BorderRadius.circular(LunoraTokens.radiusLg),
          border: Border.all(
            color: selected ? LunoraTokens.purple : LunoraTokens.line,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(
              glyph,
              style: TextStyle(
                fontSize: compact ? 16 : 20,
                color:
                    selected ? LunoraTokens.purpleDeep : LunoraTokens.inkSoft,
                height: 1,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: compact ? 14 : 15,
                      fontWeight: FontWeight.w600,
                      color:
                          selected ? LunoraTokens.purpleDeep : LunoraTokens.ink,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: LunoraTokens.inkSoft,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (selected)
              Icon(
                Icons.check_circle,
                color: LunoraTokens.purple,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  String _glyphForGoal(String label) {
    switch (label) {
      case 'Understand my symptoms':
        return '❋';
      case 'Manage my cycle':
        return '❁';
      case 'Build healthier habits':
        return '✿';
      case 'Track medication':
        return '✤';
      default:
        return '✿';
    }
  }

  String _glyphForCategory(String id) {
    switch (id) {
      case 'hormonal':
        return '❋';
      case 'metabolic':
        return '✧';
      case 'mental':
        return '☾';
      case 'cycle':
        return '❁';
      default:
        return '✿';
    }
  }

  Widget _screen({
    required String title,
    required String body,
    Widget? content,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              height: 1.2,
              color: LunoraTokens.ink,
            ),
          ),
          if (body.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              body,
              style: TextStyle(
                fontSize: 15,
                height: 1.55,
                color: LunoraTokens.inkSoft,
              ),
            ),
          ],
          if (content != null) ...[
            const SizedBox(height: 24),
            content,
          ],
        ],
      ),
    );
  }
}

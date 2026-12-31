part of 'onboarding_flow.dart';

extension _OnboardingSteps on _OnboardingFlowState {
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

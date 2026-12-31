part of 'onboarding_flow.dart';

extension _OnboardingChrome on _OnboardingFlowState {
  Widget _buildHeader() {
    final h = MediaQuery.of(context).size.height * 0.28;

    return SizedBox(
      height: h + 40,
      child: Stack(
        children: [
          ClipPath(
            clipper: _WaveClipper(),
            child: Container(
              height: h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    LunoraTokens.purpleSoft,
                    LunoraTokens.purple.withValues(alpha: 0.45),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: h * 0.27,
            child: Center(
              child: Container(
                width: 92,
                height: 92,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: LunoraTokens.purpleDeep.withValues(alpha: 0.10),
                      blurRadius: 22,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(21),
                  child: Image.asset(
                    'assets/icons/icon.png',
                    fit: BoxFit.contain,
                    semanticLabel: 'Lunora',
                  ),
                ),
              ),
            ),
          ),
          if (_step != 4)
            Positioned(
              top: 8,
              right: 16,
              child: TextButton(
                onPressed: _finish,
                style: TextButton.styleFrom(
                  foregroundColor: LunoraTokens.inkSoft,
                ),
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_total, (i) {
              final active = i == _step;
              final done = i < _step;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: active ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: active
                      ? LunoraTokens.purple
                      : done
                          ? LunoraTokens.purpleSoft
                          : LunoraTokens.line,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: _canNext ? _next : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 54,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: _canNext
                    ? LunoraTokens.primaryGradient
                    : LinearGradient(
                        colors: [
                          LunoraTokens.line,
                          LunoraTokens.line,
                        ],
                      ),
                borderRadius: BorderRadius.circular(LunoraTokens.radiusPill),
              ),
              child: Text(
                _step == _total - 1 ? 'Start using Lunora' : 'Continue',
                style: TextStyle(
                  color: _canNext ? Colors.white : LunoraTokens.inkPale,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: _finish,
            style: TextButton.styleFrom(
              foregroundColor: LunoraTokens.inkSoft,
              minimumSize: Size.zero,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
            child: const Text(
              'Continue with free — always',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

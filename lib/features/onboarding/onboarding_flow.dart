import 'package:material_ui/material_ui.dart';

import '../../core/theme/lunora_tokens.dart';
import '../../shared/models/lunora_state.dart';
import '../../shared/models/avatar_catalog.dart';
import '../../shared/models/symptom_catalog.dart';

import 'package:lunora/l10n/app_localizations.dart';

part 'onboarding_chrome.dart';
part 'onboarding_steps.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key, required this.onDone});
  final ValueChanged<OnboardingProfile> onDone;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  AppLocalizations get l10n => AppLocalizations.of(context);

  int _step = 0;
  String? _goal;
  String _lastPeriod = '';
  final Set<String> _priorities = {};
  bool _consent = false;
  int _avatar = 2;

  static const List<String> _goals = [
    'Understand my symptoms',
    'Manage my cycle',
    'Build healthier habits',
    'Track medication',
  ];

  int get _total => 8;

  bool get _canNext {
    switch (_step) {
      case 1:
        return _goal != null;
      case 4:
        return _consent;
      default:
        return true;
    }
  }

  void _next() {
    if (_step < _total - 1) {
      setState(() => _step++);
    } else {
      _finish();
    }
  }

  void _finish() {
    widget.onDone(OnboardingProfile(
      goal: _goalId(_goal ?? _goals.first),
      lastPeriod: _lastPeriod.isEmpty ? null : _lastPeriod,
      priorities: _priorities.toList(),
      avatar: _avatar,
    ));
  }

  String _goalId(String label) {
    switch (label) {
      case 'Understand my symptoms':
        return 'symptoms';
      case 'Manage my cycle':
        return 'cycle';
      case 'Build healthier habits':
        return 'habits';
      case 'Track medication':
        return 'meds';
      default:
        return 'symptoms';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LunoraTokens.bg,
      body: SafeArea(
        child: Column(
          children: [
            this._buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: this._buildStep(),
              ),
            ),
            this._buildFooter(),
          ],
        ),
      ),
    );
  }

}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 30);
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height + 10,
      size.width * 0.5,
      size.height - 15,
    );
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 40,
      size.width,
      size.height - 10,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
